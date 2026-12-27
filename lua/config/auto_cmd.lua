vim.api.nvim_create_autocmd("FileType", {
  pattern = "help",
  callback = function()
    vim.cmd.wincmd("L")
  end,
})

vim.api.nvim_create_autocmd("VimLeavePre", {
  callback = function()
    for _, client in ipairs(vim.lsp.get_clients()) do
      client:stop(500)  -- send "shutdown", force-stop after 500ms if it doesn't exit
    end
  end,
})

vim.opt.tabclose = "left"

vim.api.nvim_create_autocmd("QuitPre", {
  callback = function()
    local current = vim.api.nvim_get_current_win()
    local tree
    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
      if vim.bo[vim.api.nvim_win_get_buf(win)].filetype == "NvimTree" then
        tree = win
      elseif win ~= current and vim.api.nvim_win_get_config(win).relative == "" then
        return
      end
    end

    if tree and tree ~= current then
      vim.api.nvim_win_close(tree, true)
    end
  end,
})

vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    local is_empty = vim.api.nvim_buf_get_name(0) == ""
      and vim.api.nvim_buf_line_count(0) == 1
      and vim.api.nvim_get_current_line() == ""

    if vim.fn.argc() == 0 and is_empty then
      require("nvim-tree.api").tree.open()
    end
  end,
})
