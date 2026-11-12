-- ══════════════════════════════════════════════════════════════════
--  Config Neovim — shodops
--  Prérequis : Neovim ≥ 0.11 (testé 0.12) · git · une police Nerd Font
--  Au 1er lancement : lazy.nvim et les plugins s'installent seuls,
--  puis Mason installe les serveurs LSP et les linters.
-- ══════════════════════════════════════════════════════════════════

-- Bootstrap de lazy.nvim (gestionnaire de plugins)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Impossible de cloner lazy.nvim :\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nAppuyez sur une touche pour quitter…", "" },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- Modules de base — chargés avant lazy.nvim : le leader et les
-- vim.lsp.config doivent être définis avant le chargement des plugins
require("config.options")   -- options générales (rnu, autoread, …)
require("config.keymaps")   -- <leader> + keymaps générales
require("config.filetype")  -- détections Ansible / OpenTofu
require("config.lsp")       -- réglages LSP + keymaps LSP + diagnostics
require("config.autocmds")  -- refresh fichiers, yank, position curseur

-- Plugins — chaque fichier de lua/plugins/ retourne une spec lazy.nvim
require("lazy").setup({
  spec = { { import = "plugins" } },
  install = { colorscheme = { "kanagawa" } },  -- thème de secours pendant l'install
  checker = { enabled = false },                -- pas de notification de mise à jour
  change_detection = { notify = false },
})
