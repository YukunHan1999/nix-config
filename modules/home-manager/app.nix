{ config, pkgs, ... }:
{
  home.packages = with pkgs; [ 
    # 桌面工具
    alacritty
    waybar
    wofi              # 启动器
    dunst             # 通知
    wl-clipboard      # 剪贴板
    swww              # 壁纸
    grim              # 截图
    slurp             # 区域选择
    swappy            # 标注

    # 常用工具
    git
    gnumake
    firefox
  ];
}
