{ lib, ... }: {
  flake.modules.nixos.fish =
    {
      config,
      pkgs,
      username,
      ...
    }:
    let
      cfg = config.conf.programs.opencode;
    in
    {
      options.conf.programs.opencode = {

        enable = lib.mkEnableOption {
          description = "Enable opencode";
        };

      };

      config = lib.mkIf cfg.enable {

        hj.programs.opencode = {
          enable = true;
          cli = {
            theme = {
              name = "system";
            };
            diffs = {
              wrap = "word";
            };
            session = {
              sidebar = "auto";
              scrollbar = true;
              thinking = "show";
              grouping = "auto";
              verbosity = "high";
              image_preview = true;
              tps = true;
              markdown = "rendered";
            };
            animations = true;
          };
          # enableMcpIntegration = true;

          extraPackages = with pkgs; [
            nodejs
          ];

          settings = {

            mcp.servers = {
              context7 = {
                type = "remote";
                url = "https://mcp.context7.com/mcp";
                oauth = false;
                headers = {
                  "CONTEXT7_API_KEY" = "{file:${config.sops.secrets."mcp/context7".path}}";
                };
              };

              tavily = {
                type = "local";
                command = [
                  "npx"
                  "-y"
                  "tavily-mcp"
                ];
                environment = {
                  TAVILY_API_KEY = "{file:${config.sops.secrets."mcp/tavily".path}}";
                };
              };

              n8n-mcp = {
                type = "remote";
                url = "https://n8n.uprph.dev/mcp-server/http";
                oauth = false;
                headers = {
                  Authorization = "Bearer {file:${config.sops.secrets."mcp/n8n".path}}";
                };
              };
            };
          };
        };

      };
    };
}
