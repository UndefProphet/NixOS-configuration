{ lib, ... }: {
  flake.modules.nixos.collections =
    { config, pkgs, ... }:
    let
      cfg = config.collections;
    in
    {
      options.collections = {
        core = lib.mkEnableOption { };
        terminal = lib.mkEnableOption { };
        ssh = lib.mkEnableOption { };
        neural-garbage = lib.mkEnableOption { };
        graphical-environment = lib.mkEnableOption { };

        packages = {
          nix-utilities = lib.mkEnableOption { };
          generic = lib.mkEnableOption { };

          creative = {
            enable = lib.mkEnableOption { };
            audio = lib.mkEnableOption { };
            video = lib.mkEnableOption { };
            photography = lib.mkEnableOption { };
            recording = lib.mkEnableOption { };
          };

          gaming = lib.mkEnableOption { };
          wayland-utilities = lib.mkEnableOption { };
        };
      };

      config = lib.mkMerge [

        (lib.mkIf cfg.core {
          conf.system.hjem.enable = lib.mkDefault true;
          conf.secrets.enable = lib.mkDefault true;
          conf.system.nix.enable = lib.mkDefault true;
          conf.boot.grub.enable = lib.mkDefault true;
          conf.user.enable = lib.mkDefault true;
          conf.system.run0.enable = lib.mkDefault true;
          conf.system.kmscon.enable = lib.mkDefault true;
          conf.networking.enable = lib.mkDefault true;
        })

        (lib.mkIf cfg.terminal {
          conf.terminal = {
            fish.enable = true;
            kitty.enable = true;

            programs = {
              direnv.enable = true;
              nh = {
                enable = true;
                flake = "${config.hj.directory}/development/nixos-configuration";
              };
              nix-your-shell.enable = true;
            };
          };

          conf.programs.yazi.enable = true;
          conf.programs.neovim = {
            enable = true;
            defaultEditor = true;
          };
          conf.programs.git.enable = lib.mkDefault true;
        })

        (lib.mkIf cfg.ssh {
          conf.networking.ssh = {
            enable = lib.mkDefault true;
            enableAgent = lib.mkDefault true;
            enableServer = lib.mkDefault true;
          };
        })

        (lib.mkIf cfg.graphical-environment {
          # System
          conf.environment.hyprland.enable = lib.mkDefault true;
          conf.system.audio.enable = lib.mkDefault true;
          conf.environment.ly.enable = lib.mkDefault true;
          conf.environment.qt.enable = lib.mkDefault true;
          conf.environment.filechooser.yazi.enable = lib.mkDefault true;

          # Programs
          conf.programs.glide.enable = lib.mkDefault true;
          conf.programs.zathura.enable = lib.mkDefault true;
          hj.packages = with pkgs; [
            keepassxc
            equibop
            wiremix
            bluetui
            btop
            discord
            vlc
          ];
        })

        (lib.mkIf cfg.neural-garbage {
          conf.programs = {
            opencode.enable = true;
          };
        })

        # Packages
        (lib.mkIf cfg.packages.generic {
          conf.programs.spicetify.enable = lib.mkDefault true;
          conf.programs.yt-dlp.enable = lib.mkDefault true;
        })
        (lib.mkIf cfg.packages.createive.enable {
          collections.packages.creative = {
            audio = lib.mkDefault true;
            video = lib.mkDefault true;
            photography = lib.mkDefault true;
            recording = lib.mkDefault true;
          };
        })
        (lib.mkIf cfg.packages.gaming {
          conf.gaming.steam.enable = lib.mkDefault true;
        })
        (lib.mkIf cfg.packages.nix-utilities { })
        (lib.mkIf cfg.packages.wayland-utilities { })
      ];
    };
}
