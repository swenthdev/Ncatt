return {
	"lukas-reineke/indent-blankline.nvim",
	config = function()
		-- Load and configure the IBL (Indent Blankline) plugin, which adds visual indent guides.
		require("ibl").setup({
			indent = {
				-- Defines the character used for indentation guides (│ is a thin vertical line).
				char = "│",
			},
			scope = {
				-- Disables scope highlighting (highlighting the current code block).
				enabled = false,
			},
		})
	end,
}

