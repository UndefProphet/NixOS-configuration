{ lib, ... }:
{

  flake.modules.nixos.git =
    {
      config,
      pkgs,
      ...
    }:
    let
      cfg = config.conf.programs.git;
    in
    {
      options.conf.programs.git =
        with lib.types;
        with lib;
        {

          enable = mkEnableOption {
            description = "Enable git";
          };

        };

      config = lib.mkIf cfg.enable {

        programs.git = {
          enable = true;
          lfs.enable = true;
          config = {
            init = {
              defaultBranch = "main";
            };
            url = {
              "https://github.com/" = {
                insteadOf = [
                  "gh:"
                  "github:"
                ];
              };
            };
          };
        };

        hj = {
          packages = with pkgs; [ lazygit ];
        };
      };

    };
}
