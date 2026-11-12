-- Fuzzy finder (Telescope)
return {
  {
    "nvim-telescope/telescope.nvim",
    branch = "0.1.x",
    cmd = "Telescope",
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Fuzzy : fichiers" },
      { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Fuzzy : texte (grep)" },
      { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Fuzzy : buffers" },
      { "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Fuzzy : fichiers récents" },
      { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Fuzzy : aide" },
      { "<leader>fd", "<cmd>Telescope diagnostics<cr>", desc = "Fuzzy : diagnostics" },
      { "<leader>fs", "<cmd>Telescope lsp_document_symbols<cr>", desc = "Fuzzy : symboles LSP" },
    },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",  -- icônes dans les résultats
    },
    opts = {
      defaults = {
        prompt_prefix = " ",
        selection_caret = " ",
        sorting_strategy = "ascending",
        layout_config = { prompt_position = "top" },
      },
    },
  },
}
