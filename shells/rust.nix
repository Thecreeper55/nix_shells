{pkgs, ...}:
pkgs.mkShell {
  name = "rust";
  buildInputs = with pkgs; [
    cargo
    rustc
    rustfmt
    rust-analyzer
    clippy
    cargo-generate
  ];

  env.RUST_SRC_PATH = "${pkgs.rust.packages.stable.rustPlatform.rustLibSrc}";

  shellHook = ''
    echo 'Cargado shell Rust'
  '';
}
