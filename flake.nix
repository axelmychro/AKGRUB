{
  description = "Arknights GRUB.";

  inputs.devel.url = "github:axelmychro/devel";

  outputs =
    { self, devel }:
    let
      dev = devel.lib.mkDevel { src = self; };
    in
    {
      nixosModules =
        let
          akgrub = ./modules/akgrub.nix;
        in
        {
          inherit akgrub;
          default = akgrub;
        };

      inherit (dev) checks formatter devShells;
    };
}
