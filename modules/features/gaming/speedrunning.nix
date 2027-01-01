{ inputs, ... }: {
  den.aspects.speedrunning = {
    nixos = { config, pkgs, ... }: {
      programs.obs-studio = {
        enable = true;
        plugins = with pkgs.obs-studio-plugins; [ obs-livesplit-one wlrobs obs-vkcapture ];
      };

      environment.systemPackages = [
        pkgs.obs-studio-plugins.obs-livesplit-one
        (pkgs.writeShellScriptBin "start-silksong" ''
          exec /run/current-system/sw/bin/steam steam://rungameid/1030300
        '')
      ];

      boot.kernel.sysctl."kernel.yama.ptrace_scope" = 0; # so that livesplit can read the game's memory
    };
  };
}
