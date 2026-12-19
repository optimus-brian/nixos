{ config, pkgs, ... }:

{
  programs.git = {
    enable = true;
    settings = {
      user.name = "Brian Rieth";
      user.email = "rieth@me.com";
      init.defaultBranch = "main";
      pull.rebase = true;
      push.autoSetupRemote = true;
      core.editor = "nvim";
      diff.colorMoved = "default";
      merge.conflictstyle = "diff3";
      rerere.enabled = true;

      alias = {
        st = "status -sb";
        co = "checkout";
        br = "branch";
        ci = "commit";
        lg = "log --graph --oneline --decorate --all";
        last = "log -1 HEAD --stat";
      };
    };
  };

  # home-manager 26.11: delta ist ein eigenes Modul (vorher programs.git.delta)
  programs.delta = {
    enable = true;
    enableGitIntegration = true;
    options = {
      navigate = true;
      line-numbers = true;
      side-by-side = true;
      # syntax-theme kommt aus catppuccin-Modul
    };
  };

  programs.lazygit = {
    enable = true;
    settings.gui.theme = {
      activeBorderColor = [ "magenta" "bold" ];
      inactiveBorderColor = [ "default" ];
    };
  };

  programs.gh = {
    enable = true;
    settings.git_protocol = "ssh";
  };
}
