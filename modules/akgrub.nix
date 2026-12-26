{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib) mkEnableOption mkIf;
  cfg = config.boot.loader.akgrub;
in
{
  imports = [ ../themes ];

  options.boot.loader.akgrub.enable = mkEnableOption "GNU GRUB but Arknights (and Endfield too).";

  config = mkIf cfg.enable {
    boot.loader = {
      systemd-boot.enable = false;
      grub = {
        enable = true;
        font = "${pkgs.nerd-fonts.go-mono}/share/fonts/truetype/NerdFonts/GoMono/GoMonoNerdFont-Regular.ttf";
        fontSize = 16;
        splashMode = "normal";
      };
    };
  };
}
