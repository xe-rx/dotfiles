return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons",
    "MunifTanjim/nui.nvim",
  },
  cmd = "Neotree",
  keys = {
    { "<C-n>", "<CMD>Neotree filesystem reveal left<CR>", desc = "Neo-tree" },
  },
  opts = {
    filesystem = {
      hijack_netrw_behavior = "disabled", -- oil handles directories
      follow_current_file = { enabled = true },
      use_libuv_file_watcher = true,
      filtered_items = {
        hide_by_pattern = { "*.meta" },
      },
    },
    buffers = {
      follow_current_file = { enabled = true },
    },
  },
}
