-- Lot of stuff here in this video:
-- https://www.youtube.com/watch?v=xGkL2N8w0H4

-- https://raw.githubusercontent.com/radleylewis/nvim-lite/refs/heads/master/init.lua

-- Theming
function SetNvimTheme(color)
	color = color or "vague" -- also good: sorbet, habermax, unokai
	vim.cmd.colorscheme(color)

    -- For transparency
    vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
    vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
    vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })
    vim.api.nvim_set_hl(0, "EndOfBuffer", { bg = "none" })
    vim.api.nvim_set_hl(0, "FloatBorder", { bg = "none" })
    vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
    vim.api.nvim_set_hl(0, "StatusLine", { bg = "none" })
    vim.api.nvim_set_hl(0, "StatusLineNC", { bg = "none" })
    vim.api.nvim_set_hl(0, "TabLine", { bg = "none" })
    vim.api.nvim_set_hl(0, "TabLineFill", { bg = "none", fg = "#767676" })
    vim.api.nvim_set_hl(0, "TabLineSel", { bg = "none" })
    vim.api.nvim_set_hl(0, "ColorColumn", { bg = "none" })
    vim.o.winborder = "rounded"
    vim.cmd(":hi statusline guibg=NONE")
end

SetNvimTheme()

-- Visual
vim.o.termguicolors = true -- Enable 24 bit colors
--vim.o.signcolumn = "yes"
--vim.o.colorcolumn = "100"
vim.opt.fillchars = { eob = " " }

-- Basic
vim.o.number = true
vim.o.relativenumber = true
vim.o.cursorline = true
vim.o.wrap = false
vim.o.scrolloff = 10
vim.o.sidescrolloff = 8

-- Behaviour
vim.o.backspace = "indent,eol,start"            -- Backspace behaviour
vim.o.autoread = true                           -- If file changes outside nvim, update
vim.o.autowrite = false                         -- Auto save
vim.opt.clipboard:append("unnamedplus")         -- use system clipboard

vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.softtabstop = 4
vim.o.expandtab = true
vim.o.smartindent = true 
vim.o.swapfile = false

-- Split behaviour
vim.o.splitbelow = true -- vertical splits go below
vim.o.splitright = true -- horizontal splits go right

-- File viewers
vim.g.mapleader = " "
--vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)
vim.keymap.set("n", "<leader>pv", ":Neotree toggle current reveal_force_cwd<cr>")
--:Neotree toggle current reveal_force_cwd<cr>

-- Keymappings
vim.keymap.set("n", "<A-j>", ":m .+1<CR>==") -- move line up(n)
vim.keymap.set("n", "<A-k>", ":m .-2<CR>==") -- move line down(n)
vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv") -- move line up(v)
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv") -- move line down(v)

-- Not terrible ideas here....
-- vim.keybind.set('n', '<leader>o', ':update<CR> :source<CR>')
-- vim.keybind.set('n', '<leader>w', ':write<CR>')
-- vim.keybind.set('n', '<leader>q', ':quit<CR>')

vim.lsp.enable({'lua_ls', 'csharp_ls'})


--vim.g.material_style = "palenight"
--vim.cmd('colorscheme material')
