-- LSP : installation automatique des serveurs via Mason, puis activation
-- (mason-lspconfig appelle vim.lsp.enable pour chaque serveur installé).
-- Les réglages fins (lua_ls, ansiblels…) sont dans lua/config/lsp.lua.
return {
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      { "mason-org/mason.nvim", opts = {} },
      "neovim/nvim-lspconfig",
    },
    opts = function()
      local servers = {
        "lua_ls",    -- Lua
        "pyright",   -- Python
        "marksman",  -- Markdown
        "tofu_ls",   -- Terraform + OpenTofu (un seul serveur pour .tf et .tofu)
        "ansiblels", -- Ansible (playbooks, roles…)
      }
      -- gopls est compilé par Mason avec la toolchain Go : on ne l'installe
      -- que si `go` est présent. Dès que Go sera installé sur la machine,
      -- gopls s'installera tout seul au lancement suivant.
      if vim.fn.executable("go") == 1 then
        servers[#servers + 1] = "gopls"
      end
      return {
        ensure_installed = servers,
        -- ruff et tflint existent aussi comme serveurs LSP : on les garde
        -- uniquement en linters nvim-lint, sinon diagnostics en double.
        automatic_enable = { exclude = { "ruff", "tflint" } },
      }
    end,
  },
}
