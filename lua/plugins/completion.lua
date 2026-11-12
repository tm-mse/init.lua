-- Auto-complétion (nvim-cmp) branchée sur TOUS les serveurs LSP,
-- + snippets (LuaSnip + collection friendly-snippets, style VSCode).
return {
  {
    "hrsh7th/nvim-cmp",
    event = "InsertEnter",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",       -- source : complétion des serveurs LSP
      "hrsh7th/cmp-buffer",         -- source : mots du buffer courant
      "hrsh7th/cmp-path",           -- source : chemins de fichiers
      "saadparwaiz1/cmp_luasnip",   -- source : snippets
      { "L3MON4D3/LuaSnip", version = "v2.*" },
      "rafamadriz/friendly-snippets",  -- snippets prêts à l'emploi (plein de langages)
    },
    config = function()
      local cmp = require("cmp")
      local luasnip = require("luasnip")

      require("luasnip.loaders.from_vscode").lazy_load()
      luasnip.setup({ history = true })  -- on peut revenir en arrière dans un snippet

      -- Icônes des types de complétion (Nerd Font)
      local kind_icons = {
        Text = "", Method = "󰆧", Function = "󰊕", Constructor = "",
        Field = "󰜽", Variable = "󰀫", Class = "󰠰", Interface = "",
        Module = "", Property = "󰜤", Unit = "󰑭", Value = "󰎠",
        Enum = "󰉹", Keyword = "󰌋", Snippet = "", Color = "󰏘",
        File = "󰈙", Reference = "󰈇", Folder = "󰉋", EnumMember = "󰎕",
        Constant = "󰏁", Struct = "󰙅", Event = "󰑐", Operator = "󰊄",
        TypeParameter = "󰊾",
      }

      cmp.setup({
        snippet = {
          expand = function(args) luasnip.lsp_expand(args.body) end,
        },
        mapping = cmp.mapping.preset.insert({
          ["<C-Space>"] = cmp.mapping.complete(),             -- ouvrir le menu
          ["<C-e>"] = cmp.mapping.abort(),                    -- fermer le menu
          ["<C-b>"] = cmp.mapping.scroll_docs(-4),            -- doc : monter
          ["<C-f>"] = cmp.mapping.scroll_docs(4),             -- doc : descendre
          ["<CR>"] = cmp.mapping.confirm({ select = true }),  -- Entrée : valide
          ["<Tab>"] = cmp.mapping(function(fallback)          -- Tab : navigue / étend le snippet
            if cmp.visible() then
              cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then
              luasnip.expand_or_jump()
            else
              fallback()
            end
          end, { "i", "s" }),
          ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_prev_item()
            elseif luasnip.jumpable(-1) then
              luasnip.jump(-1)
            else
              fallback()
            end
          end, { "i", "s" }),
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp" },   -- complétion de tous les LSP
          { name = "luasnip" },    -- snippets
        }, {
          { name = "buffer" },
          { name = "path" },
        }),
        window = {
          completion = cmp.config.window.bordered(),
          documentation = cmp.config.window.bordered(),
        },
        formatting = {
          format = function(_, item)
            item.kind = (kind_icons[item.kind] or "") .. " " .. item.kind
            return item
          end,
        },
      })
    end,
  },
}
