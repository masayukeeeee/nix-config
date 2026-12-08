{ self, pkgs, ... }: {
  imports = [
    ./darwin.nix
  ];

  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
  # Preserve existing files before replacing them with managed symlinks.
  home-manager.backupFileExtension = "backup";
  home-manager.extraSpecialArgs = { inherit self; };

  home-manager.users.masayukisakai = {
    imports = [
      ../../users/masayukisakai/home.nix
    ];

    home.packages = [
      self.inputs.rex.packages.aarch64-darwin.rex
    ];
  };

  environment.systemPackages = [
    (pkgs.callPackage ../../packages/rex-app.nix { })
  ];

  nixpkgs.config.allowUnfreePredicate = pkg:
  builtins.elem (pkgs.lib.getName pkg) [
    "rex-app"
  ];
}
