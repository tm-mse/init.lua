-- Linters (nvim-lint) + installation automatique (mason-tool-installer).
-- Les diagnostics apparaissent à l'ouverture d'un fichier, à la
-- sauvegarde et en sortant du mode insertion.
return {
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      local lint = require("lint")

      -- Terraform/OpenTofu : tflint + `tofu validate` si le binaire est là
      local terraform_linters = { "tflint" }
      if vim.fn.executable("tofu") == 1 then
        terraform_linters[#terraform_linters + 1] = "tofu"
      end

      lint.linters_by_ft = {
        ansible   = { "ansible_lint" },  -- ft « yaml.ansible » (config/filetype.lua)
        terraform = terraform_linters,   -- .tf et .tofu
        python    = { "ruff" },
        lua       = { "selene" },
        go        = { "golangcilint" },  -- actif seulement avec la toolchain Go
      }

      vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost", "InsertLeave" }, {
        group = vim.api.nvim_create_augroup("user-lint", { clear = true }),
        callback = function()
          -- uniquement pour les vrais fichiers (pas les buffers flottants, etc.)
          if vim.bo.buftype ~= "" then
            return
          end
          require("lint").try_lint(nil, {
            filter = function(linter)
              -- `tofu validate` exige un module initialisé (.terraform/) :
              -- sinon il râle ; dans ce cas tflint suffit.
              if linter.name == "tofu" then
                local dir = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(0), ":p:h")
                return vim.fn.isdirectory(dir .. "/.terraform") == 1
              end
              return true
            end,
          })
        end,
        desc = "Lance les linters (nvim-lint)",
      })
    end,
  },

  -- Installe automatiquement les linters via Mason
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "mason-org/mason.nvim" },
    opts = function()
      local tools = {
        "ansible-lint",
        "tflint",
        "ruff",
        "selene",
      }
      -- golangci-lint nécessite la toolchain Go (cf. gopls dans plugins/lsp.lua)
      if vim.fn.executable("go") == 1 then
        tools[#tools + 1] = "golangci-lint"
      end
      return { ensure_installed = tools }
    end,
  },
}
