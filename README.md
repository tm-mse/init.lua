# Config Neovim — shodops

Config modulaire basée sur [lazy.nvim](https://github.com/folke/lazy.nvim), avec le thème
**Kanagawa** (variante classique « wave »), les numéros relatifs, un explorateur de fichiers
avec icônes, un fuzzy finder, les LSP Ansible / Go / Lua / Markdown / Python / Terraform-OpenTofu,
les linters correspondants et l'auto-complétion + snippets.

## Prérequis

- **Neovim ≥ 0.11** (testé avec 0.12)
- **git**
- **une police Nerd Font** installée dans le terminal (pour les icônes)
- `node`/`npm` (pyright, ansible-language-server), `python3`/`pip` (ansible-lint, ruff, selene)
- `rg` (ripgrep) pour la recherche Telescope
- **Go** : gopls et golangci-lint s'installent automatiquement *dès que* la toolchain Go est
  présente sur la machine (pas d'erreur tant qu'elle manque)

Au **premier lancement**, tout s'installe tout seul : les plugins (lazy.nvim), puis les
serveurs LSP et les linters (Mason). Laisser tourner Neovim une à deux minutes.

## Architecture

```
~/.config/nvim/
├── init.lua               -- bootstrap lazy.nvim + chargement des modules
├── lua/
│   ├── config/
│   │   ├── options.lua    -- rnu, autoread, indentation, …
│   │   ├── keymaps.lua    -- leader <espace>, fenêtres, diagnostics
│   │   ├── filetype.lua   -- détection Ansible (yaml.ansible) + *.tofu
│   │   ├── lsp.lua        -- réglages LSP, rendu diagnostics, keymaps LSP
│   │   └── autocmds.lua   -- refresh fichiers, yank, position curseur
│   └── plugins/
│       ├── kanagawa.lua   -- thème
│       ├── which-key.lua  -- aide-mémoire des keymaps
│       ├── neo-tree.lua   -- explorateur de fichiers
│       ├── telescope.lua  -- fuzzy finder
│       ├── lsp.lua        -- Mason : installation des serveurs LSP
│       ├── linting.lua    -- nvim-lint + mason-tool-installer
│       └── completion.lua -- nvim-cmp + LuaSnip + friendly-snippets
└── README.md
```

## Keymaps principaux

| Touche             | Action                                        |
|--------------------|-----------------------------------------------|
| `<leader>` (espace) puis pause | which-key : liste des keymaps     |
| `<leader>e` / `<leader>o` | explorateur : ouvrir / révéler le fichier courant |
| `<leader>ff`       | fuzzy : fichiers                              |
| `<leader>fg`       | fuzzy : texte (grep)                          |
| `<leader>fb`       | fuzzy : buffers                               |
| `<leader>fr`       | fuzzy : fichiers récents                      |
| `<leader>fd`       | fuzzy : diagnostics                           |
| `<leader>fs`       | fuzzy : symboles LSP du document              |
| `gd` `gD` `gi` `gr`| définition / déclaration / implémentation / références |
| `K`                | documentation (hover)                         |
| `<leader>lr`       | renommer le symbole                           |
| `<leader>la`       | action de code                                |
| `<leader>lf`       | formater le buffer                            |
| `<C-k>`            | signature de fonction (normal + insertion)    |
| `gl` / `[d` / `]d` | diagnostic : détails / précédent / suivant    |
| `<C-Space>`        | ouvrir le menu de complétion                  |
| `<Tab>` / `<S-Tab>`| naviguer dans le menu / se déplacer dans un snippet |
| `<CR>`             | valider la suggestion (étend les snippets)    |
| `<C-h/j/k/l>`      | navigation entre fenêtres                     |
| `<leader>w` / `<leader>q` | sauvegarder / quitter                 |

Dans l'explorateur neo-tree : `R` = refresh manuel (sinon refresh auto via
`use_libuv_file_watcher`), `?` = aide, `H` = afficher/masquer les fichiers cachés.

## LSP (Mason)

| Serveur         | Langage                  |
|-----------------|--------------------------|
| `ansiblels`     | Ansible                  |
| `gopls`         | Go                       |
| `lua_ls`        | Lua                      |
| `marksman`      | Markdown                 |
| `pyright`       | Python                   |
| `tofu_ls`       | Terraform **et** OpenTofu (`.tf`, `.tofu`) |

## Linters (nvim-lint + Mason)

| Langage / ft          | Linter(s)                     |
|-----------------------|-------------------------------|
| Ansible (`yaml.ansible`) | `ansible-lint`             |
| Terraform / OpenTofu  | `tflint` + `tofu validate` (lancé seulement si le module est initialisé : `.terraform/`) |
| Go                    | `golangci-lint`               |
| Python                | `ruff`                        |
| Lua                   | `selene`                      |

Les diagnostics apparaissent à l'ouverture d'un fichier, à la sauvegarde et
en sortant du mode insertion.

## Rafraîchissement des fichiers

- `autoread` + autocommandes (`FocusGained`, `BufEnter`, `CursorHold`) → un fichier
  modifié en dehors de Neovim est rechargé automatiquement (avec notification).
- neo-tree se rafraîchit tout seul (watcher fs) ; `R` dans l'arbre force le refresh.

## Notes

- **Ansible** : le filetype `yaml.ansible` est détecté pour les arborescences classiques
  (`playbooks/`, `roles/`, `group_vars/`, `host_vars/`, `tasks/`, `handlers/`, `inventory/`,
  `requirements.yml`) **et** par le contenu des `.yml` à la racine (playbooks avec `- hosts:`).
  Forcer manuellement au besoin : `:setf yaml.ansible`.
  Le serveur `ansiblels` réutilise les binaires **ansible-core du venv Mason d'ansible-lint**
  (pas besoin d'Ansible installé sur le système).
- **marksman** (Markdown) est lancé en mode .NET « globalisation invariante »
  (`DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1`) pour tourner sans libicu sur les distros
  qui ne l'embarquent pas.
- **ruff** et **tflint** existent aussi comme serveurs LSP : ils sont volontairement
  exclus (`automatic_enable.exclude`) pour éviter des diagnostics en double avec nvim-lint.
- **OpenTofu** : `*.tofu` est mappé sur le filetype `terraform` (syntaxe identique), le LSP
  `tofu_ls` et `tflint` couvrent les deux. Les diagnostics de validation de `tofu_ls`
  n'apparaissent que sur un module initialisé (`tofu init`).
- Outils installés dans `~/.local/share/nvim/mason/` (commandes `:Mason`, `:LspInfo`,
  `:Lazy`, `:checkhealth` pour diagnostiquer).
