{ ... }:

{
  catppuccin = {
    flavor = "mocha";
    accent = "mauve";
  };

  # catppuccin/nix 26.11: `catppuccin.enable` ist globaler Schalter,
  # `autoEnable = false` verhindert Auto-Enroll aller Ports (vscode-Bug).
  catppuccin.enable = true;
  catppuccin.autoEnable = false;

  # Programme einzeln aktivieren (neue Pfade: catppuccin.<port>.enable)
  catppuccin.bat.enable = true;
  catppuccin.fzf.enable = true;
  catppuccin.delta.enable = true;
  catppuccin.lazygit.enable = true;
  catppuccin.starship.enable = true;
  catppuccin.zellij.enable = true;
  catppuccin.waybar.enable = true;
  catppuccin.fuzzel.enable = true;
  # catppuccin.wezterm — color_scheme bleibt bewusst hardcoded in wezterm.nix
  catppuccin.mako.enable = true;
  # catppuccin.hyprlock.enable = true;
  # → kollidiert mit unserer hyprlock-Config (definiert zusätzliches input-field + label)
  # → wir nutzen Brand-Farben in unserer Config direkt
}
