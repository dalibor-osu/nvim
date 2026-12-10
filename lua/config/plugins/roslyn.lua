return {
    "seblyng/roslyn.nvim",
    opts = {
        broad_search = true,
    },
    config = function(_, opts)
        require("roslyn").setup(opts)

        vim.api.nvim_create_autocmd("LspAttach", {
            callback = function(args)
                local client = vim.lsp.get_client_by_id(args.data.client_id)
                if not client or client.name ~= "roslyn" then
                    return
                end
                local buf = args.buf
                local map = function(lhs, rhs, desc)
                    vim.keymap.set("n", lhs, rhs, { buffer = buf, desc = desc })
                end

                vim.lsp.inlay_hint.enable(true, { bufnr = buf })
                vim.lsp.codelens.enable(true, { bufnr = buf })

                map("gd", vim.lsp.buf.definition, "Go to definition")
                map("<leader>li", function()
                    vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = buf }), { bufnr = buf })
                end, "Toggle inlay hints")
                map("<leader>ll", vim.lsp.codelens.run, "Run code lens")
                map("<leader>lt", "<cmd>Roslyn target<CR>", "Choose Roslyn solution target")
            end,
        })
    end,
}
