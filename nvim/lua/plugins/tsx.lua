-- TSX / JSX editing helpers
return {
  -- Auto-close <div> -> </div>, and rename the closing tag when you edit the opening one
  {
    "windwp/nvim-ts-autotag",
    event = { "BufReadPre", "BufNewFile" },
    opts = {},
  },

  -- Makes the built-in gc/gcc use {/* */} inside JSX instead of //
  {
    "folke/ts-comments.nvim",
    event = "VeryLazy",
    opts = {},
  },
}
