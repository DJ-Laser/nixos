{
  lib,
  pkgs,
  actions,
  screenLocker,
  ...
}:
with actions; {
  # Application hotkeys
  "Mod+Shift+Slash".action = show-hotkey-overlay;
  "Mod+T" = {
    hotkey-overlay.title = "Open the default terminal";
    action = spawn "xdg-terminal-exec";
  };
  "Mod+Shift+T" = {
    hotkey-overlay.title = "Silly :3";
    # In Niri, additional execution arguments must be passed as an ordered array of strings
    action = spawn "xdg-terminal-exec" "${lib.getExe pkgs.cmatrix}";
  };
  "Mod+D" = {
    hotkey-overlay.title = "Open the N16 Launcher";
    action = spawn "n16" "launcher" "open";
  };

  # Workspace overview
  "Mod+O".action = open-overview;

  "Mod+Q".action = close-window;

  # Disables inhibition of shortcut keys (eg. for remote desktops)
  "Mod+Escape" = {
    action = toggle-keyboard-shortcuts-inhibit;
    allow-inhibiting = false;
  };

  # Disable monitors until keypress or mouse activity
  "Mod+Shift+P".action = power-off-monitors;

  #TODO this is not great
  "Mod+Alt+L" =
    if screenLocker != null
    then {
      hotkey-overlay.title = "Lock ";
      action = spawn screenLocker;
    }
    else null;

  # Quit niri
  "Mod+Shift+E".action = quit;
}
