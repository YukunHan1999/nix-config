{ config, pkgs, lib, inputs, ... }:

let
  plugins = import ./plugins.nix { inherit pkgs; }; 
  # 列出所有 Lua 模块名
  luaModules = [
    "options"
    "symbols"
    "keymaps"
    "buffers"
    "lsp"
    "theme"
    "fzf"
    "mason-nvim"
    "statuscol-config"
    "blink-cmp"
  ];
  snippetModules = [
    "package"
    "md"
  ];
in
{
  programs.neovim = {
    enable = true;
    viAlias = true;
    vimAlias = true;
    inherit plugins;
    extraLuaConfig = lib.concatMapStrings (m: "require('${m}')\n") luaModules;
  };

  # 自动为每个模块生成 xdg.configFile 条目
  xdg.configFile = lib.listToAttrs (
    (map (m: {
      name = "nvim/lua/${m}.lua";
      value.source = ./lua + "/${m}.lua";
    }) luaModules)
    ++
    (map (m: {
      name = "nvim/snippets/${m}.json";
      value.source = ./snippets + "/${m}.json";
    }) snippetModules)
  );
}
