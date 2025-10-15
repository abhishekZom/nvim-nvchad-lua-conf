return {
  {
    "mg979/vim-visual-multi",
    init = function ()
      vim.g.VM_default_mappings = 0
      vim.g.VM_maps = {
        ['Find Under'] = ''
      }
      vim.g.VM_add_cursor_at_pos_no_mappings = 1
    end
  },
  {
    "folke/zen-mode.nvim",
    opts = {
      -- your configuration comes here
      -- or leave it empty to use the default settings
      -- refer to the configuration section below
    },
    lazy=false,
  },
  {
    "rlane/pounce.nvim",
    config = function()
      -- Setting up pounce with custom keys
      require("pounce").setup({
        accept_keys = "NTESIROAGJKDFVBYMCXWPQZ",
        accept_best_key = "<enter>",  -- Key to accept the best match
        multi_window = true,          -- Enable multi-window pouncing
        debug = false,                -- Disable debug output
      })

      -- Bind :Pounce to <leader>p
      vim.api.nvim_set_keymap('n', '<leader>p', ':Pounce<CR>', { noremap = true, silent = true })
    end,
    lazy=false,
  },
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },
  -- tpope plugins 
  {
    "tpope/vim-surround", {}
  },
  {
    "tpope/vim-fugitive",
    event = "VeryLazy",
    dependencies = {
      "tpope/vim-rhubarb",
      "tpope/vim-obsession",
      "tpope/vim-unimpaired",
    },
  },
  {
    "tpope/vim-dadbod",
    cmd = {
      'DBUI',
      'DBUIToggle',
      'DBUIAddConnection'
    }
  },
  -- neogit
  {
    "nvim-lua/plenary.nvim",
    lazy = false,  -- Make sure plenary is loaded before neogit
  },
  {
    "NeogitOrg/neogit",
    dependencies = {
      "nvim-lua/plenary.nvim",         -- required
      "sindrets/diffview.nvim",        -- optional, Diffview integration
      "nvim-telescope/telescope.nvim", -- optional, Telescope integration
    },
    config = function()
      -- Set up Neogit with optional integrations
      require("neogit").setup({
        integrations = {
          diffview = true,      -- Enable Diffview integration (optional)
          telescope = true,     -- Enable Telescope integration (optional)
        },
        -- You can add more configuration options here as needed
      })
    end,
    lazy=false,
  },
  -- lewis plugins
  {
    "lewis6991/gitsigns.nvim",
    config = function()
      require("gitsigns").setup({
        signs = {
          add = { text = "+" },
          change = { text = "|" },
          delete = { text = "-" },
          topdelete = { text = "_" },
          changedelete = { text = "=" },
        },
        signs_staged = {
          add = { text = "+" },
          change = { text = "|" },
          delete = { text = "-" },
          topdelete = { text = "_" },
          changedelete = { text = "=" },
        },
        current_line_blame = false, -- Show blame for the current line
        numhl = true,               -- Highlight changed line numbers
        linehl = false,              -- Highlight entire changed lines,

        on_attach = function(bufnr)
          local gitsigns = require('gitsigns')

          local function map(mode, l, r, opts)
            opts = opts or {}
            opts.buffer = bufnr
            vim.keymap.set(mode, l, r, opts)
          end

          -- Navigation
          map('n', ']c', function()
            if vim.wo.diff then
              vim.cmd.normal({']c', bang = true})
            else
              gitsigns.nav_hunk('next')
            end
          end)

          map('n', '[c', function()
            if vim.wo.diff then
              vim.cmd.normal({'[c', bang = true})
            else
              gitsigns.nav_hunk('prev')
            end
          end)

          -- Actions
          map('n', '<leader>hs', gitsigns.stage_hunk)
          map('n', '<leader>hr', gitsigns.reset_hunk)
          map('v', '<leader>hs', function() gitsigns.stage_hunk {vim.fn.line('.'), vim.fn.line('v')} end)
          map('v', '<leader>hr', function() gitsigns.reset_hunk {vim.fn.line('.'), vim.fn.line('v')} end)
          map('n', '<leader>hS', gitsigns.stage_buffer)
          map('n', '<leader>hu', gitsigns.undo_stage_hunk)
          map('n', '<leader>hR', gitsigns.reset_buffer)
          map('n', '<leader>hp', gitsigns.preview_hunk)
          map('n', '<leader>hb', function() gitsigns.blame_line{full=true} end)
          map('n', '<leader>tb', gitsigns.toggle_current_line_blame)
          map('n', '<leader>hd', gitsigns.diffthis)
          map('n', '<leader>hD', function() gitsigns.diffthis('~') end)
          map('n', '<leader>td', gitsigns.toggle_deleted)

          -- Text object
          map({'o', 'x'}, 'ih', ':<C-U>Gitsigns select_hunk<CR>')
        end
      })
    end,
  },
-- kristijanhusak Plugins
  {
    'kristijanhusak/vim-dadbod-ui',
    dependencies = {
      { 'tpope/vim-dadbod', lazy = true },
      { 'kristijanhusak/vim-dadbod-completion', ft = { 'sql', 'mysql', 'plsql' }, lazy = true },
    },
    cmd = {
      'DBUI',
      'DBUIToggle',
      'DBUIAddConnection',
      'DBUIFindBuffer',
    },
    init = function()
      -- Your DBUI configuration
      vim.g.db_ui_use_nerd_fonts = 1
      vim.g.db_ui_auto_connect_on_open = 1
      vim.g.db_ui_enable_autocomplete = 1
      vim.g.db_ui_auto_reconnect = 1

      -- ui settings
      vim.g.db_ui_show_connections = 1
      vim.g.db_ui_show_status_bar = 1
      vim.g.db_ui_results_max_height = 40
      vim.g.db_ui_results_max_width = 100
      vim.g.db_ui_winwidth = 40

      vim.api.nvim_create_autocmd('User', {
        pattern = 'DBUIOpened',  -- Trigger after DBUI opens
        callback = function()
          vim.g.db_ui_results_max_height = 40
          vim.g.db_ui_results_max_width = 100
          vim.g.db_ui_winwidth = 40
          vim.g.db_ui_result_window_split = 'vertical'  -- Or 'horizontal'
        end,
      })
    end,
  },
  {
    'kristijanhusak/vim-dadbod-completion',
    ft = { 'sql', 'mysql', 'plsql'},
    cmd = {
      'DBUI',
      'DBUIToggle',
      'DBUIAddConnection'
    },
  },
  -- These are some examples, uncomment them if you want to see them work!
  {
    'yuratomo/w3m.vim',
    event = 'VeryLazy',
  },
  { 'echasnovski/mini.nvim',
    version = '*',
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-treesitter/nvim-treesitter-textobjects",
    },
    config = function ()
      require('mini.ai').setup({})
    end,
    lazy=false,
  },
  {
"neovim/nvim-lspconfig",
  config = function()
    require("nvchad.configs.lspconfig").defaults()
    local custom_on_attach = function(client, bufnr)
      local on_attach = require("nvchad.configs.lspconfig").on_attach
      on_attach(client, bufnr)
      local border = "rounded"
      -- vim.lsp.buf.hover()
      vim.lsp.handlers["textDocument/hover"] = vim.lsp.with(vim.lsp.handlers.hover, { border = border })
      -- vim.lsp.buf.signature_help()
      vim.lsp.handlers["textDocument/signatureHelp"] = vim.lsp.with(vim.lsp.handlers.signature_help, { border = border })
      local map = vim.keymap.set
      map("n", "<leader>gt", vim.lsp.buf.type_definition, { desc = "LSP Go to type definition" })
    end
    local lspconfig = require "lspconfig"
    local on_init = require("nvchad.configs.lspconfig").on_init
    local capabilities = require("nvchad.configs.lspconfig").capabilities
    local on_attach = custom_on_attach
    local servers = {
      "astro",
      "bashls",
      "clangd",
      -- "css_variables",
      "cssls",
      "eslint",
      "html",
      "hls",
      "gopls",
      "jsonls",
      "marksman",
      "ocamllsp",
      "pyright",
      "somesass_ls",
      "tailwindcss",
      "taplo",
      "yamlls",
      "zls",
      "svelte",
      "ts_ls",
      "emmet_ls",
      "ccls",
      "gopls",
      "dockerls",
      "rust_analyzer",
      "phpactor"
    }
      vim.diagnostic.config({
        virtual_text = false
      })
      -- Show line diagnostics automatically in hover window
      vim.o.updatetime = 250
      vim.cmd [[autocmd CursorHold,CursorHoldI * lua vim.diagnostic.open_float(nil, {focus=false})]]
      for _, lsp in ipairs(servers) do
      lspconfig[lsp].setup {
        on_attach = on_attach,
        on_init = on_init,
        capabilities = capabilities,
      }
    end
    lspconfig.ruff.setup {
      on_attach = function(client, bufnr)
        on_attach(client, bufnr)
        -- Disable hover in favour of Pyright
        client.server_capabilities.hoverProvider = false
      end,
      on_init = on_init,
      capabilities = capabilities,
    }
    lspconfig.lua_ls.setup {
      on_attach = on_attach,
      capabilities = capabilities,
      on_init = on_init,
      settings = {
        Lua = {
          hint = { enable = true },
          telemetry = { enable = false },
          diagnostics = { globals = { "bit", "vim", "it", "describe", "before_each", "after_each" } },
          --[[ runtime = {
            version = "LuaJIT",
            path = vim.split(package.path, ";"),
          }, ]]
          -- NOTE: workspace libraries are set during lazy bootstrapping via lazydev
        },
      },
    }
    local border = "rounded"
    -- :LspInfo
    local win = require "lspconfig.ui.windows"
    win.default_options = { border = border }
    -- vim.diagnostic.open_float()
    vim.diagnostic.config { virtual_text = false, float = { border = border } }
  end,
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
        ensure_installed = {
        -- defaults 
        "vim",
        "lua",
        -- web dev 
        "html",
        "css",
        "javascript",
        "typescript",
        "tsx",
        "json",
        -- "vue", "svelte",
        -- midleve
        "php",
       -- low level
        "c",
        "cpp",
        "zig",
        "go",
        "rust",
        "elixir",
        "graphql",
        "sql",
      },
    },
  },
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    lazy=false,
  },
}
