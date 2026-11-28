{den, ...}: let
  username = "dj_laser";
  homeDirectory = "/home/${username}";
in {
  den.homes.x86_64-linux.dj_laser = {};

  den.aspects.dj_laser = {
    includes = with den.aspects; [
      (den.batteries.unfree ["slack" "aseprite" "lastpass-password-manager"])
      (den.batteries.user-shell "bash")
      den.batteries.primary-user

      scrolling-wm
      vscode
      homeslashmusic
      zoxide
      syncthing
      usb-automount
      direnv
      tui-file-manager.as_system_file_manager
      btop
      picard
      podman
    ];

    user = {
      name = username;
      description = "Devin Myers";
      home = homeDirectory;

      isNormalUser = true;
      group = "users";
      extraGroups = ["networkmanager" "wheel" "dialout"];
    };

    homeManager = {pkgs, ...}: {
      home.username = username;
      home.homeDirectory = homeDirectory;

      programs.git-credential-oauth.enable = true;
      programs.git = {
        enable = true;
        settings.user = {
          name = "DJ_Laser";
          email = "90146620+DJ-Laser@users.noreply.github.com";
        };
      };

      programs.firefox = {
        enable = true;
        profiles.default = {
          id = 0;
          isDefault = true;

          extensions.force = true;
          extensions.packages = with pkgs.nur.repos.rycee.firefox-addons; [
            ublock-origin
            lastpass-password-manager
            indie-wiki-buddy
            violentmonkey
            youtube-shorts-block
            youtube-suite-search-fixer
          ];
        };
      };
      stylix.targets.firefox = {
        profileNames = ["default"];
        colorTheme.enable = true;
      };

      programs.kitty = {
        enable = true;

        settings = {
          window_padding_width = 0;
          hide_window_decorations = "yes";
          confirm_os_window_close = 0;
          remember_window_size = "no";

          scrollback_lines = 10000;
          repaint_delay = 10;
          input_delay = 2;

          enable_audio_bell = "no";
          visual_bell_duration = "0.0";
          window_alert_on_bell = "yes";

          placement_strategy = "top-left";
          text_composition_strategy = "legacy";
          box_drawing_scale = "0.001, 0.5, 1, 1.5";

          # Disable Tabs
          tab_bar_style = "hidden";
          "map kitty_mod+t" = "no_op";
          "map kitty_mod+q" = "no_op";
          "map kitty_mod+right" = "no_op";
          "map kitty_mod+left" = "no_op";
          "map kitty_mod+." = "no_op";
          "map kitty_mod+," = "no_op";
          "map kitty_mod+alt+t" = "no_op";
        };
      };

      xdg.configFile."xdg-terminals.list".text = ''
        kitty.desktop
      '';

      programs.ripgrep.enable = true;
      programs.fd.enable = true;

      home.shell.enableBashIntegration = true;

      services.mpris-proxy.enable = true;
      services.playerctld.enable = true;

      home.packages = with pkgs; [
        aseprite
        brightnessctl
        playerctl
        vesktop
        slack
        sl
        prismlauncher
        yazi
        wl-clipboard-rs
      ];

      xdg.enable = true;
    };
  };
}
