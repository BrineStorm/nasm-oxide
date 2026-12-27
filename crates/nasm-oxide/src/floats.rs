//! Floating-point constants.

use crate::bytes::{Char, at, bfmt, from, upto};
use crate::error::{ERR_PASS2, Halt};
use crate::generated::warnings::{
    WARN_FLOAT_DENORM, WARN_FLOAT_OVERFLOW, WARN_FLOAT_TOOLONG, WARN_FLOAT_UNDERFLOW, WARN_OTHER,
};
use crate::session::Core;
use crate::sign::Sign;
use crate::token::FLOAT_ERR;

/// The number of 32-bit pieces of a mantissa. The first one is the highest.
const LIMBS: usize = 6;
const TOP_BIT: u32 = 1 << 31;
/// More decimal digits do not change the result.
const MANT_DIGITS: usize = 52;

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
enum Rounding {
    #[default]
    Near,
    Zero,
    Down,
    Up,
}

/// The state of the directive `float`.
#[derive(Default)]
pub(crate) struct FloatState {
    /// Denormals are zeros.
    daz: bool,
    rounding: Rounding,
}

impl FloatState {
    /// Sets an option, or returns `false` for an unknown one.
    pub(crate) fn option(&mut self, option: &[u8]) -> bool {
        match option.to_ascii_lowercase().as_slice() {
            b"daz" => self.daz = true,
            b"nodaz" => self.daz = false,
            b"near" => self.rounding = Rounding::Near,
            b"down" => self.rounding = Rounding::Down,
            b"up" => self.rounding = Rounding::Up,
            b"zero" => self.rounding = Rounding::Zero,
            b"default" => *self = FloatState::default(),
            _ => return false,
        }
        true
    }
}

pub(crate) struct IeeeFormat {
    pub(crate) bytes: usize,
    /// Bits of the fraction.
    mantissa: usize,
    /// One when the integer bit is stored.
    explicit: usize,
    /// Bits of the exponent.
    exponent: usize,
    /// Where the operator of an expression reads the bytes.
    pub(crate) offset: usize,
}

const fn format(
    bytes: usize,
    mantissa: usize,
    explicit: usize,
    exponent: usize,
    offset: usize,
) -> IeeeFormat {
    IeeeFormat {
        bytes,
        mantissa,
        explicit,
        exponent,
        offset,
    }
}

/// In the order of the `FLOAT_*` numbers.
static FORMATS: [IeeeFormat; 9] = [
    format(1, 3, 0, 4, 0),
    format(2, 10, 0, 5, 0),
    format(2, 7, 0, 8, 0),
    format(4, 23, 0, 8, 0),
    format(8, 52, 0, 11, 0),
    format(10, 63, 1, 15, 0),
    format(10, 63, 1, 15, 8),
    format(16, 112, 0, 15, 0),
    format(16, 112, 0, 15, 8),
];

pub(crate) fn float_format(number: i32) -> Option<&'static IeeeFormat> {
    FORMATS.get(usize::try_from(number).ok()?)
}

/// The format of a data item of this size, `FLOAT_ERR` when there is none.
pub(crate) fn float_deffmt(bytes: i64) -> i32 {
    FORMATS
        .iter()
        .zip(0..)
        .find(|(format, _)| i64::try_from(format.bytes) == Ok(bytes))
        .map_or(FLOAT_ERR, |(_, number)| number)
}

#[derive(Clone, Copy, PartialEq, Eq)]
enum Kind {
    Zero,
    Denormal,
    Normal,
    Infinity,
    QuietNan,
    SignalingNan,
}

#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
struct Mantissa([u32; LIMBS]);

impl Mantissa {
    fn limb(&self, index: usize) -> u32 {
        self.0.get(index).copied().unwrap_or(0)
    }

    fn set(&mut self, index: usize, value: u32) {
        if let Some(limb) = self.0.get_mut(index) {
            *limb = value;
        }
    }

    fn or(&mut self, index: usize, value: u32) {
        self.set(index, self.limb(index) | value);
    }

    /// Bit 0 is the highest one.
    fn mask(bit: usize) -> u32 {
        TOP_BIT >> (bit & 31)
    }

    fn set_bit(&mut self, bit: usize) {
        self.or(bit >> 5, Self::mask(bit));
    }

    fn clear_bit(&mut self, bit: usize) {
        self.set(bit >> 5, self.limb(bit >> 5) & !Self::mask(bit));
    }

    fn test_bit(&self, bit: usize) -> bool {
        self.limb(bit >> 5) & Self::mask(bit) != 0
    }

    fn is_zero(&self) -> bool {
        self.0.iter().all(|&limb| limb == 0)
    }

    /// Multiplies by a number with the top bit set and returns the change of the exponent.
    fn multiply(&mut self, by: &Mantissa) -> i32 {
        let mut temp = [0u64; LIMBS * 2];
        let mut add = |index: usize, value: u64| {
            if let Some(cell) = temp.get_mut(index) {
                *cell = cell.wrapping_add(value);
            }
        };
        for (i, &a) in self.0.iter().enumerate() {
            for (j, &b) in by.0.iter().enumerate() {
                let product = u64::from(a).wrapping_mul(u64::from(b));
                let place = i.wrapping_add(j);
                add(place, product >> 32);
                add(place.wrapping_add(1), product & 0xffff_ffff);
            }
        }
        let mut rest = 0;
        for cell in temp.iter_mut().rev() {
            let sum = cell.wrapping_add(rest);
            rest = sum >> 32;
            *cell = sum & 0xffff_ffff;
        }
        let top = temp[0] & u64::from(TOP_BIT) != 0;
        let next = temp.iter().skip(1);
        for ((limb, &high), &low) in self.0.iter_mut().zip(temp.iter()).zip(next) {
            let pair = high << 32 | low;
            let pair = if top { pair } else { pair << 1 };
            *limb = (pair >> 32) as u32;
        }
        if top { 0 } else { -1 }
    }

    fn shift_right(&mut self, by: usize) {
        let old = *self;
        let offset = by >> 5;
        let bits = by & 31;
        for (index, limb) in self.0.iter_mut().enumerate() {
            let low = index.checked_sub(offset).map_or(0, |from| old.limb(from));
            let high = index
                .checked_sub(offset)
                .and_then(|from| from.checked_sub(1))
                .map_or(0, |from| old.limb(from));
            *limb = ((u64::from(high) << 32 | u64::from(low)) >> bits) as u32;
        }
    }

    /// Rounds to a number of bits. The bit after them may stay set.
    fn round(&mut self, rounding: Rounding, minus: bool, bits: usize) {
        let limb = bits >> 5;
        let bit = Self::mask(bits);
        let below = bit.wrapping_sub(1);
        let rest = self.0.iter().skip(limb).skip(1).any(|&limb| limb != 0);
        let value = self.limb(limb);
        let up = match rounding {
            Rounding::Near => {
                value & bit != 0
                    && (value & below != 0 || rest || self.test_bit(bits.wrapping_sub(1)))
            }
            Rounding::Zero => false,
            Rounding::Up if minus => false,
            Rounding::Down if !minus => false,
            Rounding::Up | Rounding::Down => value & (bit | below) != 0 || rest,
        };
        for tail in self.0.iter_mut().skip(limb).skip(1) {
            *tail = 0;
        }
        let kept = value & !below;
        if !up {
            self.set(limb, kept);
            return;
        }
        let mut index = limb;
        let mut sum = kept.wrapping_add(bit);
        self.set(index, sum);
        while index > 0 && sum == 0 {
            index = index.wrapping_sub(1);
            sum = self.limb(index).wrapping_add(1);
            self.set(index, sum);
        }
    }
}

fn hex_value(c: u8) -> Option<u32> {
    crate::bytes::hex_value(c).map(u32::from)
}

impl Core<'_> {
    fn read_exponent(&mut self, text: &[u8], max: i32) -> Result<Option<i32>, Halt> {
        let (minus, digits) = match at(text, 0) {
            b'+' => (false, from(text, 1)),
            b'-' => (true, from(text, 1)),
            _ => (false, text),
        };
        let mut value = 0i32;
        for &c in digits {
            match c {
                b'0'..=b'9' => {
                    let digit = i32::from(c.wrapping_sub(b'0'));
                    value = value.wrapping_mul(10).wrapping_add(digit).min(max);
                }
                b'_' => {}
                _ => {
                    self.nonfatal(&bfmt!(
                        "invalid character in floating-point constant exponent: '",
                        Char(c),
                        "'"
                    ))?;
                    return Ok(None);
                }
            }
        }
        Ok(Some(if minus { value.wrapping_neg() } else { value }))
    }

    fn convert_decimal(&mut self, text: &[u8]) -> Result<Option<(Mantissa, i32)>, Halt> {
        let mut digits: Vec<u8> = Vec::new();
        let mut tenpwr = 0i32;
        let (mut started, mut seendot, mut warned) = (false, false, false);
        let mut end = text.len();
        for (offset, &c) in text.iter().enumerate() {
            match c {
                b'E' | b'e' => {
                    end = offset;
                    break;
                }
                b'.' if seendot => {
                    self.nonfatal(b"too many periods in floating-point constant")?;
                    return Ok(None);
                }
                b'.' => seendot = true,
                b'0' if !started => {
                    if seendot {
                        tenpwr = tenpwr.wrapping_sub(1);
                    }
                }
                b'0'..=b'9' => {
                    started = true;
                    if digits.len() < MANT_DIGITS {
                        digits.push(c.wrapping_sub(b'0'));
                    } else if !warned {
                        self.warn(
                            WARN_FLOAT_TOOLONG | ERR_PASS2,
                            &bfmt!(
                                "floating-point constant significand contains more than ",
                                MANT_DIGITS,
                                " digits"
                            ),
                        )?;
                        warned = true;
                    }
                    if !seendot {
                        tenpwr = tenpwr.wrapping_add(1);
                    }
                }
                b'_' => {}
                _ => {
                    self.nonfatalf(
                        ERR_PASS2,
                        &bfmt!(
                            "invalid character in floating-point constant significand: '",
                            Char(c),
                            "'"
                        ),
                    )?;
                    return Ok(None);
                }
            }
        }
        if end < text.len() {
            let Some(exponent) = self.read_exponent(from(text, end.wrapping_add(1)), 5000)? else {
                return Ok(None);
            };
            tenpwr = tenpwr.wrapping_add(exponent);
        }

        // The number is 0.DIGITS * 10^tenpwr. Doubling the digits gives the bits one by one.
        let mut mant = Mantissa::default();
        let mut twopwr = 0i32;
        let mut bit = 0;
        started = false;
        while bit < LIMBS * 32 {
            while digits.last() == Some(&0) {
                digits.pop();
            }
            if digits.is_empty() {
                break;
            }
            let mut over = 0;
            for digit in digits.iter_mut().rev() {
                let double = digit.wrapping_mul(2).wrapping_add(over);
                over = u8::from(double >= 10);
                *digit = if double >= 10 {
                    double.wrapping_sub(10)
                } else {
                    double
                };
            }
            if over != 0 {
                mant.set_bit(bit);
                started = true;
            }
            if started {
                bit = bit.wrapping_add(1);
            } else {
                twopwr = twopwr.wrapping_sub(1);
            }
        }
        twopwr = twopwr.wrapping_add(tenpwr);

        // Now by 5^tenpwr.
        let mut mult = Mantissa::default();
        let mut extratwos = 0i32;
        if tenpwr < 0 {
            mult = Mantissa([0xcccc_cccc; LIMBS]);
            mult.set(LIMBS - 1, 0xcccc_cccd);
            extratwos = -2;
        } else if tenpwr > 0 {
            mult.set(0, 5 << 29);
            extratwos = 3;
        }
        let mut power = tenpwr.unsigned_abs();
        while power != 0 {
            if power & 1 != 0 {
                twopwr = twopwr
                    .wrapping_add(extratwos)
                    .wrapping_add(mant.multiply(&mult));
            }
            let square = mult;
            extratwos = extratwos
                .wrapping_mul(2)
                .wrapping_add(mult.multiply(&square));
            power >>= 1;
        }
        Ok(Some((mant, twopwr)))
    }

    /// A number in the radix 2, 8 or 16.
    fn convert_binary(&mut self, text: &[u8], bits: u32) -> Result<Option<(Mantissa, i32)>, Halt> {
        let step = bits.signed();
        let mut mant = Mantissa::default();
        let mut twopwr = 0i32;
        let (mut seendot, mut seendigit) = (false, false);
        let mut place = 0usize;
        for (offset, &c) in text.iter().enumerate() {
            let digit = hex_value(c).filter(|digit| digit >> bits == 0);
            if c == b'.' {
                if seendot {
                    self.nonfatal(b"too many periods in floating-point constant")?;
                    return Ok(None);
                }
                seendot = true;
            } else if let Some(value) = digit {
                let width = if seendigit {
                    bits
                } else {
                    value.checked_ilog2().map_or(0, |l| l.wrapping_add(1))
                };
                if !seendigit && value != 0 {
                    seendigit = true;
                    twopwr = twopwr.wrapping_add(width.signed()).wrapping_sub(step);
                }
                if seendigit {
                    for shift in (0..width).rev() {
                        if value >> shift & 1 != 0 {
                            mant.set_bit(place);
                        }
                        place = place.wrapping_add(1);
                    }
                    if !seendot {
                        twopwr = twopwr.wrapping_add(step);
                    }
                } else if seendot {
                    twopwr = twopwr.wrapping_sub(step);
                }
            } else if c == b'p' || c == b'P' {
                let Some(exponent) =
                    self.read_exponent(from(text, offset.wrapping_add(1)), 20000)?
                else {
                    return Ok(None);
                };
                twopwr = twopwr.wrapping_add(exponent);
                break;
            } else if c != b'_' {
                self.nonfatal(&bfmt!(
                    "floating-point constant: `",
                    Char(c),
                    "' is invalid character"
                ))?;
                return Ok(None);
            }
        }
        Ok(Some((mant, if seendigit { twopwr } else { 0 })))
    }

    fn packed_bcd(
        &mut self,
        text: &[u8],
        minus: bool,
        format: &IeeeFormat,
    ) -> Result<Option<Vec<u8>>, Halt> {
        if format.bytes != 10 {
            self.nonfatal(b"packed BCD requires an 80-bit format")?;
            return Ok(None);
        }
        let mut result = Vec::with_capacity(10);
        let mut low = None;
        let mut count = 0usize;
        for &c in text.iter().rev() {
            match c {
                b'0'..=b'9' => {
                    let digit = c.wrapping_sub(b'0');
                    if let Some(low) = low.take() {
                        if count < 9 {
                            result.push(digit << 4 | low);
                        }
                        count = count.wrapping_add(1);
                    } else {
                        if count == 9 {
                            self.warn(
                                WARN_OTHER | ERR_PASS2,
                                b"packed BCD truncated to 18 digits",
                            )?;
                        }
                        low = Some(digit);
                    }
                }
                b'_' => {}
                _ => {
                    self.nonfatal(&bfmt!(
                        "invalid character `",
                        Char(c),
                        "' in packed BCD constant"
                    ))?;
                    return Ok(None);
                }
            }
        }
        if let Some(low) = low {
            if count < 9 {
                result.push(low);
            }
        }
        result.resize(9, 0);
        result.push(if minus { 0x80 } else { 0 });
        Ok(Some(result))
    }

    /// The bytes of a constant, the lowest one first. `None` comes after an error message.
    pub(crate) fn float_const(
        &mut self,
        text: &[u8],
        minus: bool,
        ffmt: i32,
    ) -> Result<Option<Vec<u8>>, Halt> {
        let Some(format) = float_format(ffmt) else {
            return Ok(None);
        };
        let expmax = 1i32 << format.exponent.wrapping_sub(1);
        // The place of the integer bit.
        let one = format.exponent.wrapping_add(format.explicit);
        let exponent_shift = 31usize.wrapping_sub(format.exponent);
        let bits = format.bytes.wrapping_mul(8);
        let rounding = self.float.rounding;
        let mut mant = Mantissa::default();
        let mut exponent = 0i32;

        if matches!(text.last(), Some(b'P' | b'p')) {
            let digits = upto(text, text.len().wrapping_sub(1));
            return self.packed_bcd(digits, minus, format);
        }

        let mut kind = if at(text, 0) == b'_' {
            match at(text, 3) {
                b'n' | b'N' | b'q' | b'Q' => Kind::QuietNan,
                b's' | b'S' => Kind::SignalingNan,
                b'i' | b'I' => Kind::Infinity,
                _ => {
                    self.nonfatal(&bfmt!(
                        "internal error: unknown FP constant token `",
                        text,
                        "'"
                    ))?;
                    Kind::QuietNan
                }
            }
        } else {
            let converted = match (at(text, 0), at(text, 1).to_ascii_lowercase()) {
                (b'0', b'x' | b'h') => self.convert_binary(from(text, 2), 4),
                (b'0', b'o' | b'q') => self.convert_binary(from(text, 2), 3),
                (b'0', b'b' | b'y') => self.convert_binary(from(text, 2), 1),
                (b'0', b'd' | b't') => self.convert_decimal(from(text, 2)),
                (b'0', b'p') => return self.packed_bcd(from(text, 2), minus, format),
                (b'$', _) => self.convert_binary(from(text, 1), 4),
                _ => self.convert_decimal(text),
            }?;
            match converted {
                None => Kind::QuietNan,
                Some((value, power)) if value.test_bit(0) => {
                    mant = value;
                    exponent = power.wrapping_sub(1);
                    if exponent >= 2i32.wrapping_sub(expmax) && exponent <= expmax {
                        Kind::Normal
                    } else if exponent > 0 {
                        self.warn(
                            WARN_FLOAT_OVERFLOW | ERR_PASS2,
                            b"overflow in floating-point constant",
                        )?;
                        Kind::Infinity
                    } else {
                        Kind::Denormal
                    }
                }
                Some(_) => Kind::Zero,
            }
        };

        if kind == Kind::Denormal {
            let shift = 2i32
                .wrapping_sub(expmax)
                .wrapping_sub(exponent)
                .wrapping_add(i32::try_from(one).unwrap_or(0));
            mant.shift_right(usize::try_from(shift).unwrap_or(usize::MAX));
            mant.round(rounding, minus, bits);
            if mant.test_bit(one) {
                // Rounded up to the smallest normal number.
                if format.explicit == 0 {
                    mant.clear_bit(one);
                }
                mant.or(0, 1 << exponent_shift);
            } else if self.float.daz || mant.is_zero() {
                self.warn(
                    WARN_FLOAT_UNDERFLOW | ERR_PASS2,
                    b"underflow in floating-point constant",
                )?;
                kind = Kind::Zero;
            } else {
                self.warn(
                    WARN_FLOAT_DENORM | ERR_PASS2,
                    b"denormal floating-point constant",
                )?;
            }
        } else if kind == Kind::Normal {
            exponent = exponent.wrapping_add(expmax).wrapping_sub(1);
            mant.shift_right(one);
            mant.round(rounding, minus, bits);
            if mant.test_bit(one.wrapping_sub(1)) {
                mant.shift_right(1);
                exponent = exponent.wrapping_add(1);
                if exponent >= (expmax << 1).wrapping_sub(1) {
                    self.warn(
                        WARN_FLOAT_OVERFLOW | ERR_PASS2,
                        b"overflow in floating-point constant",
                    )?;
                    kind = Kind::Infinity;
                }
            }
            if kind == Kind::Normal {
                if format.explicit == 0 {
                    mant.clear_bit(one);
                }
                mant.or(0, exponent.unsigned() << exponent_shift);
            }
        }

        match kind {
            Kind::Denormal | Kind::Normal => {}
            Kind::Zero => mant = Mantissa::default(),
            Kind::Infinity | Kind::QuietNan | Kind::SignalingNan => {
                mant = Mantissa::default();
                for bit in 1..=format.exponent {
                    mant.set_bit(bit);
                }
                if format.explicit != 0 {
                    mant.set_bit(one);
                }
                if kind == Kind::QuietNan {
                    mant.set_bit(one.wrapping_add(1));
                } else if kind == Kind::SignalingNan {
                    mant.set_bit(one.wrapping_add(format.mantissa));
                }
            }
        }
        if minus {
            mant.set_bit(0);
        }

        let bytes = mant
            .0
            .iter()
            .flat_map(|limb| limb.to_be_bytes())
            .take(format.bytes);
        let mut result: Vec<u8> = bytes.collect();
        result.reverse();
        Ok(Some(result))
    }
}
