use image::codecs::avif::AvifEncoder;
use image::{Rgb, RgbImage};

fn main() {
    let picture = RgbImage::from_fn(320, 240, |x, y| Rgb([x as u8, y as u8, (x * y / 64) as u8]));
    let mut file = Vec::new();
    picture
        .write_with_encoder(AvifEncoder::new_with_speed_quality(&mut file, 6, 80))
        .expect("the picture is encoded");
    assert_eq!(&file[4..12], b"ftypavif");
    println!("an AVIF file of {} bytes", file.len());
}
