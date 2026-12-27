local text = function()
  return "Very busy figuring out how to exit this app"
end

return {
  {
    "andweeb/presence.nvim",
    name = "presence",
    config = function()
      if not vim.g.hide_files_in_presence then
        require("presence").setup({})
        return
      end

      require("presence").setup({
        main_image = "neovim",
        neovim_image_text = "Neovim",
        buttons = false,
        enable_line_number = false,
        file_assets = setmetatable({}, {
          __index = function()
            return { "Neovim" }
          end,
        }),
        editing_text = text,
        reading_text = text,
        file_explorer_text = text,
        git_commit_text = text,
        plugin_manager_text = text,
        workspace_text = function()
          return nil
        end,
      })
    end,
  },
}
