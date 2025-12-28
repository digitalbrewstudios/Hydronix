{
  inputs = {
		nixpkgs.url = "path:../..";

		devshell = {
			url = "github:numtide/devshell";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		treefmt-nix = {
			url = "github:numtide/treefmt-nix";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		git-hooks-nix = {
			url = "github:cachix/git-hooks.nix";
			inputs.nixpkgs.follows = "nixpkgs";
		};
  };

  # This flake is only used for its inputs.
  outputs = _: { };
}
