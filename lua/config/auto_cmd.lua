vim.api.nvim_create_autocmd("VimLeavePre", {
  callback = function()
    for _, client in ipairs(vim.lsp.get_clients()) do
      client:stop(500)  -- send "shutdown", force-stop after 500ms if it doesn't exit
    end
  end,
})
