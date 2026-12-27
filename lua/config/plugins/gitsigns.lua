return {
    "lewis6991/gitsigns.nvim",
    opts = {
        on_attach = function(bufnr)
            local gitsigns = require("gitsigns")
            local map = function(mode, lhs, rhs, desc)
                vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
            end

            map("n", "]h", function() gitsigns.nav_hunk("next") end, "Next hunk")
            map("n", "[h", function() gitsigns.nav_hunk("prev") end, "Previous hunk")
            map("n", "<leader>hs", gitsigns.stage_hunk, "Stage / unstage hunk")
            map("n", "<leader>hr", gitsigns.reset_hunk, "Reset hunk")
            map("v", "<leader>hs", function() gitsigns.stage_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, "Stage / unstage selection")
            map("v", "<leader>hr", function() gitsigns.reset_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, "Reset selection")
            map("n", "<leader>hS", gitsigns.stage_buffer, "Stage buffer")
            map("n", "<leader>hR", gitsigns.reset_buffer, "Reset buffer")
            map("n", "<leader>hp", gitsigns.preview_hunk, "Preview hunk")
            map("n", "<leader>hb", function() gitsigns.blame_line({ full = true }) end, "Blame line")
            map("n", "<leader>hB", gitsigns.toggle_current_line_blame, "Toggle inline blame")
            map("n", "<leader>hd", gitsigns.diffthis, "Diff against index")
        end,
    },
}
