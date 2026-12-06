return {
  "folke/flash.nvim",
  event = "VeryLazy",
  init = function()
    local function set_flash_hl()
      vim.api.nvim_set_hl(0, "FlashLabel", { fg = "#ffffff", bg = "#ff007c", bold = true })
      vim.api.nvim_set_hl(0, "FlashMatch", { fg = "#D3D3D3", bg = "#666666" })
      vim.api.nvim_set_hl(0, "FlashCurrent", { fg = "#1a1b26", bg = "#ff9e64" })
      vim.api.nvim_set_hl(0, "FlashBackdrop", { fg = "#808080" })
    end
    set_flash_hl()
    vim.api.nvim_create_autocmd("ColorScheme", {
      callback = set_flash_hl,
    })
  end,
  enabled = true,
  opts = {
    modes = {
      char = {
        highlight = {
          backdrop = false,
        },
      },
    },
  },
  keys = {
    {
      "s",
      mode = { "n", "x", "o" },
      false,
    },
    {
      "S",
      mode = { "n", "x", "o" },
      false,
    },
    {
      "r",
      mode = { "n", "x", "o" },
      false,
    },
    {
      "<M-f>",
      mode = { "n", "x", "o" },
      function()
        require("flash").jump()
      end,
      desc = "Flash",
    },
    {
      "<Home>",
      mode = { "n", "x", "o" },
      function()
        require("flash").jump({
          search = { forward = false, wrap = false, multi_window = false },
        })
      end,
      desc = "Backward search only",
    },
    {
      "<End>",
      mode = { "n", "x", "o" },
      function()
        require("flash").jump({
          search = { forward = true, wrap = false, multi_window = false },
        })
      end,
      desc = "Forward search only",
    },
  },
}
