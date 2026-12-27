fn main() {
    nasm_rs::Build::new()
        .file("src/functions.asm")
        .flag("-Werror")
        .unwind(true)
        .rerun_if_changed(true)
        .compile("functions")
        .unwrap();
    println!("cargo:rustc-link-lib=static=functions");
    println!("cargo:rerun-if-changed=build.rs");
}
