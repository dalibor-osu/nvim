vim.wo.relativenumber = true
vim.wo.number = true
vim.opt.expandtab = true   -- Use spaces instead of tabs
vim.opt.shiftwidth = 4     -- Indentation amount for `<` and `>` commands
vim.opt.tabstop = 4        -- Number of spaces tabs count for
vim.opt.softtabstop = 4    -- Number of spaces for editing (e.g., backspace)
vim.opt.smartindent = true -- Automatically indent new lines
vim.opt.laststatus = 3
vim.opt.splitright = true

if vim.fn.has("win32") == 1 then
    vim.o.shelltemp = false
    vim.o.shell = "pwsh"
    vim.o.shellcmdflag = "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command "
        .. "[Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.UTF8Encoding]::new();"
        .. "$PSDefaultParameterValues['Out-File:Encoding']='utf8';"
        .. "$PSStyle.OutputRendering = 'PlainText';"
    vim.o.shellpipe = "> %s 2>&1"
    vim.o.shellquote = ""
    vim.o.shellxquote = ""
    vim.env.__SuppressAnsiEscapeSequences = "1"
end
vim.o.exrc = true      -- allow per-project config
-- vim.o.secure = true    -- disables unsafe commands in local config
