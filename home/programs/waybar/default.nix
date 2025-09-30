# Waybar configuration
{
  config,
  lib,
  pkgs,
  ...
}: let
  # Scripts
  praytimeScript = pkgs.writeShellScriptBin "praytime.sh" ''
    #!/bin/bash

    # Waybar script for prayer times
    # Usage: ./praytime.sh [city]

    CITY=''${1:-"Muscat"}
    SCRIPT_PATH="$HOME/.config/Scripts/praytime.py"

    # Execute the Python script with waybar flag
    python3 "$SCRIPT_PATH" --waybar "$CITY"
  '';

  weatherScript = pkgs.writeScriptBin "weather_fetch_om.py" ''
    #!/usr/bin/env python3

    import requests
    import json
    import sys

    def get_weather():
        try:
            # Oman weather API or similar
            response = requests.get("https://api.weatherapi.com/v1/current.json?key=YOUR_API_KEY&q=Muscat")
            data = response.json()
            temp = data['current']['temp_c']
            condition = data['current']['condition']['text']
            return f"🌤️ {temp}°C {condition}"
        except:
            return "Weather unavailable"

    if __name__ == "__main__":
        weather = get_weather()
        print(json.dumps({"text": weather}))
  '';

  pomodoroScript = pkgs.writeScriptBin "pomodoro.sh" ''
    #!/bin/bash

    # Simple pomodoro timer for waybar
    STATE_FILE="/tmp/pomodoro_state"
    TIMER_FILE="/tmp/pomodoro_timer"

    case "$1" in
        "toggle")
            if [ -f "$STATE_FILE" ]; then
                rm "$STATE_FILE"
                pkill -f "pomodoro.sh run"
                echo '{"text": "⏸️ Paused", "class": "paused"}'
            else
                touch "$STATE_FILE"
                nohup "$0" run >/dev/null 2>&1 &
                echo '{"text": "▶️ 25:00", "class": "work"}'
            fi
            ;;
        "run")
            while [ -f "$STATE_FILE" ]; do
                # Simple countdown logic here
                echo '{"text": "▶️ Running", "class": "work"}'
                sleep 60
            done
            ;;
        *)
            if [ -f "$STATE_FILE" ]; then
                echo '{"text": "▶️ Active", "class": "work"}'
            else
                echo '{"text": "⏸️ Paused", "class": "paused"}'
            fi
            ;;
    esac
  '';
in {
  programs.waybar = {
    enable = true;
    package = pkgs.waybar;
    systemd.enable = true;

    settings = {
      mainBar = {
        layer = "top";
        position = "top";
        mode = "dock";
        exclusive = true;
        passthrough = false;
        gtk-layer-shell = true;
        height = 0;
        modules-left = [
          "custom/weather"
          "clock"
          "hyprland/workspaces"
        ];
        modules-center = ["custom/praytime"];
        modules-right = [
          "tray"
          "network"
          "battery"
          "backlight"
          "pulseaudio"
          "pulseaudio#microphone"
          "custom/pomodoro"
        ];

        "custom/weather" = {
          format = "{text}";
          interval = 60;
          exec = "${weatherScript}/bin/weather_fetch_om.py";
          return-type = "json";
          tooltip = true;
        };

        "custom/praytime" = {
          format = "{}";
          return-type = "json";
          interval = 60;
          exec = "${praytimeScript}/bin/praytime.sh Muscat";
          on-click = "${praytimeScript}/bin/praytime.sh Muscat";
          tooltip = true;
        };

        "custom/pomodoro" = {
          format = "{}";
          return-type = "json";
          interval = 1;
          exec = "${pomodoroScript}/bin/pomodoro.sh";
          on-click = "${pomodoroScript}/bin/pomodoro.sh toggle";
          tooltip = true;
        };

        "hyprland/workspaces" = {
          disable-scroll = true;
          all-outputs = false;
          on-click = "activate";
          format = "{name}";
          persistent-workspaces = {
            "*" = 10;
          };
        };

        tray = {
          icon-size = 13;
          spacing = 10;
        };

        clock = {
          format = "{:%A     %d-%B-%Y    󰥔 %I:%M %p}";
          interval = 1;
          rotate = 0;
          tooltip-format = "<tt>{calendar}</tt>";
          calendar = {
            mode = "month";
            mode-mon-col = 3;
            "on-scroll" = 1;
            "on-click-right" = "mode";
            format = {
              months = "<span color='#a6adc8'><b>{}</b></span>";
              weekdays = "<span color='#a6adc8'><b>{}</b></span>";
              today = "<span color='#a6adc8'><b>{}</b></span>";
              days = "<span color='#555869'><b>{}</b></span>";
            };
          };
        };

        backlight = {
          device = "intel_backlight";
          format = "{icon} {percent}%";
          "format-icons" = ["󰃞" "󰃟" "󰃠"];
          "on-scroll-up" = "brightnessctl set 1%+";
          "on-scroll-down" = "brightnessctl set 1%-";
          "min-length" = 6;
        };

        battery = {
          states = {
            good = 95;
            warning = 30;
            critical = 20;
          };
          format = "{icon} {capacity}%";
          "format-charging" = " {capacity}%";
          "format-plugged" = " {capacity}%";
          "format-alt" = "{time} {icon}";
          "format-icons" = ["󰂃" "󰁺" "󰁻" "󰁼" "󰁽" "󰁾" "󰁿" "󰂀" "󰂁" "󰂂" "󰁹"];
        };

        pulseaudio = {
          format = "{icon}  {volume}%";
          tooltip = false;
          "format-muted" = "  Muted";
          "on-click" = "pamixer -t";
          "on-scroll-up" = "pamixer -i 1";
          "on-scroll-down" = "pamixer -d 1";
          "scroll-step" = 5;
          "format-icons" = {
            headphone = "";
            "hands-free" = "";
            headset = "";
            phone = "";
            portable = "";
            car = "";
            default = ["" "" "" ""];
          };
        };

        "pulseaudio#microphone" = {
          format = "{format_source}";
          "format-source" = " {volume}%";
          "format-source-muted" = "  Muted";
          "on-click" = "pamixer --default-source -t";
          "on-scroll-up" = "pamixer --default-source -i 5";
          "on-scroll-down" = "pamixer --default-source -d 5";
          "scroll-step" = 5;
        };

        network = {
          tooltip = true;
          "format-wifi" = "  {essid}";
          "format-ethernet" = "󰈀 ";
          "tooltip-format" = "Network: <big><b>{essid}</b></big>\nSignal strength: <b>{signaldBm}dBm ({signalStrength}%)</b>\nFrequency: <b>{frequency}MHz</b>\nInterface: <b>{ifname}</b>\nIP: <b>{ipaddr}/{cidr}</b>\nGateway: <b>{gwaddr}</b>\nNetmask: <b>{netmask}</b>";
          "format-linked" = "󰈀 {ifname} (No IP)";
          "format-disconnected" = "󰖪 ";
          "tooltip-format-disconnected" = "Disconnected";
          "format-alt" = "<span foreground='#99ffdd'> {bandwidthDownBytes}</span> <span foreground='#ffcc66'> {bandwidthUpBytes}</span>";
          interval = 2;
        };
      };
    };

    style = ''
      * {
        font-family: "JetBrains Mono", monospace;
        font-size: 13px;
      }

      window#waybar {
        background-color: rgba(40, 40, 40, 0.95);
        border-bottom: 3px solid #83a598;
        color: #d5c4a1;
        transition-property: background-color;
        transition-duration: .5s;
      }

      #workspaces button {
        padding: 0 5px;
        background-color: transparent;
        color: #d5c4a1;
        border-radius: 0;
      }

      #workspaces button.active {
        background-color: #83a598;
        color: #282828;
      }

      #clock, #battery, #backlight, #network, #pulseaudio, #tray, #custom-weather, #custom-praytime, #custom-pomodoro {
        padding: 0 10px;
        color: #d5c4a1;
      }

      #custom-praytime {
        color: #fabd2f;
      }

      #custom-pomodoro {
        color: #b8bb26;
      }
    '';
  };

  # Copy the praytime Python script
  home.file.".config/Scripts/praytime.py".source = ./praytime.py;

  # Ensure scripts are executable
  home.file.".config/waybar/scripts/praytime.sh".source = "${praytimeScript}/bin/praytime.sh";
  home.file.".config/waybar/scripts/pomodoro.sh".source = "${pomodoroScript}/bin/pomodoro.sh";
}