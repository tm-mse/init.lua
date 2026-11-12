-- Configuration LSP — API native Neovim ≥ 0.11 (vim.lsp.config / vim.lsp.enable).
-- Les serveurs sont installés par Mason (lua/plugins/lsp.lua) et activés
-- automatiquement par mason-lspconfig ; les réglages ci-dessous sont
-- fusionnés avec les configs par défaut de nvim-lspconfig.

-- ── Réglages par serveur ───────────────────────────────────────
vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      diagnostics = { globals = { "vim" } },  -- « vim » est global dans une config Neovim
      workspace = { checkThirdParty = false },
    },
  },
})

-- marksman (Markdown) : le binaire Mason (.NET) quitte immédiatement si
-- libicu manque sur le système ; le mode « globalisation invariante » de
-- .NET (DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1) contourne ce problème.
vim.lsp.config("marksman", {
  cmd = { "env", "DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1", "marksman", "server" },
})

-- ansiblels a besoin des binaires ansible (ansible-config dump…) pour
-- indexer les modules : on réutilise le venv Mason d'ansible-lint, qui
-- embarque ansible-core — inutile d'installer Ansible sur le système.
local ansible_settings = {
  -- ansible-lint est déjà lancé par nvim-lint (lua/plugins/linting.lua) :
  -- on désactive la validation côté LSP pour éviter les doublons.
  validation = { enabled = false },
}
local ansible_venv = vim.fn.stdpath("data") .. "/mason/packages/ansible-lint/venv/bin"
if vim.fn.executable(ansible_venv .. "/ansible") == 1 then
  ansible_settings.ansible = { path = ansible_venv .. "/ansible" }
  ansible_settings.python = { interpreterPath = ansible_venv .. "/python" }
end
vim.lsp.config("ansiblels", {
  settings = { ansible = ansible_settings },
  root_markers = { ".git", "ansible.cfg", ".ansible-lint", "roles", "group_vars" },
})

-- ── Rendu des diagnostics (LSP + linters) ──────────────────────
vim.diagnostic.config({
  virtual_text = { spacing = 2, prefix = "●" },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "",
      [vim.diagnostic.severity.WARN]  = "",
      [vim.diagnostic.severity.INFO]  = "",
      [vim.diagnostic.severity.HINT]  = "󰌵",
    },
  },
  underline = true,
  severity_sort = true,
  float = { border = "rounded", source = "if_many" },
})

-- ── Keymaps actifs dans chaque buffer attaché à un LSP ─────────
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("user-lsp", { clear = true }),
  callback = function(event)
    local function map(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = event.buf, desc = "LSP: " .. desc })
    end

    map("n", "gd", vim.lsp.buf.definition, "Aller à la définition")
    map("n", "gD", vim.lsp.buf.declaration, "Aller à la déclaration")
    map("n", "gi", vim.lsp.buf.implementation, "Implémentations")
    map("n", "gr", vim.lsp.buf.references, "Références")
    map("n", "K", vim.lsp.buf.hover, "Documentation (hover)")
    map("n", "<leader>lr", vim.lsp.buf.rename, "Renommer le symbole")
    map("n", "<leader>la", vim.lsp.buf.code_action, "Action de code")
    map("n", "<leader>lf", function() vim.lsp.buf.format({ async = true }) end, "Formater le buffer")
    map("n", "<leader>ls", "<cmd>Telescope lsp_document_symbols<cr>", "Symboles du document")
    map({ "n", "i" }, "<C-k>", vim.lsp.buf.signature_help, "Signature de la fonction")
  end,
})
