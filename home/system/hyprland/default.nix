# Hyprland is a dynamic tiling Wayland compositor that is highly customizable and performant.
{
  pkgs,
  config,
  lib,
  inputs,
  ...
}: let
  border_size = config.theme.border_size;
  gaps_in = config.theme.gaps_in;
  gaps_out = config.theme.gaps_out;
  active_opacity = config.theme.active_opacity;
  inactive_opacity = config.theme.inactive_opacity;
  rounding = config.theme.rounding;
  blur = config.theme.blur;
  keyboardLayout = config.var.keyboardLayout;
  background = config.theme.colors.hexToRgbFormat config.theme.colors.semantic.background;
in {
  imports = [
    ./animations.nix
    ./bindings.nix
    ./polkitagent.nix
    ./keyboard-backlight.nix # CHANGEME: This is for omen laptop only
  ];

  home.packages = with pkgs; [
    qt5.qtwayland
    qt6.qtwayland
    libsForQt5.qt5ct
    qt6ct
    hyprshot
    hyprpicker
    swappy
    imv
    wf-recorder
    wlr-randr
    wl-clipboard
    brightnessctl
    gnome-themes-extra
    libva
    dconf
    wayland-utils
    wayland-protocols
    glib
    direnv
    meson
  ];

  wayland.windowManager.hyprland = {
    enable = true;
    xwayland.enable = true;

    plugins = [
      inputs.split-monitor-workspaces.packages.${pkgs.stdenv.hostPlatform.system}.split-monitor-workspaces
    ];
    systemd = {
      enable = false;
      variables = [
        "--all"
      ]; # https://wiki.hyprland.org/Nix/Hyprland-on-Home-Manager/#programs-dont-work-in-systemd-services-but-do-on-the-terminal
    };
    
    settings = {
      source = [ "~/.config/hypr/monitors.conf" ];

      "$mod" = "SUPER";
      "$shiftMod" = "SUPER_SHIFT";
      "$terminal" = "kitty";
      "$fileManager" = "nautilus";
      "$menu" = "fuzzel";
      "$browser" = "brave";
      "$notes" = "md.obsidian.Obsidian";
      "$editor" = "vi";
      "$editor-alt" = "code";
      "$colorPicker" = "hyprpicker";

      exec-once = [
        "/usr/lib/polkit-kde-authentication-agent-1"
        "dunst"
        "waybar"
        "wl-paste --type text --watch cliphist store"
        "wl-paste --type image --watch cliphist store"
        "hypridle"
        "hyprpm reload -n"
        "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP"
        "dbus-update-activation-environment --systemd --all &"
        "systemctl --user enable --now hyprpaper.service &"
        "systemctl --user enable --now nextcloud-client.service  &"
      ];

      env = [
        "XCURSOR_SIZE,24"
        "HYPRCURSOR_SIZE,24"
        "XDG_CURRENT_DESKTOP,Hyprland"
        "XDG_SESSION_TYPE,wayland"
        "XDG_SESSION_DESKTOP,Hyprland"
        "LIBVA_DRIVER_NAME,nvidia"
        "GBM_BACKEND,nvidia-drm"
        "__GLX_VENDOR_LIBRARY_NAME,nvidia"
        "NVD_BACKEND,direct"
        "ELECTRON_OZONE_PLATFORM_HINT,auto"
        "QT_QPA_PLATFORM,xcb"
        "QT_QPA_PLATFORMTHEME,qt5ct"
        "QT_WAYLAND_DISABLE_WINDOWDECORATION,1"
        "QT_AUTO_SCREEN_SCALE_FACTOR,1"
        "QT_STYLE_OVERRIDE,kvantum"
        "SDL_VIDEODRIVER,wayland"
        "CLUTTER_BACKEND,wayland"
        "MOZ_ENABLE_WAYLAND,1"
        "ANKI_WAYLAND,1"
        "DISABLE_QT5_COMPAT,0"
        "NIXOS_OZONE_WL,1"
        "__GL_GSYNC_ALLOWED,0"
        "__GL_VRR_ALLOWED,0"
        "DIRENV_LOG_FORMAT,"
        "WLR_DRM_NO_ATOMIC,1"
        "WLR_BACKEND,vulkan"
        "WLR_RENDERER,vulkan"
        "WLR_NO_HARDWARE_CURSORS,1"
        "AQ_DRM_DEVICES,/dev/dri/card2:/dev/dri/card1"
      ];

      cursor = {
        no_hardware_cursors = false;
        enable_hyprcursor = true;
        hide_on_key_press = true;
        hide_on_touch = false;
      };

      general = {
        gaps_in = gaps_in;
        gaps_out = gaps_out;
        border_size = border_size;
        "col.active_border" = lib.mkForce "${config.theme.colors.hexToRgbFormat config.theme.colors.semantic.active_border} ${config.theme.colors.hexToRgbFormat config.theme.colors.semantic.background} ${config.theme.colors.hexToRgbFormat config.theme.colors.semantic.background} ${config.theme.colors.hexToRgbFormat config.theme.colors.semantic.active_border} 45deg";
        "col.inactive_border" = lib.mkForce "${config.theme.colors.hexToRgbFormat config.theme.colors.semantic.inactive_border} ${config.theme.colors.hexToRgbFormat config.theme.colors.semantic.inactive_border} ${config.theme.colors.hexToRgbFormat config.theme.colors.semantic.inactive_border} ${config.theme.colors.hexToRgbFormat config.theme.colors.semantic.inactive_border} 45deg";
        resize_on_border = true;
        allow_tearing = false;
        layout = "dwindle";
      };

      decoration = {
        rounding = rounding;
        active_opacity = active_opacity;
        inactive_opacity = inactive_opacity;
        blur = {
          enabled = blur;
          size = 3;
          passes = 3;
          new_optimizations = true;
          vibrancy = 0.1696;
          ignore_opacity = true;
        };
        shadow = {
          enabled = true;
          range = 20;
          render_power = 3;
        };
      };

      dwindle = {
        pseudotile = true;
        preserve_split = true;
      };

      master = {
        new_status = true;
        allow_small_split = true;
        mfact = 0.5;
      };

      device = {
        name = "epic-mouse-v1";
        sensitivity = -0.5;
      };

      misc = {
        vfr = true;
        disable_hyprland_logo = true;
        disable_splash_rendering = true;
        disable_autoreload = true;
        focus_on_activate = true;
        new_window_takes_over_fullscreen = 2;
      };

      layerrule = [
        "ignorezero,vicina"
        "ignorezero, dunst"
        "blur,dunst"
      ];

      plugin = {
        "split-monitor-workspaces" = {
          count = 10;
          keep_focused = 0;
          enable_notifications = 0;
          enable_persistent_workspaces = 1;
          enable_wrapping = 1;
        };
      };

      input = {
        kb_layout = "us,ara";
        kb_variant = "";
        kb_model = "";
        kb_options = "grp:alt_shift_toggle";
        kb_rules = "";
        follow_mouse = 1;
        sensitivity = 0;
        repeat_delay = 300;
        repeat_rate = 50;
        numlock_by_default = true;

        touchpad = {
          natural_scroll = true;
          disable_while_typing = true;
          clickfinger_behavior = true;
          middle_button_emulation = false;
          tap-to-click = true;
          tap-and-drag = true;
          drag_lock = false;
          scroll_factor = 0.5;
        };
      };
    };
  };
}
