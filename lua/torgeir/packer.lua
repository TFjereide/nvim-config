-- This file can be loaded by calling `lua require('plugins')` from your init.vim

-- Only required if you have packer configured as `opt`
vim.cmd [[packadd packer.nvim]]

return require('packer').startup(function(use)
  -- Packer can manage itself
  use 'wbthomason/packer.nvim'

  use {'nvim-telescope/telescope.nvim', tag = '*',
	-- or 				,branch ? '0.1.x',
	requires = {{'nvim-lua/plenary.nvim'}, {'BurntSushi/ripgrep'},{'sharkdp/fd'},{'nvim-tree/nvim-web-devicons'}, {'nvim-telescope/telescope-fzf-native.nvim'}},
	
  }

  use({
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    requires = {
        "nvim-lua/plenary.nvim",
        "MunifTanjim/nui.nvim",
        "nvim-tree/nvim-web-devicons", -- optional, but recommended
  }
})

  use 'neovim/nvim-lspconfig'
  
  use {'marko-cerovac/material.nvim'}
 
  use {'vague-theme/vague.nvim'}

  use ({'nvim-treesitter/nvim-treesitter', {run = ':TSUpdate'}}	)

end)	
