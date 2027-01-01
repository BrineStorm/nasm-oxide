//! Calls the assembly of the projects that the features turn on and checks the results.

/// A picture with edges and smooth parts, three bytes for each pixel.
#[cfg(feature = "media")]
fn picture(width: usize, height: usize) -> Vec<u8> {
    let pixel = |x: usize, y: usize| {
        let edge = if (x / 24 + y / 16) % 2 == 0 { 64 } else { 0 };
        [
            x * 180 / width + edge,
            y * 180 / height + edge,
            (x + y) % 128 + edge,
        ]
    };
    let places = (0..height).flat_map(|y| (0..width).map(move |x| (x, y)));
    places
        .flat_map(|(x, y)| pixel(x, y).map(|part| part as u8))
        .collect()
}

/// The mean difference between the bytes of two pictures.
#[cfg(feature = "media")]
fn difference(one: &[u8], two: &[u8]) -> f64 {
    assert_eq!(one.len(), two.len());
    let sum: u64 = one
        .iter()
        .zip(two)
        .map(|(a, b)| u64::from(a.abs_diff(*b)))
        .sum();
    sum as f64 / one.len() as f64
}

/// Writes a JPEG file, so two runs with and without `JSIMD_FORCENONE=1` can be compared.
#[cfg(feature = "media")]
fn jpeg(path: &str) {
    let (width, height) = (640, 480);
    let pixels = picture(width, height);
    let mut encoder = mozjpeg::Compress::new(mozjpeg::ColorSpace::JCS_RGB);
    encoder.set_size(width, height);
    encoder.set_quality(90.0);
    let mut encoder = encoder.start_compress(Vec::new()).unwrap();
    encoder.write_scanlines(&pixels).unwrap();
    let file = encoder.finish().unwrap();

    let decoder = mozjpeg::Decompress::new_mem(&file).unwrap();
    let mut decoder = decoder.rgb().unwrap();
    let decoded: Vec<u8> = decoder.read_scanlines().unwrap();
    decoder.finish().unwrap();
    let difference = difference(&pixels, &decoded);
    println!(
        "mozjpeg: {} bytes, mean difference {difference:.2}",
        file.len()
    );
    assert!(difference < 8.0);
    std::fs::write(path, [file, decoded].concat()).unwrap();
}

#[cfg(feature = "media")]
fn h264() {
    use openh264::formats::{RgbSliceU8, YUVBuffer, YUVSource};
    let (width, height) = (640, 480);
    let pixels = picture(width, height);
    let source = YUVBuffer::from_rgb8_source(RgbSliceU8::new(&pixels, (width, height)));
    let mut encoder = openh264::encoder::Encoder::new().unwrap();
    let mut decoder = openh264::decoder::Decoder::new().unwrap();
    let mut frames = 0;
    for _ in 0..10 {
        let packet = encoder.encode(&source).unwrap().to_vec();
        if let Some(frame) = decoder.decode(&packet).unwrap() {
            assert_eq!(frame.dimensions(), (width, height));
            let mut decoded = vec![0; pixels.len()];
            frame.write_rgb8(&mut decoded);
            let difference = difference(&pixels, &decoded);
            println!(
                "openh264: {} bytes, mean difference {difference:.2}",
                packet.len()
            );
            assert!(difference < 24.0);
            frames += 1;
        }
    }
    assert!(frames >= 8, "{frames} frames");
}

#[cfg(feature = "openssl")]
fn openssl() {
    use openssl::{ec, hash, nid::Nid, pkey::PKey, rsa::Rsa, sign, symm};
    let hex = |bytes: &[u8]| {
        bytes
            .iter()
            .map(|byte| format!("{byte:02x}"))
            .collect::<String>()
    };
    println!("{}", openssl::version::version());

    // The examples of FIPS 180-4.
    let sums = [
        (
            hash::MessageDigest::sha1(),
            "a9993e364706816aba3e25717850c26c9cd0d89d",
        ),
        (
            hash::MessageDigest::sha256(),
            "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad",
        ),
    ];
    for (kind, sum) in sums {
        assert_eq!(hex(&hash::hash(kind, b"abc").unwrap()), sum);
    }

    // The first block of the example for AES-128 in FIPS 197.
    let key: Vec<u8> = (0..16).collect();
    let text: Vec<u8> = (0..16).map(|number| number * 0x11).collect();
    let block = symm::encrypt(symm::Cipher::aes_128_ecb(), &key, None, &text).unwrap();
    assert_eq!(hex(&block[..16]), "69c4e0d86a7b0430d8cdb78070b4c55a");

    let text: Vec<u8> = (0..100_003u32).map(|number| (number * 7) as u8).collect();
    for cipher in [
        symm::Cipher::aes_128_gcm(),
        symm::Cipher::aes_256_gcm(),
        symm::Cipher::chacha20_poly1305(),
    ] {
        let key = vec![7; cipher.key_len()];
        let (nonce, mut tag) = ([9; 12], [0; 16]);
        let secret =
            symm::encrypt_aead(cipher, &key, Some(&nonce), b"more", &text, &mut tag).unwrap();
        let open =
            |tag: &[u8]| symm::decrypt_aead(cipher, &key, Some(&nonce), b"more", &secret, tag);
        assert_eq!(open(&tag).unwrap(), text);
        tag[0] ^= 1;
        assert!(open(&tag).is_err());
    }

    let group = ec::EcGroup::from_curve_name(Nid::X9_62_PRIME256V1).unwrap();
    let keys = [
        PKey::from_rsa(Rsa::generate(2048).unwrap()).unwrap(),
        PKey::from_ec_key(ec::EcKey::generate(&group).unwrap()).unwrap(),
    ];
    for key in keys {
        let kind = hash::MessageDigest::sha256();
        let mut signer = sign::Signer::new(kind, &key).unwrap();
        let signature = signer.sign_oneshot_to_vec(&text).unwrap();
        for (text, good) in [(&text[..], true), (&text[1..], false)] {
            let mut verifier = sign::Verifier::new(kind, &key).unwrap();
            assert_eq!(verifier.verify_oneshot(&signature, text).unwrap(), good);
        }
    }
    println!("openssl: digests, ciphers and signatures are right");
}

fn main() {
    #[cfg(feature = "media")]
    {
        let path = std::env::args().nth(1);
        jpeg(&path.expect("the path for the JPEG file"));
        h264();
    }
    #[cfg(feature = "openssl")]
    openssl();
}
