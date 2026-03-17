{pkgs, ...}:
pkgs.mkShell {
  name = "rust";
  buildInputs = with pkgs; [
    cargo
    rustc
    rust-analyzer
    clippy
  ];
  shellHook = "echo 'Cargado shell Rust'";
}
