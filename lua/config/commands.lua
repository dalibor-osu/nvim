vim.api.nvim_create_user_command("Cmd", function(opts)
    vim.cmd("vsplit | terminal " .. opts.args)
end, { nargs = "+", complete = "file", desc = "Run a command in a vertical terminal split" })
