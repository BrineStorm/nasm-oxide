fn main() {
    let mut build = nasm_rs::Build::new();
    if std::env::var("CARGO_CFG_TARGET_VENDOR").unwrap() == "apple" {
        build.flag("--gprefix").flag("_");
    }
    build
        .min_version(2, 15, 0)
        .include("src")
        .define("TWO", "2")
        .rerun_if_changed(true)
        .files(["src/add.asm", "src/a_file_with_a_long_name.asm"])
        .compile("sums")
        .unwrap();
    println!("cargo:rustc-link-lib=static=sums");
    println!("cargo:rerun-if-changed=build.rs");
}
