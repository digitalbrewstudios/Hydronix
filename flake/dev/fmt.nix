{ inputs, ... }:
{
  inputs = [
    inputs.treefmt-nix.flakeModule
  ];

  perSystem =
    {
      pkgs,
      config,
      system,
      ...
    }:
    {
      treefmt = {
        projectRootFile = "flake.nix";
        programs = {
          rustfmt.enable = true;
        };

        #Rustfmt require nightly.
        settings.formatter.rustfmt = {
          command = "${pkgs.rust-bin.selectLatestNightlyWith (toolchain: toolchain.default)}/bin/rustfmt";
					options = "--edition 2024";
        };
      };
    };
}
