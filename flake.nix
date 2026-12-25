{
  description = "Arknights GRUB.";

  inputs = {
    git-hooks.url = "github:cachix/git-hooks.nix";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
  };

  outputs =
    { self, ... }@inputs:
    let
      system_architecture = "x86_64-linux";
      pkgs = inputs.nixpkgs.legacyPackages.${system_architecture};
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

      ###############
      #### DEVEL ####
      ###############

      # Run the hooks with `nix fmt`.
      formatter.${system_architecture} = self.checks.${system_architecture}.pre-commit-check.formatter;
      # Run the hooks in a sandbox with `nix flake check`.
      checks.${system_architecture} = {
        pre-commit-check = inputs.git-hooks.lib.${system_architecture}.run {
          src = ./.;
          hooks = {
            deadnix.enable = true;
            nixfmt.enable = true;
            statix.enable = true;
          };
        };
      };
      # Enter a development shell with `nix develop`.
      # The hooks will be installed automatically.
      # Or run pre-commit manually with `nix develop -c pre-commit run --all-files`
      devShells.${system_architecture}.default =
        let
          inherit (self.checks.${system_architecture}.pre-commit-check) shellHook enabledPackages;
        in
        pkgs.mkShell {
          inherit shellHook;
          buildInputs = enabledPackages;
        };
    };
}
