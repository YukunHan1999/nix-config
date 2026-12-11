{ config, pkgs, ... }:
{
  programs.alacritty = {
    enable = true;

    settings = {
      font = {
        size = 12;
        normal = {
          family = "JetBrainsMono Nerd Font";
          style = "Regular";
        };
      };

      terminal.shell = {
        program = "${pkgs.bash}/bin/bash";
        args = [ "/home/hyk/startup.sh" ];
      };

      general.import = [ "./gruv-material-alacritty.toml" ];
    };
  };

  home.file."startup.sh" = {
    source = ./scripts/startup.sh;
    executable = true;
  };

  home.packages = [ pkgs.nerd-fonts.jetbrains-mono ];
}
