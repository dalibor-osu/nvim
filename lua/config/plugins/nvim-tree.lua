local on_attach = function(bufnr)
    local api = require("nvim-tree.api")

    api.map.on_attach.default(bufnr)

    vim.keymap.set("n", "A", function()
        local node = api.tree.get_node_under_cursor()
        local path = node.type == "directory" and node.absolute_path or vim.fs.dirname(node.absolute_path)
        require("easy-dotnet").create_item(path)
    end, { desc = "nvim-tree: Create .NET item", buffer = bufnr, noremap = true, silent = true, nowait = true })
end

return {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    lazy = false,
    init = function()
        vim.g.loaded_netrw = 1
        vim.g.loaded_netrwPlugin = 1
    end,
    opts = {
        on_attach = on_attach,
        view = {
            width = 30,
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
