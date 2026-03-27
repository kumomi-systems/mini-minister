{ pkgs ? import <nixpkgs> { } }:

pkgs.mkShell rec {
  nativeBuildInputs = with pkgs; [
    pkg-config
  ];
  buildInputs = with pkgs; [
    udev
    alsa-lib-with-plugins
    vulkan-loader
    
    # X11
    xorg.libX11
    xorg.libXcursor
    xorg.libXi
    xorg.libXrandr

    # Wayland
    libxkbcommon
    wayland
  ];
  LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath buildInputs;

  shellHook = ''
    if [ `command -v code` ]; then
      mkdir -p .vscode
      echo '{"[markdown]":{"editor.wordWrap":"wordWrapColumn","editor.wordWrapColumn":80}}' > .vscode/settings.json
    fi
  '';
}