{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib) mkIf mkOption;
  inherit (lib.types) enum;
  cfg = config.boot.loader.akgrub;
  shared_icons = ./icons;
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
      theme =
        let
          # shared icons folder
          akgrub_theme_package = pkgs.runCommand "akgrub-${cfg.theme}" { } ''
            mkdir -p "$out"
            cp -rL ${theme_directory}/. "$out/"
            rm -rf "$out/icons"
            cp -rL ${shared_icons}/. "$out/icons"
          '';
        in
        akgrub_theme_package;
      splashImage = "${theme_directory}/background.png";
    };
  };
}
