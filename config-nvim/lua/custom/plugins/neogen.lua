return {
	"danymat/neogen",
	config = function()
		require("neogen").setup({
			enabled = true,
			languages = {
				-- python = {
				-- 	template = {
				-- 		annotation_convention = "google",
				-- 	},
				-- },
			},
		})
	end,
	-- Uncomment next line if you want to follow only stable versions
	-- version = "*"
	keys = {
		-- Keybind: generate docstring for function/class
		{
			"<leader>ng",
			function()
				require("neogen").generate()
			end,
			desc = "Generate docstring",
		},
	},
}
