{ inputs, ... }: {
  flake-file.inputs.millennium.url = "github:nolight132/millennium-nix";

  den.aspects.gaming.nixos = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      shtris
      r2modman
      antimicrox
      gogdl
      steamtinkerlaunch # for bethesda modding
      wine # exclusively for pkmcc
      prismlauncher # for minecraft
    ];

    nixpkgs.overlays = [ inputs.millennium.overlays.default ];

    programs.steam = {
      enable = true;
      package = pkgs.millennium-steam;
      extraCompatPackages = with pkgs; [
          steamtinkerlaunch
        ];
    };
  };
}
