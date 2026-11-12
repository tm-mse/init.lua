-- Keymaps générales
-- Le leader doit être défini avant le chargement de lazy.nvim.
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local map = vim.keymap.set

-- ── Généraux ───────────────────────────────────────────────────
map("n", "<leader>w", "<cmd>write<cr>", { desc = "Sauvegarder" })
map("n", "<leader>q", "<cmd>quit<cr>", { desc = "Quitter" })
map("n", "<esc>", "<cmd>nohlsearch<cr>", { desc = "Effacer le surlignage de recherche" })

-- ── Fenêtres ───────────────────────────────────────────────────
map("n", "<C-h>", "<C-w>h", { desc = "Fenêtre de gauche" })
map("n", "<C-j>", "<C-w>j", { desc = "Fenêtre du bas" })
map("n", "<C-k>", "<C-w>k", { desc = "Fenêtre du haut" })
map("n", "<C-l>", "<C-w>l", { desc = "Fenêtre de droite" })

-- ── Déplacer des lignes (mode visuel) ──────────────────────────
map("v", "J", ":m '>+1<cr>gv=gv", { silent = true, desc = "Ligne(s) vers le bas" })
map("v", "K", ":m '<-2<cr>gv=gv", { silent = true, desc = "Ligne(s) vers le haut" })

-- ── Diagnostics (LSP + linters) ────────────────────────────────
map("n", "gl", vim.diagnostic.open_float, { desc = "Diagnostic : détails" })
map("n", "[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, { desc = "Diagnostic précédent" })
map("n", "]d", function() vim.diagnostic.jump({ count = 1, float = true }) end, { desc = "Diagnostic suivant" })
