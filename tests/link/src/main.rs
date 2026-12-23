unsafe extern "C" {
    safe fn add_two(value: u32) -> u32;
}

fn main() {
    assert_eq!(add_two(40), 42);
    println!("linked");
}
