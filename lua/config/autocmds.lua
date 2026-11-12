-- Autocommandes
local augroup = vim.api.nvim_create_augroup("user-autocmds", { clear = true })

-- ── Rafraîchissement des fichiers modifiés en dehors de Neovim ─
-- Avec 'autoread' (options.lua), un buffer non modifié est rechargé
-- dès que Neovim détecte que le fichier a changé sur le disque.
-- Les événements suivants forcent cette détection (checktime) :
--   · FocusGained   — on revient sur Neovim
--   · BufEnter      — on ouvre / revient dans un buffer
--   · CursorHold(I) — le curseur est resté immobile (updatetime = 250 ms)
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
  group = augroup,
  callback = function()
    -- pas de checktime en mode commande / prompt (évite les messages parasites)
    if vim.api.nvim_get_mode().mode:find("[cr!t]") == nil and vim.fn.getcmdwintype() == "" then
      vim.cmd("checktime")
    end
  end,
  desc = "Détecte les modifications externes des fichiers",
})

-- Prévient quand un fichier a été rechargé depuis l'extérieur
vim.api.nvim_create_autocmd("FileChangedShellPost", {
  group = augroup,
  callback = function()
    vim.notify("Fichier modifié en dehors de Neovim — rechargé.", vim.log.levels.INFO)
  end,
  desc = "Notification de rechargement externe",
})

-- ── Surlignage bref de la zone copiée (yank) ───────────────────
vim.api.nvim_create_autocmd("TextYankPost", {
  group = augroup,
  callback = function() vim.hl.on_yank() end,
  desc = "Surligne la zone copiée",
})

-- ── Rouvre un fichier à sa dernière position d'édition ─────────
vim.api.nvim_create_autocmd("BufReadPost", {
  group = augroup,
  callback = function(event)
    local mark = vim.api.nvim_buf_get_mark(event.buf, '"')
    if mark[1] > 1 and mark[1] <= vim.api.nvim_buf_line_count(event.buf) then
      vim.api.nvim_win_set_cursor(0, mark)
    end
  end,
  desc = "Reprend la dernière position du curseur",
})
