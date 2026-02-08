function SetNvimTheme(color)
	color = color or "vague"
	vim.cmd.colorscheme(color)

	-- For transparency
	--vim.api.nvim_set_hl(0, "Normal", {bg= "none" })
	--vim.api.nvim_set_hl(0, "NormalFloat", {bg= "none" })
end

SetNvimTheme()
