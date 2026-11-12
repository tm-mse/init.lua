-- Thème Kanagawa — la variante classique (« wave », celle par défaut)
return {
  {
    "rebelot/kanagawa.nvim",
    lazy = false,     -- chargé immédiatement au démarrage
    priority = 1000,  -- …avant tous les autres plugins
    opts = {
      theme = "wave",                    -- « kanagawa classique »
      commentStyle = { italic = true },
      keywordStyle = { italic = true },
    },
    config = function(_, opts)
      require("kanagawa").setup(opts)
      vim.cmd.colorscheme("kanagawa")
    end,
  },
}
