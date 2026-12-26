{ config, lib, ... }:
let
  inherit (lib) mkIf mkOption;
  inherit (lib.types) enum;
  cfg = config.boot.loader.akgrub;
  theme_directory = ./. + "/${cfg.theme}";
in
{
  options.boot.loader.akgrub.theme = mkOption {
    type = enum [
      "priestess"
      "theresa"
    ];
    default = "priestess";
    example = "theresa";
    description = "Select a character's theme.";
  };

  config = mkIf cfg.enable {
    boot.loader.grub = {
      backgroundColor = "#ffffff";
      theme = theme_directory;
      splashImage = "${theme_directory}/background.png";
    };
  };
}
