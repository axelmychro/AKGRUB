{ config, lib, ... }:
let
  inherit (lib) mkEnableOption mkIf;
  cfg = config.boot.loader.akgrub;
in
{
  options.boot.loader.akgrub.enable = mkEnableOption "GNU GRUB but Arknights (and Endfield too).";

  config = mkIf cfg.enable {
    boot.loader = {
      systemd-boot.enable = false;
      grub = {
        enable = true;

        backgroundColor = "#ffffff";
        theme = "";
        font = "";
        fontSize = 16;
        splashImage = null;
        splashMode = "normal";
      };
    };
  };
}
