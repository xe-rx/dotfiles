return {
  "nvim-telescope/telescope.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-telescope/telescope-ui-select.nvim",
  },
  config = function()
    local telescope = require("telescope")
    local builtin = require("telescope.builtin")

    telescope.setup({
      defaults = {
        file_ignore_patterns = { "%.meta$" }, -- hide Unity .meta files
      },
      extensions = {
        ["ui-select"] = { require("telescope.themes").get_dropdown({}) },
      },
    })
    telescope.load_extension("ui-select")

    -- live_grep needs ripgrep installed
    vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Live grep (project)" })
    vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Find files (project)" })
    vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Open buffers" })

    vim.keymap.set("n", "<leader>fn", function()
      builtin.find_files({ cwd = vim.fn.stdpath("config"), prompt_title = "Neovim Config" })
    end, { desc = "Find files (nvim config)" })

    vim.keymap.set("n", "<leader>fG", function()
      builtin.live_grep({ cwd = vim.fn.stdpath("config"), prompt_title = "Grep Neovim Config" })
    end, { desc = "Live grep (nvim config)" })
  end,
}
