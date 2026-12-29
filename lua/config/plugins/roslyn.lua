local csharp = require("config.csharp")

local settings = {
    ["csharp|inlay_hints"] = {
        csharp_enable_inlay_hints_for_implicit_object_creation = true,
        csharp_enable_inlay_hints_for_implicit_variable_types = true,
        csharp_enable_inlay_hints_for_lambda_parameter_types = true,
        csharp_enable_inlay_hints_for_types = true,
        dotnet_enable_inlay_hints_for_parameters = true,
        dotnet_suppress_inlay_hints_for_parameters_that_differ_only_by_suffix = true,
        dotnet_suppress_inlay_hints_for_parameters_that_match_argument_name = true,
        dotnet_suppress_inlay_hints_for_parameters_that_match_method_intent = true,
    },
    ["csharp|code_lens"] = {
        dotnet_enable_references_code_lens = true,
    },
    ["csharp|completion"] = {
        dotnet_show_completion_items_from_unimported_namespaces = true,
        dotnet_show_name_completion_suggestions = true,
    },
    ["csharp|background_analysis"] = {
        dotnet_analyzer_diagnostics_scope = "openFiles",
        dotnet_compiler_diagnostics_scope = "openFiles",
    },
    ["csharp|symbol_search"] = {
        dotnet_search_reference_assemblies = true,
    },
}

return {
    "seblyng/roslyn.nvim",
    event = csharp.events,
    ft = csharp.filetypes,
    opts = {
        broad_search = true,
    },
    config = function(_, opts)
        require("roslyn").setup(opts)
        vim.lsp.config("roslyn", { settings = settings })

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

                vim.lsp.codelens.enable(true, { bufnr = buf })

                map("<leader>ll", vim.lsp.codelens.run, "Run code lens")
                map("<leader>lt", "<cmd>Roslyn target<CR>", "Choose Roslyn solution target")
                map("<leader>lu", function() require("config.usings").import_missing(buf) end, "Import missing usings")
                map("<M-CR>", function() require("config.usings").import_missing(buf) end, "Import missing usings")
            end,
        })
    end,
}
