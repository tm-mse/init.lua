-- Options générales
local opt = vim.opt

-- ── Interface ──────────────────────────────────────────────────
opt.termguicolors = true     -- vraies couleurs 24 bits (requis par kanagawa)
opt.number = true            -- numéro absolu sur la ligne du curseur
opt.relativenumber = true    -- numéros relatifs ailleurs (rnu)
opt.cursorline = true        -- surligne la ligne du curseur
opt.signcolumn = "yes"       -- colonne LSP/lint toujours visible (pas de « saut »)
opt.mouse = "a"              -- souris activée
opt.laststatus = 3           -- une seule barre de statut, globale
opt.pumheight = 10           -- nb max de lignes du menu de complétion

-- ── Indentation ────────────────────────────────────────────────
opt.expandtab = true         -- espaces au lieu de tabulations
opt.tabstop = 2              -- largeur d'une tabulation
opt.shiftwidth = 2           -- largeur d'une indentation
opt.softtabstop = 2
opt.smartindent = true

-- ── Recherche ──────────────────────────────────────────────────
opt.ignorecase = true        -- insensible à la casse…
opt.smartcase = true         -- …sauf si la recherche contient une majuscule

-- ── Rafraîchissement des fichiers ──────────────────────────────
opt.autoread = true          -- recharge les fichiers modifiés en dehors de Neovim
opt.updatetime = 250         -- (ms) cadence de CursorHold → détection des changements

-- ── Divers ─────────────────────────────────────────────────────
opt.undofile = true          -- annulation persistante entre les sessions
opt.splitright = true        -- les splits verticaux s'ouvrent à droite
opt.splitbelow = true        -- les splits horizontaux s'ouvrent en bas
opt.completeopt = { "menu", "menuone", "noselect" }  -- menu de complétion (nvim-cmp)
