-- Maintained fork of norcalli/nvim-colorizer.lua (the original is abandoned
-- and calls the deprecated vim.tbl_flatten on every startup).
return {
  "catgoose/nvim-colorizer.lua",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    filetypes = { "*" },
    options = {
      parsers = { css_fn = true }, -- rgb(), hsl(), oklch() on top of hex codes
    },
  },
}
