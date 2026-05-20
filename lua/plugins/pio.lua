return {
  "anurag3301/nvim-platformio.lua",
  dependencies = {
    "akinsho/toggleterm.nvim",
    "nvim-telescope/telescope.nvim",
    "nvim-telescope/telescope-ui-select.nvim",
    "nvim-lua/plenary.nvim",
    "folke/which-key.nvim",
    "nvim-treesitter/nvim-treesitter",
  },
  lazy = false,
  config = function()
    vim.g.pioConfig = {
      lsp = "clangd",
      clangd_source = "ccls",
      menu_key = "<leader>\\",
      debug = true, -- Turned on debug to see errors in :messages
    }
    local ok, pio = pcall(require, "platformio")
    if ok then
      pio.setup(vim.g.pioConfig)
    else
      vim.notify("PlatformIO plugin failed to load!", vim.log.levels.ERROR)
    end
  end,
}
