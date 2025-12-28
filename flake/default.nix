{ inputs, lib, ... }:
{
  imports = [
    inputs.flake-parts.flakeModules.partitions
  ];

  partitions.dev = {
    module = ./dev;
    extraInputsFlake = ./dev;
  };

  partitionedAttrs = lib.genAttrs [ "checks" "ci" "devShells" "formatter" ] (_: "dev");
}
