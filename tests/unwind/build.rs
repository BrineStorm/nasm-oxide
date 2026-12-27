fn main() {
    println!("cargo:rerun-if-env-changed=UNWIND_SOURCE");
    // The random functions of maint/fuzz_unwind.py may have warnings.
    let other = std::env::var("UNWIND_SOURCE").ok();
    let mut build = nasm_rs::Build::new();
    if other.is_none() {
        build.flag("-Werror");
    }
    build
        .file(other.as_deref().unwrap_or("src/functions.asm"))
        .unwind(true)
        .rerun_if_changed(true)
        .compile("functions")
        .unwrap();
    // Some of its code has no tables, and there is a warning about it.
    nasm_rs::Build::new()
        .file("src/parts.asm")
        .unwind(true)
        .rerun_if_changed(true)
        .compile("parts")
        .unwrap();
    println!("cargo:rustc-link-lib=static=functions");
    println!("cargo:rustc-link-lib=static=parts");
    println!("cargo:rerun-if-changed=build.rs");
}
