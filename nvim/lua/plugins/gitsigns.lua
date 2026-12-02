-- Git change markers in the sign column, plus hunk actions and blame
return {
  "lewis6991/gitsigns.nvim",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    on_attach = function(bufnr)
      local gs = require("gitsigns")
      local function map(mode, lhs, rhs, desc)
        vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
      end

      -- Jump between changed hunks (falls back to ]c/[c inside diff mode)
      map("n", "]h", function()
        if vim.wo.diff then
          vim.cmd.normal({ "]c", bang = true })
        else
          gs.nav_hunk("next")
        end
      end, "Next git hunk")
      map("n", "[h", function()
        if vim.wo.diff then
          vim.cmd.normal({ "[c", bang = true })
        else
          gs.nav_hunk("prev")
        end
      end, "Previous git hunk")

      map("n", "<leader>hs", gs.stage_hunk, "Stage / unstage hunk")
      map("n", "<leader>hr", gs.reset_hunk, "Reset hunk")
      map("x", "<leader>hs", function()
        gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
      end, "Stage selected lines")
      map("x", "<leader>hr", function()
        gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
      end, "Reset selected lines")
      map("n", "<leader>hS", gs.stage_buffer, "Stage whole file")
      map("n", "<leader>hR", gs.reset_buffer, "Reset whole file")
      map("n", "<leader>hp", gs.preview_hunk, "Preview hunk")
      map("n", "<leader>hb", function()
        gs.blame_line({ full = true })
      end, "Blame line")
      map("n", "<leader>hB", gs.toggle_current_line_blame, "Toggle inline blame")
      map("n", "<leader>hd", gs.diffthis, "Diff file against index")

      -- "ih" text object: vih selects the hunk, dih deletes it, etc.
      map({ "o", "x" }, "ih", gs.select_hunk, "Inside git hunk")
    end,
  },
}
