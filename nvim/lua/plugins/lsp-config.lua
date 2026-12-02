return {
  -- Mason (keep custom registries: Crashdummyy provides roslyn)
  {
    "mason-org/mason.nvim",
    opts = {
      registries = {
        "github:mason-org/mason-registry",
        "github:Crashdummyy/mason-registry",
      },
    },
  },

  -- Installs the regular servers. Not roslyn (`:MasonInstall roslyn`, started
  -- by roslyn.nvim) and not gdscript (Godot's built-in LSP over TCP).
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = { "mason-org/mason.nvim", "neovim/nvim-lspconfig" },
    opts = {
      ensure_installed = {
        "lua_ls",
        "rust_analyzer",
        "pyright",
        "html",
        "tailwindcss",
        "ast_grep",
        "ts_ls",
        "eslint",
        "clangd",
      },
      -- Servers are enabled explicitly below; otherwise every Mason package
      -- with an LSP mode (e.g. stylua) starts too.
      automatic_enable = false,
    },
  },

  -- Server configs (Neovim 0.11+ vim.lsp.config / vim.lsp.enable)
  {
    "neovim/nvim-lspconfig",
    dependencies = { "hrsh7th/cmp-nvim-lsp" },
    config = function()
      -- Applies to every server
      vim.lsp.config("*", {
        capabilities = require("cmp_nvim_lsp").default_capabilities(),
      })

      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("user_lsp_attach", { clear = true }),
        callback = function(args)
          local opts = function(desc)
            return { buffer = args.buf, desc = desc }
          end
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts("Go to definition"))
          vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts("Code action"))
          vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts("Rename symbol"))
        end,
      })

      -- GDScript: make sure Godot's language server is running
      vim.lsp.config("gdscript", {
        root_markers = { "project.godot", ".git" },
      })

      vim.lsp.config("pyright", {
        settings = {
          python = { analysis = { typeCheckingMode = "off" } },
        },
      })

      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            runtime = { version = "LuaJIT" },
            workspace = { checkThirdParty = false, library = { vim.env.VIMRUNTIME } },
          },
        },
      })

      -- TS/TSX: prettierd (none-ls) does the formatting, so ts_ls doesn't fight it
      vim.lsp.config("ts_ls", {
        on_init = function(client)
          client.server_capabilities.documentFormattingProvider = false
          client.server_capabilities.documentRangeFormattingProvider = false
        end,
      })

      -- ESLint: only attaches in projects that have an eslint config
      vim.lsp.config("eslint", {
        on_init = function(client)
          client.server_capabilities.documentFormattingProvider = false
        end,
      })

      require("lsp-roslyn")

      vim.lsp.enable({
        "lua_ls",
        "rust_analyzer",
        "ts_ls",
        "eslint",
        "clangd",
        "gdscript",
        "pyright",
        "html",
        "tailwindcss",
        "ast_grep",
        -- roslyn is enabled by roslyn.nvim itself
      })
    end,
  },
}
