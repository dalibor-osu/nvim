return {
	"Pocco81/auto-save.nvim",
	config = function()
		require("auto-save").setup()
		require("auto-save").off()
	end,
}
