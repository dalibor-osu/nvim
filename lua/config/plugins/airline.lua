return {
  {
    "vim-airline/vim-airline",
    name = "airline",
    -- airline-themes must be on the runtimepath before airline loads its theme
    dependencies = {
      { "vim-airline/vim-airline-themes", name = "airline-themes" },
    },
    init = function()
      vim.g.airline_theme = "owo"
    end,
  },
}
