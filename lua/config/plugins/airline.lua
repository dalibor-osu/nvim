return {
    {
        "vim-airline/vim-airline",
        name = "airline",
        dependencies = {
            { "vim-airline/vim-airline-themes", name = "airline-themes" },
        },
        init = function()
            vim.g.airline_theme = "owo"

            vim.api.nvim_create_autocmd("User", {
                pattern = "AirlineAfterInit",
                callback = function()
                    vim.fn["airline#parts#define_raw"](
                        "gitsigns_branch",
                        "%{get(b:, 'gitsigns_head', '') !=# '' ? ' ' . b:gitsigns_head : ''}"
                    )
                    vim.g.airline_section_b = vim.fn["airline#section#create"]({ "gitsigns_branch" })
                end,
            })
        end,
    },
}
