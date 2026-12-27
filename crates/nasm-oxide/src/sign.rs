//! Casts between a signed integer and the unsigned one of the same size, which keep the bits.

pub(crate) trait Sign: Copy {
    type Signed;
    type Unsigned;
    fn signed(self) -> Self::Signed;
    fn unsigned(self) -> Self::Unsigned;
}

macro_rules! sign {
    ($($signed:ident $unsigned:ident),*) => {$(
        sign!(@ $signed $signed $unsigned);
        sign!(@ $unsigned $signed $unsigned);
    )*};
    (@ $own:ident $signed:ident $unsigned:ident) => {
        impl Sign for $own {
            type Signed = $signed;
            type Unsigned = $unsigned;
            #[inline]
            fn signed(self) -> $signed {
                self as $signed
            }
            #[inline]
            fn unsigned(self) -> $unsigned {
                self as $unsigned
            }
        }
    };
}

sign!(i8 u8, i16 u16, i32 u32, i64 u64, isize usize);

#[cfg(test)]
mod tests {
    use super::Sign;

    #[test]
    fn keeps_the_bits() {
        assert_eq!((-1i32).unsigned(), u32::MAX);
        assert_eq!((1u64 << 63).signed(), i64::MIN);
        assert_eq!(0x80u8.signed().unsigned(), 0x80);
        assert_eq!(usize::MAX.signed(), -1);
    }
}
