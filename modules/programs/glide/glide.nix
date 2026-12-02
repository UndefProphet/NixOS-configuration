{ lib, ... }: {
  flake.modules.nixos.glide =
    { config, pkgs, ... }:
    let
      cfg = config.conf.programs.glide;
      palette = config.palette.baseColors.hex;
      fontFamily = config.palette.fonts.monospace.name;

      userChromeCss =
        with palette;
        # css
        ''
          :root {
            --glide-font-family: "${fontFamily}", monospace;
            --glide-font-family-sans: "${fontFamily}", monospace;
            --glide-cmdl-font-family: "${fontFamily}", monospace;
            --glide-cmplt-font-family: "${fontFamily}", monospace;

            /* Square every chrome element (tokens cover shadow DOM, the reset
               below catches the rest). */
            --border-radius-circle: 0 !important;
            --border-radius-xsmall: 0 !important;
            --border-radius-small: 0 !important;
            --border-radius-medium: 0 !important;
            --border-radius-large: 0 !important;
            --border-radius-xlarge: 0 !important;
            --button-border-radius: 0 !important;
            --toolbarbutton-border-radius: 0 !important;
            --tab-border-radius: 0 !important;
            --urlbar-border-radius: 0 !important;
            --urlbarview-border-radius: 0 !important;
            --panel-border-radius: 0 !important;
            --panel-menuitem-border-radius: 0 !important;
            --popup-border-radius: 0 !important;
            --card-border-radius: 0 !important;
            --input-border-radius: 0 !important;
            --sidebar-box-start-start-radius: 0 !important;
            --sidebar-box-start-end-radius: 0 !important;

            /* Chrome surfaces (translucent, the window backstop is tinted below). */
            --lwt-accent-color: transparent !important;
            --lwt-accent-color-inactive: transparent !important;
            --lwt-text-color: ${base05.normal} !important;
            --toolbox-background-color-inactive: transparent !important;
            --toolbar-background-color: transparent !important;
            --toolbar-text-color: ${base05.normal} !important;
            --toolbar-bgcolor: transparent !important;
            --toolbar-color: ${base05.normal} !important;
            --toolbar-field-background-color: ${base10.normal} !important;
            --toolbar-field-background-color-focus: ${base10.normal} !important;
            --toolbar-field-text-color: ${base05.normal} !important;
            --toolbar-field-text-color-focus: ${base05.normal} !important;
            --toolbar-field-border-color: ${base01.normal} !important;
            --toolbar-field-border-color-focus: ${base0d.normal} !important;

            /* Generic design tokens used by the sidebar and tab rows. */
            --background-color-canvas: transparent !important;
            --background-color-box: ${base10.normal} !important;
            --text-color: ${base05.normal} !important;
            --border-color: ${base01.normal} !important;
            --link-color: ${base0d.normal} !important;
            --color-accent-primary: ${base0d.normal} !important;
            --background-color-list-item-hover: ${base02.normal} !important;
            --text-color-list-item-hover: ${base05.normal} !important;
            --button-background-color-primary: ${base02.normal} !important;
            --button-background-color-primary-hover: ${base01.normal} !important;
            --button-background-color-primary-active: ${base02.normal} !important;
            --button-text-color-primary: ${base05.normal} !important;
            --button-text-color-primary-hover: ${base05.normal} !important;
            --button-text-color-primary-active: ${base05.normal} !important;
            --button-background-color-ghost-hover: ${base01.normal} !important;
            --button-background-color-ghost-active: ${base02.normal} !important;

            /* Tabs. */
            --tab-background-color: transparent !important;
            --tab-background-color-hover: ${base01.withOpacity} !important;
            --tab-background-color-selected: ${base02.normal} !important;
            --tab-text-color: ${base03.normal} !important;
            --tab-text-color-hover: ${base05.normal} !important;
            --tab-text-color-selected: ${base05.normal} !important;
            --tab-border-color: ${base01.normal} !important;
            --tab-box-shadow-selected: none !important;
            --tab-margin-block: 1px !important;
            --tab-margin-inline-inner: 5px !important;

            /* Sidebar. */
            --sidebar-background-color: transparent !important;
            --sidebar-text-color: ${base05.normal} !important;
            --sidebar-border-color: ${base01.normal} !important;
            --sidebar-box-border-color: ${base01.normal} !important;
            --sidebar-box-background: transparent !important;
            --sidebar-box-color: ${base05.normal} !important;
            --sidebar-divider-color: ${base03.normal} !important;

            /* Popups, menus, panels. */
            --panel-background-color: ${base10.normal} !important;
            --panel-text-color: ${base05.normal} !important;
            --panel-border-color: ${base01.normal} !important;
            --panel-separator-color: ${base01.normal} !important;
            --arrowpanel-background: ${base10.normal} !important;
            --arrowpanel-color: ${base05.normal} !important;
            --arrowpanel-border-color: ${base01.normal} !important;
            --menu-background-color: ${base10.normal} !important;
            --menu-color: ${base05.normal} !important;
            --menu-border-color: ${base01.normal} !important;
            --menuitem-hover-background-color: ${base02.normal} !important;
            --menuitem-disabled-hover-background-color: ${base01.normal} !important;
            --button-background-color: ${base01.normal} !important;
            --button-background-color-hover: ${base02.normal} !important;
            --button-background-color-active: ${base00.normal} !important;
            --button-text-color: ${base05.normal} !important;
            --focus-outline-color: ${base0d.normal} !important;
            --chrome-content-separator-color: ${base01.normal} !important;

            /* Urlbar results. */
            --urlbar-background-color: ${base10.normal} !important;
            --urlbar-background-color-focus: ${base10.normal} !important;
            --urlbar-box-background-color: ${base01.normal} !important;
            --urlbar-box-text-color: ${base05.normal} !important;
            --urlbarview-background-color-hover: ${base02.normal} !important;
            --urlbarview-background-color-selected: ${base02.normal} !important;
            --urlbarview-text-color-selected: ${base05.normal} !important;
            --urlbarview-text-color-secondary: ${base03.normal} !important;
            --urlbarview-separator-color: ${base01.normal} !important;

            /* Neovim is flat: no shadows. */
            --box-shadow-level-1: none !important;
            --box-shadow-level-2: none !important;
            --box-shadow-level-3: none !important;
            --box-shadow-level-4: none !important;
            --panel-box-shadow: none !important;
            --popup-box-shadow: none !important;

            /* Glide command line, status line and completions. */
            --glide-bg: ${base00.normal} !important;
            --glide-fg: ${base05.normal} !important;
            --glide-scrollbar-color: ${base03.normal} ${base00.normal} !important;
            --glide-status-bg: ${base00.normal} !important;
            --glide-status-fg: ${base05.normal} !important;
            --glide-status-border: 1px solid ${base01.normal} !important;
            --glide-status-border-radius: 0 !important;
            --glide-mode-hint: ${base0e.normal} !important;
            --glide-mode-normal: ${base04.normal} !important;
            --glide-mode-insert: ${base16.normal} !important;
            --glide-mode-visual: ${base09.normal} !important;
            --glide-mode-ignore: ${base17.normal} !important;
            --glide-mode-command: ${base12.normal} !important;
            --glide-mode-op-pending: ${base14.normal} !important;
            --glide-fallback-mode: ${base05.normal} !important;
            --glide-search-highlight-color: ${base0a.normal} !important;
            --glide-cmdl-bg: ${base10.normal} !important;
            --glide-cmdl-fg: ${base05.normal} !important;
            --glide-cmplt-bg: ${base10.normal} !important;
            --glide-cmplt-fg: ${base05.normal} !important;
            --glide-cmplt-border-top: 1px solid ${base01.normal} !important;
            --glide-header-first-bg: ${base10.normal} !important;
            --glide-header-second-bg: ${base10.normal} !important;
            --glide-header-third-bg: ${base10.normal} !important;
            --glide-header-border-bottom: 1px solid ${base01.normal} !important;
            --glide-of-fg: ${base05.normal} !important;
            --glide-of-bg: ${base02.normal} !important;
            --glide-url-fg: ${base0b.normal} !important;
            --glide-url-bg: ${base00.normal} !important;
            --glide-vs-bg: ${base00.normal} !important;
            --glide-vs-fg: ${base05.normal} !important;
            --glide-hintspan-fg: ${base00.normal} !important;
            --glide-hintspan-bg: ${base0a.normal} !important;
            --glide-hintspan-border-color: ${base02.normal} !important;
            --glide-hintspan-border-width: 0px !important;
            --glide-hint-active-fg: ${base00.normal} !important;
            --glide-hint-active-bg: ${base0b.normal} !important;
            --glide-hint-active-outline: 1px solid ${base0e.normal} !important;
            --glide-hint-bg: color-mix(in srgb, ${base0a.normal} 25%, transparent) !important;
            --glide-hint-outline: 1px solid ${base09.normal} !important;

            /* Keep the vertical-tabs sidebar at 15vw even after a manual resize. */
            --sidebar-expanded-launcher-width: 15vw !important;
          }

          *,
          *::before,
          *::after {
            border-radius: 0 !important;
          }

          #navigator-toolbox,
          #nav-bar,
          #TabsToolbar,
          #PersonalToolbar,
          #sidebar-box,
          #sidebar-container,
          #sidebar-main,
          panel,
          menupopup,
          #urlbar-background,
          .tabbrowser-tab .tab-background {
            box-shadow: none !important;
          }

          /* Transparent window: the desktop shows through the tinted chrome. */
          :root,
          body {
            background-color: transparent !important;
            background-image: none !important;
          }

          #navigator-toolbox {
            background-color: ${base00.withOpacity} !important;
            color: ${base05.normal} !important;
            border-color: ${base01.normal} !important;
          }

          #titlebar,
          #toolbar-menubar,
          #TabsToolbar,
          #tabbrowser-tabs,
          #nav-bar,
          #PersonalToolbar {
            appearance: none !important;
            background-color: transparent !important;
            background-image: none !important;
            color: ${base05.normal} !important;
          }

          #sidebar-box,
          #sidebar-container {
            background-color: ${base00.withOpacity} !important;
            background-image: none !important;
            color: ${base05.normal} !important;
            border-color: ${base01.normal} !important;
          }

          #sidebar-main {
            background-color: transparent !important;
            background-image: none !important;
          }

          /* Single tint layer behind the webview. Everything between the
             window and .browserContainer stays transparent so the alpha is
             not stacked into opacity. */
          .browserContainer {
            background-color: ${base00.withOpacity} !important;
          }

          #browser,
          #appcontent,
          #tabbrowser-tabbox,
          #tabbrowser-tabpanels,
          .browserSidebarContainer,
          .browserStack,
          .browserStack > browser,
          browser[type="content"],
          #webextpanels,
          #webextpanels > browser {
            background-color: transparent !important;
            background-image: none !important;
          }

          #nav-bar {
            border-top: 1px solid ${base01.normal} !important;
            border-bottom: 1px solid ${base01.normal} !important;
          }

          #sidebar-box,
          #sidebar-container {
            border-inline-end: 1px solid ${base01.normal} !important;
          }

          #sidebar-container[sidebar-launcher-expanded],
          #sidebar-container:has(> sidebar-main[expanded]) {
            width: 15vw !important;
            min-width: 15vw !important;
            max-width: 15vw !important;
          }

          #urlbar-background {
            border: 1px solid ${base01.normal} !important;
          }

          #urlbar[focused] #urlbar-background,
          #urlbar:focus-within #urlbar-background {
            border-color: ${base0d.normal} !important;
          }

          .tabbrowser-tab[selected] .tab-background {
            border-inline-start: 2px solid ${base0d.normal} !important;
          }

          /* Monospace chrome, like Neovim. */
          #navigator-toolbox,
          #TabsToolbar,
          #tabbrowser-tabs,
          #sidebar-box,
          #sidebar-container,
          #urlbar,
          .urlbarView,
          menupopup,
          panel,
          #statuspanel {
            font-family: "${fontFamily}", monospace !important;
          }
        '';

      userContentCss =
        with palette;
        # css
        ''

          /* Square elements in web pages */
          *:not(svg):not(path):not(circle):not(#movie_player):not(#movie_player *):not(ytd-player):not(ytd-player *),
          *:not(svg):not(path):not(circle):not(#movie_player):not(#movie_player *):not(ytd-player):not(ytd-player *)::before,
          *:not(svg):not(path):not(circle):not(#movie_player):not(#movie_player *):not(ytd-player):not(ytd-player *)::after {
              border-radius: 0 !important;
              border-top-left-radius: 0 !important;
              border-top-right-radius: 0 !important;
              border-bottom-left-radius: 0 !important;
              border-bottom-right-radius: 0 !important;
              border-start-start-radius: 0 !important;
              border-start-end-radius: 0 !important;
              border-end-start-radius: 0 !important;
              border-end-end-radius: 0 !important;
          }

          :root {
              --borderRadius-small: 0px !important;
              --borderRadius-medium: 0px !important;
              --borderRadius-large: 0px !important;
              --borderRadius-full: 0px !important;
          }


          /* Internal pages (new tab, settings, addons) in the same Gruvbox. */
          @-moz-document url-prefix("about:"), url-prefix("chrome://"), url-prefix("resource://") {
            :root {
              --background-color-canvas: transparent !important;
              --background-color-box: ${base10.normal} !important;
              --text-color: ${base05.normal} !important;
              --border-color: ${base01.normal} !important;
              --link-color: ${base0d.normal} !important;
              --link-color-hover: ${base0c.normal} !important;
              --link-color-active: ${base0e.normal} !important;
              --color-accent-primary: ${base0d.normal} !important;
              --button-background-color: ${base01.normal} !important;
              --button-background-color-hover: ${base02.normal} !important;
              --button-background-color-active: ${base00.normal} !important;
              --button-text-color: ${base05.normal} !important;
              --focus-outline-color: ${base0d.normal} !important;
              color-scheme: dark !important;
              --input-background-color: ${base01.normal} !important;
              --input-background-color-disabled: ${base00.normal} !important;
              --input-border-color: ${base01.normal} !important;
              --input-border-color-disabled: ${base01.normal} !important;
              --input-text-color-disabled: ${base03.normal} !important;
              --input-search-border-radius: 0 !important;
              --border-radius-circle: 0 !important;
              --border-radius-xsmall: 0 !important;
              --border-radius-small: 0 !important;
              --border-radius-medium: 0 !important;
              --border-radius-large: 0 !important;
              --border-radius-xlarge: 0 !important;
              --button-border-radius: 0 !important;
              --input-border-radius: 0 !important;
              --card-border-radius: 0 !important;

              /* Legacy in-content names. */
              --in-content-page-background: transparent !important;
              --in-content-page-color: ${base05.normal} !important;
              --in-content-box-background: ${base10.normal} !important;
              --in-content-box-border-color: ${base01.normal} !important;
              --in-content-deemphasized-text: ${base03.normal} !important;
              --in-content-link-color: ${base0d.normal} !important;
              --in-content-item-hover: ${base02.normal} !important;
              --in-content-item-selected: ${base02.normal} !important;
              --in-content-button-background: ${base01.normal} !important;
              --in-content-button-background-hover: ${base02.normal} !important;

              /* New tab. */
              --newtab-background-color: transparent !important;
              --newtab-background-color-secondary: ${base10.normal} !important;
              --newtab-background-card: ${base10.normal} !important;
              --newtab-text-primary-color: ${base05.normal} !important;
              --newtab-text-secondary-color: ${base03.normal} !important;
              --newtab-contextual-text-primary-color: ${base05.normal} !important;
              --newtab-contextual-text-secondary-color: ${base03.normal} !important;
              --newtab-primary-action-background: ${base0d.normal} !important;
              --newtab-primary-action-background-dimmed: ${base01.normal} !important;
              --newtab-primary-element-text-color: ${base00.normal} !important;
              --newtab-element-hover-color: ${base02.normal} !important;
              --newtab-element-active-color: ${base01.normal} !important;
              --newtab-element-secondary-color: ${base01.normal} !important;
              --newtab-element-secondary-hover-color: ${base02.normal} !important;
              --newtab-element-secondary-active-color: ${base02.normal} !important;
              --newtab-button-background: ${base01.normal} !important;
              --newtab-button-background-hover: ${base02.normal} !important;
              --newtab-button-background-active: ${base02.normal} !important;
              --newtab-button-text: ${base05.normal} !important;
              --newtab-button-secondary-color: ${base05.normal} !important;
              --newtab-button-focus-border: ${base0d.normal} !important;
              --newtab-card-placeholder-background-color: ${base01.normal} !important;
              --newtab-wordmark-color: ${base05.normal} !important;
              --newtab-section-card-box-shadow-color: ${base01.normal} !important;
              --newtab-inner-box-shadow-color: ${base01.normal} !important;
            }

            *,
            *::before,
            *::after {
              border-radius: 0 !important;
            }

            :root,
            body {
              background-color: transparent !important;
              background-image: none !important;
              color: ${base05.normal} !important;
              font-family: "${fontFamily}", monospace !important;
              accent-color: ${base0d.normal} !important;
            }

            /* New tab: clear the wallpaper/gradient it paints on body/#root. */
            #root,
            .outer-wrapper,
            main.newtab-main,
            .body-wrapper {
              background-color: transparent !important;
              background-image: none !important;
            }

            ::selection {
              background-color: ${base02.normal} !important;
              color: ${base05.normal} !important;
            }
          }
        '';
    in
    {
      options.conf.programs.glide.enable = lib.mkEnableOption {
        description = "Enable glide browser";
      };

      config = lib.mkIf cfg.enable {
        hj.programs.glide = {
          enable = true;
          nativeMessagingHosts = [ pkgs.keepassxc ];

          policies.ExtensionSettings = {
            "uBlock0@raymondhill.net" = {
              install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
              installation_mode = "force_installed";
            };

            "sponsorblock@ajay.app" = {
              install_url = "https://addons.mozilla.org/firefox/downloads/latest/sponsorblock/latest.xpi";
              installation_mode = "force_installed";
            };

            "keepassxc-browser@keepassxc.org" = {
              install_url = "https://addons.mozilla.org/firefox/downloads/latest/keepassxc-browser/latest.xpi";
              installation_mode = "force_installed";
            };
          };

          profiles =
            let
              defaults = {
                settings = {
                  # Features
                  "image.jxl.enabled" = true;

                  # Themeing
                  "toolkit.legacyUserProfileCustomizations.stylesheets" = true; # Enable userChrome.
                  "browser.aboutConfig.showWarning" = true;
                  "browser.startup.page" = 3; # restore session on startup
                  "layout.css.heading-selector.enabled" = true;
                  "layout.css.has-selector.enabled" = true;
                  "browser.tabs.allow_transparent_browser" = true; # Enable transparency in the browser window.
                  "browser.display.background_color" = "#00000000"; # Transparent empty pages.
                  "browser.display.background_color.dark" = "#00000000";
                  "browser.display.use_system_colors" = false;
                  "widget.transparent-windows" = true;

                  # Sidebar
                  "sidebar.verticalTabs" = true; # Vertical tabs.
                  "sidebar.expandOnHover" = true; # Expand on hover.
                  "sidebar.animation.enabled" = false; # Make everything instant.
                  "sidebar.main.tools" = "aichat,syncedtabs,history,bookmarks"; # Sidebar utilities at the bottom.
                  "browser.fullscreen.autohide" = false; # Keep sidebar visible in fullscreen mode.
                };

                userChrome = userChromeCss;
                userContent = userContentCss;

                extensions = {
                  force = true;

                  settings = {
                    "FirefoxColor@mozilla.com".settings = {
                      firstRunDone = true;
                    };
                  };
                };

                search.force = true;
                search.engines = {
                  # Nix packages
                  nix-packages = {
                    name = "Nix Packages";
                    urls = [
                      {
                        template = "https://search.nixos.org/packages";
                        params = [
                          {
                            name = "channel";
                            value = "unstable";
                          }
                          {
                            name = "query";
                            value = "{searchTerms}";
                          }
                        ];
                      }
                    ];
                    icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
                    definedAliases = [ "nixp" ];
                  };

                  # Nix options
                  nix-options = {
                    name = "Nix Options";
                    urls = [
                      {
                        template = "https://search.nixos.org/options";
                        params = [
                          {
                            name = "channel";
                            value = "unstable";
                          }
                          {
                            name = "query";
                            value = "{searchTerms}";
                          }
                        ];
                      }
                    ];
                    icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
                    definedAliases = [ "nixo" ];
                  };

                  # Home manager options
                  home-options = {
                    name = "Nix Home Manager";
                    urls = [
                      {
                        template = "https://home-manager-options.extranix.com";
                        params = [
                          {
                            name = "release";
                            value = "master";
                          }
                          {
                            name = "query";
                            value = "{searchTerms}";
                          }
                        ];
                      }
                    ];
                    icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
                    definedAliases = [ "hm" ];
                  };
                };
              };

            in
            {
              default = defaults // {
                name = "default";
                isDefault = true;
                id = 0;
              };
              streaming = defaults // {
                name = "streaming";
                isDefault = false;
                id = 1;
              };
            };
        };

        hj.xdg.mime-apps =
          let
            browser = [ "glide-browser.desktop" ];
          in
          {
            default-applications = {
              "x-scheme-handler/http" = browser;
              "x-scheme-handler/https" = browser;
              "x-scheme-handler/chrome" = browser;
              "text/html" = browser;
              "application/x-extension-htm" = browser;
              "application/x-extension-html" = browser;
              "application/x-extension-shtml" = browser;
              "application/xhtml+xml" = browser;
              "application/x-extension-xhtml" = browser;
              "application/x-extension-xht" = browser;
            };

            added-associations = {
              "x-scheme-handler/http" = browser;
              "x-scheme-handler/https" = browser;
              "x-scheme-handler/chrome" = browser;
              "text/html" = browser;
              "application/x-extension-htm" = browser;
              "application/x-extension-html" = browser;
              "application/x-extension-shtml" = browser;
              "application/xhtml+xml" = browser;
              "application/x-extension-xhtml" = browser;
              "application/x-extension-xht" = browser;
            };
          };

        hj.files.".local/share/applications/glide-incognito.desktop".text = ''
          [Desktop Entry]
          Name=Glide Incognito
          GenericName=Web Browser
          Exec=glide --private-window
          Icon=glide
          Type=Application
          Categories=Network;WebBrowser;
        '';
      };
    };
}
