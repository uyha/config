return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      -- Treesitter indents new multiline string (`\\`) lines to column 0, use
      -- Neovim's builtin Zig indentation instead
      indent = { disable = { "zig" } },
    },
  },
}
