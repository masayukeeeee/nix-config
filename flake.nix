{
	description = "A flake to provision my environment";

	inputs = {
		nixpkgs = {
			url = "github:nixos/nixpkgs?ref=nixos-unstable";
		};

		home-manager = {
			url = "github:nix-community/home-manager";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		nix-darwin = {
			url = "github:LnL7/nix-darwin";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		rex = {
			url = "https://pkgs.superlogical.com/rex/nix/stable.tar.gz";
		};
	};

	outputs = { self, nixpkgs, home-manager, nix-darwin, ... }: {
		darwinConfigurations = {
			"MasayukiSakainoMacBook-Air" = nix-darwin.lib.darwinSystem {
				# NOTE: Avoid `builtins.currentSystem` here; flake evaluation is pure by default.
				system = "aarch64-darwin";
				specialArgs = { inherit self; };
				modules = [
					./hosts/MasayukiSakainoMacBook-Air/default.nix
					home-manager.darwinModules.home-manager
				];
			};

			"2023-X0160" = nix-darwin.lib.darwinSystem {
				# NOTE: Avoid `builtins.currentSystem` here; flake evaluation is pure by default.
				system = "aarch64-darwin";
				specialArgs = { inherit self; };
				modules = [
					./hosts/2023-X0160/default.nix
					home-manager.darwinModules.home-manager
				];
			};
		};
	};
}

