local group = vim.api.nvim_create_augroup("user_config", { clear = true })

-- Trailing whitespace: highlight it in normal file buffers, strip it on save
local function set_ws_highlight()
  vim.api.nvim_set_hl(0, "ExtraWhitespace", { bg = "LightGreen", ctermbg = "LightGreen" })
end
set_ws_highlight()
vim.api.nvim_create_autocmd("ColorScheme", { group = group, callback = set_ws_highlight })

vim.api.nvim_create_autocmd({ "BufWinEnter", "FileType" }, {
  group = group,
  callback = function()
    if vim.bo.buftype == "" and vim.bo.filetype ~= "alpha" and vim.fn.bufname() ~= "" then
      vim.cmd([[match ExtraWhitespace /\s\+$/]])
    else
      vim.cmd("match none")
    end
  end,
})

vim.api.nvim_create_autocmd("BufWritePre", {
  group = group,
  callback = function()
    if vim.bo.buftype ~= "" then
      return
    end
    local view = vim.fn.winsaveview()
    vim.cmd([[keeppatterns %s/\s\+$//e]])
    vim.fn.winrestview(view)
  end,
})

-- Reload files changed on disk (autoread only checks when told to)
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
  group = group,
  callback = function()
    if vim.fn.getcmdwintype() == "" and vim.fn.mode() ~= "c" then
      vim.cmd("checktime")
    end
  end,
})

-- Briefly highlight yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
  group = group,
  callback = function()
    vim.hl.on_yank()
  end,
})

-- Command aliases for accidental caps
for alias, cmd in pairs({ W = "w", Wa = "wa", WA = "wa", Wq = "wq", WQ = "wq", Q = "q", Qa = "qa", QA = "qa" }) do
  vim.api.nvim_create_user_command(alias, cmd, { bang = true })
end
