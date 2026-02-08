-- Lot of stuff here in this video:
-- https://www.youtube.com/watch?v=xGkL2N8w0H4
vim.o.number = true
vim.o.relativenumber = true
vim.o.wrap = false
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.softtabstop = 4
vim.o.expandtab = true
vim.o.smartindent = true 
vim.o.swapfile = false
vim.o.winborder = "rounded"

vim.g.mapleader = " "
--vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)
vim.keymap.set("n", "<leader>pv", ":Neotree toggle current reveal_force_cwd<cr>")
--:Neotree toggle current reveal_force_cwd<cr>

vim.keymap.set("n", "<A-j>", ":m .+1<CR>==") -- move line up(n)
vim.keymap.set("n", "<A-k>", ":m .-2<CR>==") -- move line down(n)
vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv") -- move line up(v)
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv") -- move line down(v)

-- Not terrible ideas here....
-- vim.keybind.set('n', '<leader>o', ':update<CR> :source<CR>')
-- vim.keybind.set('n', '<leader>w', ':write<CR>')
-- vim.keybind.set('n', '<leader>q', ':quit<CR>')
vim.cmd(":hi statusline guibg=NONE")

vim.lsp.enable({'lua_ls', 'csharp_ls'})
vim.cmd("colorscheme vague")
--vim.g.material_style = "palenight"
--vim.cmd('colorscheme material')
