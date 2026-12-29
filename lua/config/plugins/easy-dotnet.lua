local csharp = require("config.csharp")

local config = function()
    local dotnet = require("easy-dotnet")

    dotnet.setup({
        picker = "telescope",
        lsp = {
            enabled = false,
        },
        debugger = {
            engine = "netcoredbg",
            console = "integratedTerminal",
        },
        test_runner = {
            viewmode = "float",
            mappings = {
                run_test_from_buffer = { lhs = "<leader>tr", desc = "run test from buffer" },
                run_all_tests_from_buffer = { lhs = "<leader>tf", desc = "run all tests in file" },
                debug_test_from_buffer = { lhs = "<leader>td", desc = "debug test from buffer" },
                peek_stack_trace_from_buffer = { lhs = "<leader>tp", desc = "peek stack trace from buffer" },
            },
        },
    })

    local map = function(lhs, rhs, desc)
        vim.keymap.set("n", lhs, rhs, { desc = desc })
    end

    map("<leader>nb", dotnet.build_default_quickfix, "Build default project")
    map("<leader>nB", dotnet.build_solution_quickfix, "Build solution")
    map("<leader>nr", dotnet.run_default, "Run default project")
    map("<leader>nR", dotnet.run_profile, "Run project with launch profile")
    map("<leader>nw", dotnet.watch_default, "Watch default project")
    map("<leader>nd", dotnet.debug_default, "Debug default project")
    map("<leader>nD", dotnet.debug_profile, "Debug project with launch profile")
    map("<leader>nk", dotnet.stop, "Stop running sessions")
    map("<leader>nt", dotnet.testrunner, "Toggle test runner")
    map("<leader>nT", dotnet.test_solution, "Test solution")
    map("<leader>nc", dotnet.clean, "Clean")
    map("<leader>no", dotnet.restore, "Restore")
    map("<leader>np", dotnet.add_package, "Add NuGet package")
    map("<leader>nP", dotnet.remove_package, "Remove NuGet package")
    map("<leader>nu", dotnet.outdated, "Show outdated packages")
    map("<leader>nn", dotnet.new, "New project from template")
    map("<leader>nf", function() dotnet.createfile(vim.fn.expand("%:p:h")) end, "New file from template")
    map("<leader>ns", dotnet.secrets, "User secrets")
    map("<leader>ne", dotnet.diagnostic_errors, "Workspace errors")
    map("<leader>nE", dotnet.diagnostic_warnings, "Workspace errors and warnings")
    map("<leader>nm", dotnet.terminal_toggle, "Toggle managed terminal")
end

return {
    "GustavEikaas/easy-dotnet.nvim",
    event = csharp.events,
    ft = csharp.filetypes,
    cmd = "Dotnet",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-telescope/telescope.nvim",
        "mfussenegger/nvim-dap",
    },
    config = config,
}
