-- Popup of available keybinds. It opens on its own when you press a prefix
-- key (like <space>) and pause, so it needs no key of its own.
return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    spec = {
      -- Names for the <leader> groups shown in the popup
      { "<leader>c", group = "code" },
      { "<leader>f", group = "find" },
      { "<leader>g", group = "format" },
      { "<leader>h", group = "git hunks" },
      { "<leader>r", group = "rename" },
    },
  },
  keys = {
    {
      "<leader>?",
      function()
        require("which-key").show({ global = true })
      end,
      desc = "Show all keybinds (which-key)",
    },
  },
}
