{pkgs, ...}: {
  wayland.windowManager.hyprland.settings = {
    bind =
      [
        "$mod,RETURN, exec, $terminal"
        "$mod,B, exec, $browser"
        "$mod,O, exec, $notes"
        "$mod,C, exec, $editor"
        "$mod,S, exec, $editor-alt"
        "$mod,Q, killactive,"
        "$mod,M, exit,"
        "$mod,F, exec, $fileManager"
        "$mod,W, togglefloating,"
        "$mod,A, exec, $menu"
        "$mod,J, togglesplit,"
        "$mod,F11, fullscreen,"
        "SUPER, E, exec, jome -d | wl-copy"
        "$mod,right, movefocus, r"
        "$mod,up, movefocus, u"
        "$mod,down, movefocus, d"
        "$mod,1, split-workspace, 1"
        "$mod,2, split-workspace, 2"
        "$mod,3, split-workspace, 3"
        "$mod,4, split-workspace, 4"
        "$mod,5, split-workspace, 5"
        "$mod,6, split-workspace, 6"
        "$mod,7, split-workspace, 7"
        "$mod,8, split-workspace, 8"
        "$mod,9, split-workspace, 9"
        "$mod,0, split-workspace, 10"
        "$mod SHIFT,1, split-movetoworkspacesilent, 1"
        "$mod SHIFT,2, split-movetoworkspacesilent, 2"
        "$mod SHIFT,3, split-movetoworkspacesilent, 3"
        "$mod SHIFT,4, split-movetoworkspacesilent, 4"
        "$mod SHIFT,5, split-movetoworkspacesilent, 5"
        "$mod SHIFT,6, split-movetoworkspacesilent, 6"
        "$mod SHIFT,7, split-movetoworkspacesilent, 7"
        "$mod SHIFT,8, split-movetoworkspacesilent, 8"
        "$mod SHIFT,9, split-movetoworkspacesilent, 9"
        "$mod SHIFT,0, split-movetoworkspacesilent, 10"
        "Ctrl ALT, Left, split-cycleworkspaces, prev"
        "Ctrl ALT, Right, split-cycleworkspaces, next"
        "$mod SHIFT,S, movetoworkspace, special:magic"
        "$mod, mouse_down, split-cycleworkspaces, next"
        "$mod, mouse_up, split-cycleworkspaces, prev"
        "$mod,Z, movewindow"
        "$mod+ALT, Right, resizeactive, 30 0"
        "$mod+ALT, Left, resizeactive, -30 0"
        "$mod+ALT, Up, resizeactive, 0 -30"
        "$mod+ALT, Down, resizeactive, 0 30"
        "$mod+SHIFT, Right, movewindow, r"
        "$mod+SHIFT, Left, movewindow, l"
        "$mod+SHIFT, Up, movewindow, u"
        "$mod+SHIFT, Down, movewindow, d"
        "$mod,P, exec, $colorPicker | wl-copy"
        "SUPER, L, exec, hyprlock"
        "SUPER, ESCAPE, exec, wlogout"
        "Ctrl, Escape, exec, killall waybar || waybar"
        ", Print, exec, grimblast --notify copysave screen"
        "SUPER, Print, exec, grimblast --notify copysave active"
        "SUPER ALT, Print, exec, grimblast --notify copysave area"
        "$mod,E, exec,  uwsm app -- ${pkgs.xfce.thunar}/bin/thunar" # Thunar
        "$mod,X, exec, powermenu" # Powermenu
        "$mod,SPACE, exec, wofi --show drun" # Launcher
        "$shiftMod,SPACE, exec, hyprfocus-toggle" # Toggle HyprFocus

        "$mod,Q, killactive," # Close window
        "$mod,T, togglefloating," # Toggle Floating
        "$mod,F, fullscreen" # Toggle Fullscreen
        "$mod,left, movefocus, l" # Move focus left
        "$shiftMod,up, focusmonitor, -1" # Focus previous monitor
        "$shiftMod,down, focusmonitor, 1" # Focus next monitor
        # "$shiftMod,left, layoutmsg, addmaster" # Add to master
        # "$shiftMod,right, layoutmsg, removemaster" # Remove from master

        "$mod,PRINT, exec, screenshot region" # Screenshot region
        ",PRINT, exec, screenshot monitor" # Screenshot monitor
        "$shiftMod,PRINT, exec, screenshot window" # Screenshot window
        "ALT,PRINT, exec, screenshot region swappy" # Screenshot region then edit

        "$shiftMod,F2, exec, night-shift" # Toggle night shift
        "$shiftMod,F3, exec, night-shift" # Toggle night shift
      ]
      ++ (builtins.concatLists (builtins.genList (i: let
          ws = i + 1;
        in [
          "$mod,code:1${toString i}, workspace, ${toString ws}"
          "$mod SHIFT,code:1${toString i}, movetoworkspace, ${toString ws}"
        ])
        9));

    bindm = [
      "$mod, mouse:272, movewindow"
      "$mod, mouse:273, resizewindow"
      "$mod,Z, movewindow"
      "$mod,X, resizewindow"
    ];

    bindl = [
      ",XF86AudioMute, exec, pamixer -t"
      ",XF86AudioPlay, exec, ${pkgs.playerctl}/bin/playerctl play-pause"
      ",XF86AudioNext, exec, ${pkgs.playerctl}/bin/playerctl next"
      ",XF86AudioPrev, exec, ${pkgs.playerctl}/bin/playerctl previous"
      ",switch:Lid Switch, exec, ${pkgs.hyprlock}/bin/hyprlock"
    ];

    bindle = [
      ",XF86AudioRaiseVolume, exec, pamixer -i 5"
      ",XF86AudioLowerVolume, exec, pamixer -d 5"
      ",XF86MonBrightnessUp, exec, brightnessctl s +5%"
      ",XF86MonBrightnessDown, exec, brightnessctl s 5%-"
    ];
  };
}
