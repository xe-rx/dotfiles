local opt = vim.opt

opt.termguicolors = true
opt.clipboard = "unnamedplus"
opt.number = true
opt.relativenumber = true
opt.splitright = true
-- Indent with real tabs, displayed 4 wide (matches ~/.prettierrc useTabs)
opt.expandtab = false
opt.tabstop = 4
opt.shiftwidth = 0 -- follow tabstop
-- Pick up edits made outside nvim (e.g. by an AI CLI) while the file is open
opt.autoread = true

vim.diagnostic.config({
  virtual_text = true,
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
})

-- Python host: first venv that exists (laptop, then desktop)
for _, py in ipairs({
  "~/.local/share/nvim/python-venv/bin/python",
  "~/myenv/bin/python",
}) do
  local path = vim.fn.expand(py)
  if vim.fn.executable(path) == 1 then
    vim.g.python3_host_prog = path
    break
  end
end

-- WSL clipboard via win32yank
if vim.fn.has("wsl") == 1 then
  vim.g.clipboard = {
    name = "win32yank-wsl",
    copy = {
      ["+"] = "win32yank.exe -i --crlf",
      ["*"] = "win32yank.exe -i --crlf",
    },
    paste = {
      ["+"] = "win32yank.exe -o --lf",
      ["*"] = "win32yank.exe -o --lf",
    },
    cache_enabled = 0,
  }
end
