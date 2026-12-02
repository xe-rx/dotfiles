-- nvim-treesitter `main` branch (the rewrite for Neovim 0.12+).
-- It only installs parsers and queries; highlighting comes from Neovim itself
-- and is turned on per buffer in the FileType autocmd below.
-- Building parsers needs the `tree-sitter` CLI (pacman: tree-sitter-cli) and a C compiler.
local ensure_installed = {
  "lua", "c", "cpp", "rust", "vim", "vimdoc", "html", "css",
  "javascript", "typescript", "tsx", "json",
}

return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false, -- main branch does not support lazy-loading
    build = ":TSUpdate",
    config = function()
      local ts = require("nvim-treesitter")
      local can_build = vim.fn.executable("tree-sitter") == 1

      if can_build then
        ts.install(ensure_installed)
      end

      local available ---@type table<string, boolean>?
      local tried = {} ---@type table<string, boolean>

      local function enable(buf, lang)
        if not vim.api.nvim_buf_is_valid(buf) or not pcall(vim.treesitter.start, buf, lang) then
          return
        end
        -- Treesitter indentation (experimental upstream), only where an indent query exists
        if vim.treesitter.query.get(lang, "indents") then
          vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("user_treesitter", { clear = true }),
        callback = function(args)
          local buf, lang = args.buf, vim.treesitter.language.get_lang(args.match)
          if not lang then
            return
          end
          if vim.treesitter.language.add(lang) then
            enable(buf, lang)
            return
          end
          -- No parser yet: install it once per session if nvim-treesitter knows the language
          if not can_build or tried[lang] then
            return
          end
          tried[lang] = true
          if not available then
            available = {}
            for _, l in ipairs(ts.get_available()) do
              available[l] = true
            end
          end
          if available[lang] then
            ts.install(lang):await(function(err)
              if not err then
                vim.schedule(function()
                  enable(buf, lang)
                end)
              end
            end)
          end
        end,
      })
    end,
  },
}
