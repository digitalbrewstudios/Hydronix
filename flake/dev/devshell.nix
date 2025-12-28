{ inputs, ... }:
{
  imports = [
    inputs.devshell.flakeModule
  ];
  perSystem =
    {
      pkgs,
      config,
      ...
    }:
    {
      devshells.default = {
        devshell.startup.pre-commit.text = config.pre-commit.installationScript;
        devshell.packages = with pkgs; [
          #pkgs.rust-bin..selectLatestNightlyWith (toolchain: toolchain.minimal)
          config.formatter
          cargo-nextest
          playwright
          tailwindcss_4
          dioxus-cli
          bacon
        ];
      };
    };
}
