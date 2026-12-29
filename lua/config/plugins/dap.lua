local config = function()
    local dap = require("dap")
    local dapui = require("dapui")

    dapui.setup()

    dap.listeners.before.attach.dapui_config = function() dapui.open() end
    dap.listeners.before.launch.dapui_config = function() dapui.open() end
    dap.listeners.before.event_terminated.dapui_config = function() dapui.close() end
    dap.listeners.before.event_exited.dapui_config = function() dapui.close() end

    vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError" })
    vim.fn.sign_define("DapBreakpointCondition", { text = "◆", texthl = "DiagnosticWarn" })
    vim.fn.sign_define("DapStopped", { text = "▶", texthl = "DiagnosticOk", linehl = "Visual" })

    local map = function(lhs, rhs, desc)
        vim.keymap.set("n", lhs, rhs, { desc = desc })
    end

    map("<F5>", dap.continue, "Debug: start / continue")
    map("<S-F5>", dap.terminate, "Debug: stop")
    map("<F9>", dap.toggle_breakpoint, "Debug: toggle breakpoint")
    map("<F10>", dap.step_over, "Debug: step over")
    map("<F11>", dap.step_into, "Debug: step into")
    map("<S-F11>", dap.step_out, "Debug: step out")
    map("<leader>b", dap.toggle_breakpoint, "Debug: toggle breakpoint")
    map("<leader>B", function()
        dap.set_breakpoint(vim.fn.input("Condition: "))
    end, "Debug: conditional breakpoint")
    map("<leader>u", dapui.toggle, "Debug: toggle UI")
    map("<leader>k", function() dapui.eval() end, "Debug: evaluate expression")
end

return {
    "mfussenegger/nvim-dap",
    lazy = true,
    dependencies = {
        "rcarriga/nvim-dap-ui",
        "nvim-neotest/nvim-nio",
    },
    config = config,
}
