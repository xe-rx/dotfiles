-- GitHub Copilot inline suggestions (ghost text).
--
-- Cross-file context: Copilot reads your other open buffers, and it can use
-- the project ("workspace folder") the file belongs to. copilot.vim only knows
-- the project if told, so every buffer gets b:workspace_folder set to its
-- project root (nearest .git / project marker). Keeping related files open in
-- splits or buffers still helps the most.
local root_markers = {
  ".git",
  "package.json",
  "pyproject.toml",
  "Cargo.toml",
  "go.mod",
  "project.godot",
  "*.sln",
  "Makefile",
}

return {
  "github/copilot.vim",
  lazy = false,
  init = function()
    -- Tab is mapped below so it can share the key with tabout
    vim.g.copilot_no_tab_map = true

    vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
      group = vim.api.nvim_create_augroup("copilot_workspace", { clear = true }),
      callback = function(args)
        if vim.bo[args.buf].buftype ~= "" then
          return
        end
        local root = vim.fs.root(args.buf, root_markers)
        if root then
          vim.b[args.buf].workspace_folder = root
        end
      end,
    })
  end,
  config = function()
    -- Tab: accept the Copilot suggestion if one is showing, else tab out of
    -- brackets/quotes (tabout), else insert a normal tab.
    vim.keymap.set(
      "i",
      "<Tab>",
      [[copilot#Accept("\<Cmd>lua require('tabout').tabout()\<CR>")]],
      { expr = true, replace_keycodes = false, silent = true, desc = "Copilot accept / tabout" }
    )
    vim.keymap.set("i", "<M-]>", "<Plug>(copilot-next)", { desc = "Copilot next suggestion" })
    vim.keymap.set("i", "<M-[>", "<Plug>(copilot-previous)", { desc = "Copilot previous suggestion" })
    vim.keymap.set("i", "<M-w>", "<Plug>(copilot-accept-word)", { desc = "Copilot accept word" })
  end,
}
