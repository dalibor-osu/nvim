return {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    lazy = false,
    init = function()
        vim.g.loaded_netrw = 1
        vim.g.loaded_netrwPlugin = 1
    end,
    opts = {
        view = {
            width = 35,
        },
        renderer = {
            group_empty = true,
        },
        update_focused_file = {
            enable = true,
        },
        filters = {
            custom = { "^.git$" },
        },
        tab = {
            sync = {
                open = true,
                close = true,
            },
        },
    },
    keys = {
        { "<leader>o", "<cmd>NvimTreeToggle<CR>",   desc = "Toggle file tree" },
        { "<leader>O", "<cmd>NvimTreeFindFile<CR>", desc = "Reveal current file in tree" },
    },
}
