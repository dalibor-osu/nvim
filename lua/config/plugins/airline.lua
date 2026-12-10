return {
  {
    "vim-airline/vim-airline",
    name = "airline",
    dependencies = {
      { "vim-airline/vim-airline-themes", name = "airline-themes" },
    },
    init = function()
      vim.g.airline_theme = "owo"
    end,
  },
}
