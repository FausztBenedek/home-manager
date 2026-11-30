{ pkgs, lib, ... }:
let
  # On macOS draw.io is installed as a desktop app; expose its CLI on PATH.
  # Usage: drawio -x -f png -o out.png in.drawio
  drawioCli = pkgs.writeShellScriptBin "drawio" ''
    exec /Applications/draw.io.app/Contents/MacOS/draw.io "$@"
  '';
in
{
  config = {
    home.packages = [
      pkgs.mermaid-cli
      pkgs.fswatch
      (pkgs.writeShellScriptBin "start-mermaid-sketch" (builtins.readFile ./start-mermaid.sh))
      (if pkgs.stdenv.isDarwin then drawioCli else pkgs.drawio)
    ];
    home.sessionVariables = {
      MMDC_PUPPETEER_CONFIG = ./mac-mmdc-puppeteer.json;
      MMDC_EXEMPLE_FILE = ./example.mermaid;
    };
  };
}
