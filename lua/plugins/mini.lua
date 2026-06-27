return {
	{
		"mini.icons",
		auto_enable = true,
		lazy = false,
		after = function(_)
			require("mini.icons").setup({
				file = {
					[".keep"] = { glyph = "󰊢", hl = "MiniIconsGrey" },
					["devcontainer.json"] = { glyph = "", hl = "MiniIconsAzure" },
				},
				filetype = {
					dotenv = { glyph = "", hl = "MiniIconsYellow" },
				},
			})
			MiniIcons.mock_nvim_web_devicons()
		end,
	},
	{
		"mini.pairs",
		after = function(_)
			require("mini.pairs").setup()
		end,
	},
}
