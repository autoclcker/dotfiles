return {
  {
    "Mofiqul/vscode.nvim",
    config = function()
      local colors = require("vscode.colors").get_colors()
      local black = "#000000"
      local white = "#ffffff"
      local vscDefaultDark = "#181818"
      local vscGreenBorder = "#009961"
      local vscCursor = "#00fcd6"
      require("vscode").setup({
        style = "dark",
        italic_inlayhints = true,
        transparent = false,
        underline_links = true,
        group_overrides = {
          BufferLineIndicatorSelected = { fg = vscCursor },
          BufferLineFill = { fg = vscGreenBorder, bg = vscDefaultDark },
          Cursor = { fg = vscCursor, bg = colors.d_gray_170 },
          CursorLineNr = { fg = vscCursor, bg = colors.d_black_30 },
          SnacksPickerBorder = { fg = vscGreenBorder },
          StatusLine = { fg = colors.d_gray_170, bg = colors.d_black_30, italic = true },
          StatusLineNC = { fg = colors.d_gray_170, bg = vscDefaultDark },
          VertSplit = { fg = vscGreenBorder },
          NormalFloat = { fg = white, bg = black },
          WhichKeyValue = { bg = black },
          WhichKeyBorder = { fg = vscGreenBorder, bg = black },
          WhichKeyTitle = { bg = black },
          SatelliteCursor = { fg = vscCursor },
          SatelliteBar = { bg = colors.d_gray_100 },
          SnacksDashboardDesc = { fg = colors.d_gray_150 },
          SnacksDashboardIcon = { fg = vscGreenBorder },
          SatelliteSearch = { link = "SearchCurrent" },
        },
      })
      require("bufferline").setup({
        highlights = {
          background = {
            fg = colors.d_gray_130,
            bg = { attribute = "bg", highlight = "BufferLineFill" },
          },
          buffer_visible = {
            fg = colors.d_gray_170,
            bg = colors.d_black_30,
            italic = true,
          },
          buffer_selected = {
            fg = white,
            bold = true,
          },
          separator = {
            fg = { attribute = "fg", highlight = "VertSplit" },
          },
          close_button = {
            fg = { attribute = "fg", highlight = "Normal" },
          },
          close_button_visible = {
            fg = { attribute = "fg", highlight = "Normal" },
            bg = colors.d_black_30,
          },
        },
      })
    end,
  },
  {
    "folke/tokyonight.nvim",
    enabled = false,
  },
  {
    "catppuccin/nvim",
    enabled = false,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "vscode",
    },
  },
}
