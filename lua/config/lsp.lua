local lsp_dir = vim.fn.stdpath("config") .. "/lsp"

local function get_lsp_file_names()
  local names = {}
  for _, f in ipairs(vim.fn.readdir(lsp_dir)) do
    local base = f:match("^(.*)%.lua$")
    if base then
      table.insert(names, base)
    end
  end
  return names
end

vim.lsp.enable(get_lsp_file_names())

vim.diagnostic.config({
    -- virtual_lines = true,
    virtual_text = false,
    underline = false,
    update_in_insert = false,
    severity_sort = true,
    float = {
        border = "single",
        source = true,
    },
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "󰅚 ",
            [vim.diagnostic.severity.WARN] = "󰀪 ",
            [vim.diagnostic.severity.INFO] = "󰋽 ",
            [vim.diagnostic.severity.HINT] = "󰌶 ",
        },
        numhl = {
            [vim.diagnostic.severity.ERROR] = "ErrorMsg",
            [vim.diagnostic.severity.WARN] = "WarningMsg",
        },
    },
})

vim.lsp.commands["editor.action.triggerParameterHints"] = function()
  vim.lsp.buf.signature_help()
end

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local buf = args.buf
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = buf, desc = "Go to definition" })
        vim.keymap.set("n", "<leader>li", function()
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = buf }), { bufnr = buf })
        end, { buffer = buf, desc = "Toggle inlay hints" })
    end,
})
