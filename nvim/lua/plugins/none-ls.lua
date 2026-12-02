return {
  "nvimtools/none-ls.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  config = function()
    local null_ls = require("null-ls")
    local u = require("null-ls.utils")

    local sources = {
      -- formatters
      null_ls.builtins.formatting.prettierd,
      null_ls.builtins.formatting.stylua,
      null_ls.builtins.formatting.clang_format,
      null_ls.builtins.formatting.black.with({
        extra_args = { "--line-length", "100" },
      }),

      -- diagnostics
      null_ls.builtins.diagnostics.pylint.with({
        command = "pylint",
        args = { "--output-format=json", "--score=no", "$FILENAME" },
        condition = function(utils)
          return utils.root_has_file({
            ".pylintrc",
            "pyproject.toml",
            "setup.cfg",
          }) and vim.fn.executable("pylint") == 1
        end,
      }),
    }

    null_ls.setup({
      sources = sources,
      root_dir = u.root_pattern(
        "pyproject.toml",
        "setup.py",
        "setup.cfg",
        "requirements.txt",
        ".git"
      ),
    })

    vim.keymap.set("n", "<leader>gf", function()
      vim.lsp.buf.format({ async = true })
    end, { desc = "Format file" })
  end,
}
