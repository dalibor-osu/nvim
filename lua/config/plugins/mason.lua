local config = function()
    require("mason").setup({
        registries = {
            "github:mason-org/mason-registry",
            "github:Crashdummyy/mason-registry",
        },
    })
end
return {
  {
    "mason-org/mason.nvim",
    config = config,
    opts = {},
  },
}
