{ config, pkgs, lib, inputs, ... }:

{
  # Hyprland — withUWSM macht's selbst (legt hyprland-uwsm.desktop in wayland-sessions an)
  programs.hyprland = {
    enable = true;
    package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
    portalPackage = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
    xwayland.enable = true;
    withUWSM = true;
  };

  programs.uwsm.enable = true;

  # Login-Manager: tuigreet (TUI, schlank). UWSM startet Hyprland-Session → keine Warnung.
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        # Hyprland 0.55+ warnt wenn nicht über `start-hyprland`-Wrapper gestartet
        # ("Hyprland is being launched without start-hyprland. This is highly advised against.")
        # NixOS' hyprland-uwsm.desktop ruft aber das Hyprland-Binary direkt auf.
        # Lösung: uwsm direkt auf start-hyprland zeigen (path-Form → hardcode-Mode).
        # -D Hyprland setzt XDG_CURRENT_DESKTOP. Refs: hyprwm/Hyprland#12661.
        command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --asterisks --cmd 'uwsm start -e -D Hyprland /run/current-system/sw/bin/start-hyprland'";
        user = "greeter";
      };
    };
  };

  # Hyprland-Ökosystem
  environment.systemPackages = with pkgs; [
    waybar
    rofi
    fuzzel
    mako
    swww
    hyprpaper
    hyprlock
    hypridle
    hyprshot
    hyprcursor
    grim
    slurp
    wl-clipboard
    cliphist
    brightnessctl
    playerctl
    pamixer
    networkmanagerapplet
    pavucontrol
    polkit_gnome
    libnotify
  ];

  # Polkit-Agent: polkit_gnome via Hyprland exec-once (siehe home/hyprland.nix)
  # Systemd-user-Service hatte kein DISPLAY/WAYLAND_DISPLAY — exec-once aus Hyprland
  # heraus löst das, weil Hyprland die Env selbst setzt.
  security.polkit.enable = true;

  # Wayland-spezifische Env-Vars (system-wide)
  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    MOZ_ENABLE_WAYLAND = "1";
    XDG_SESSION_TYPE = "wayland";
  };
}
