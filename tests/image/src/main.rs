use image::codecs::avif::AvifEncoder;
use image::{Rgb, RgbImage};

fn encode(picture: &RgbImage, speed: u8) -> Vec<u8> {
    let mut file = Vec::new();
    picture
        .write_with_encoder(AvifEncoder::new_with_speed_quality(&mut file, speed, 80))
        .expect("the picture is encoded");
    assert_eq!(&file[4..12], b"ftypavif");
    file
}

/// Prints the milliseconds for each speed of the encoder and writes the results.
/// The arguments are a picture and the start of the names of the results.
#[cfg(feature = "measure")]
fn main() {
    let mut arguments = std::env::args().skip(1);
    let picture = arguments.next().expect("the name of a picture");
    let output = arguments
        .next()
        .expect("the start of the names of the results");
    let picture = image::open(picture)
        .expect("the picture is read")
        .into_rgb8();
    for speed in [4, 6, 8, 10] {
        let start = std::time::Instant::now();
        let file = encode(&picture, speed);
        println!("{speed} {}", start.elapsed().as_millis());
        std::fs::write(format!("{output}-{speed}.avif"), file).expect("the result is written");
    }
}

#[cfg(not(feature = "measure"))]
fn main() {
    let picture = RgbImage::from_fn(320, 240, |x, y| Rgb([x as u8, y as u8, (x * y / 64) as u8]));
    println!("an AVIF file of {} bytes", encode(&picture, 6).len());
}
