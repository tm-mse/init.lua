-- Settings
require("settings")
-- Indentation format
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2

-- Set lines number 
vim.opt.number = true

vim.g.mapleader = " "

-- LazyVim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git",
	"clone",
	"--filter=blob:none",
	"https://github.com/folke/lazy.nvim.git",
	"--branch=stable",
	lazypath,
  })
end

--@type vim.Option
local rtp = vim.opt.rtp
rtp:prepend(lazypath)
require("lazy").setup({
  spec = {
    { import = "plugins"},
    { import = "plugins.lsp" },
    { import = "plugins.debug" },
  }
})
