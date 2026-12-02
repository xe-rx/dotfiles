return {
  "stevearc/oil.nvim",
  ---@module 'oil'
  ---@type oil.SetupOpts
  opts = {
    default_file_explorer = true,
    keymaps = {
      -- Keep <C-h>/<C-l> for split navigation inside oil buffers too
      ["<C-h>"] = false,
      ["<C-l>"] = false,
      ["<C-s>"] = { "actions.select", opts = { vertical = true } },
      ["<C-r>"] = "actions.refresh",
    },
  },
  keys = {
    -- Opens the directory of the file you're in; inside oil, '-' goes up a level
    { "-", "<CMD>Oil<CR>", desc = "Open parent directory (oil)" },
  },
  dependencies = { { "nvim-mini/mini.icons", opts = {} } },
  -- Oil recommends against lazy loading (it replaces netrw for `nvim .`)
  lazy = false,
}
