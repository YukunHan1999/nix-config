{ pkgs }:

with pkgs.vimPlugins; [
  gruvbox-material
  statuscol-nvim
  lualine-nvim
  mini-animate
  fzf-lua
  
  nvim-lspconfig
  mason-nvim
  mason-lspconfig-nvim
  
  blink-cmp
  friendly-snippets

  gitsigns-nvim
  conform-nvim
]
