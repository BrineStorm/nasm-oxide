fn main() {
    nasm_rs::Build::new()
        .file("src/functions.asm")
        .flag("-Werror")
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
