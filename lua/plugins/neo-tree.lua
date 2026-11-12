-- Explorateur de fichiers (neo-tree) : icônes Nerd Font, suivi du fichier
-- actif, rafraîchissement automatique de l'arborescence (et R pour forcer).
return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    cmd = "Neotree",
    keys = {
      { "<leader>e", "<cmd>Neotree toggle reveal<cr>", desc = "Explorateur de fichiers" },
      { "<leader>o", "<cmd>Neotree focus reveal<cr>", desc = "Explorateur : fichier courant" },
    },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons",  -- icônes des fichiers (Nerd Font requise)
    },
    opts = {
      close_if_last_window = true,
      window = {
        width = 32,
        mappings = {
          ["R"] = "refresh",  -- refresh manuel (l'arbre se rafraîchit aussi tout seul)
        },
      },
      filesystem = {
        follow_current_file = { enabled = true },  -- l'arbre suit le fichier actif
        use_libuv_file_watcher = true,             -- refresh automatique (événements fs)
        filtered_items = {
          hide_dotfiles = false,                   -- fichiers cachés visibles…
          never_show = { ".git" },                 -- …sauf .git
        },
      },
    },
  },
}
