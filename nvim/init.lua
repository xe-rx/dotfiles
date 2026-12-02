-- Leader and keymaps first: lazy.nvim needs <leader> set before plugin specs load.
require("vim-binds")
require("options")
require("autocmds")

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Loads every spec in lua/plugins/*.lua
require("lazy").setup("plugins", {
  change_detection = { notify = false },
})
