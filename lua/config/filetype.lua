-- Détections de filetype absentes du runtime Neovim.
-- Sans ça : pas de LSP ni de linter Ansible, et *.tofu sans coloration.

-- OpenTofu : même filetype que Terraform (syntaxe identique ; le LSP
-- tofu_ls et le linter tflint couvrent les deux).
vim.filetype.add({
  extension = {
    tofu = "terraform",
    tofuvars = "terraform-vars",
  },
})

-- Ansible : le LSP ansiblels et le linter ansible_lint attendent le
-- filetype « yaml.ansible », que Neovim ne détecte pas seul.
--   1. fichier dans une arborescence Ansible classique  → yaml.ansible
--   2. sinon, reniflage du contenu (playbook : « - hosts: », …)      → yaml.ansible
--   3. sinon → détection YAML normale (retour nil)
-- NB : pas de « $ » dans la clé — vim.filetype.add ancre le pattern
-- automatiquement (« ^clé$ ») ; un « $ » en trop deviendrait un caractère
-- littéral et le pattern ne matcherait jamais.
vim.filetype.add({
  pattern = {
    [".*%.ya?ml"] = function(path, bufnr)
      local p = "/" .. path  -- pour matcher aussi les chemins relatifs

      -- 1. Dossiers Ansible classiques
      if p:match("/playbooks/") or p:match("/roles/") or p:match("/group_vars/")
        or p:match("/host_vars/") or p:match("/tasks/") or p:match("/handlers/")
        or p:match("/inventory/") or p:match("/requirements%.ya?ml$")
      then
        return "yaml.ansible"
      end

      -- 2. Lecture du début du fichier (buffer si chargé, fichier sinon)
      local lines = {}
      if bufnr and bufnr > 0 and vim.api.nvim_buf_is_loaded(bufnr) then
        lines = vim.api.nvim_buf_get_lines(bufnr, 0, 100, false)
      else
        local f = io.open(path, "r")
        if f then
          for _ = 1, 100 do
            local line = f:read("*l")
            if not line then break end
            lines[#lines + 1] = line
          end
          f:close()
        end
      end

      -- 3. Signatures d'un playbook Ansible
      for _, line in ipairs(lines) do
        if line:match("^%s*-%s*hosts:")
          or line:match("^%s*gather_facts:")
          or line:match("ansible%.builtin")
          or line:match("ansible%.legacy")
        then
          return "yaml.ansible"
        end
      end

      return nil  -- → détection YAML normale
    end,
  },
})
