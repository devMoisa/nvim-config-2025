return {
  -- Dashboard de inicialização
  {
    "goolord/alpha-nvim",
    event = "VimEnter",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local alpha = require("alpha")
      local dashboard = require("alpha.themes.dashboard")
      
      -- ASCII art - você pode trocar isso depois!
      dashboard.section.header.val = {
        [[                                                    ]],
        [[]],
        [[]],
[[███████╗███████╗ ██████╗  ██████╗██╗███████╗████████╗██╗   ██╗]],
[[██╔════╝██╔════╝██╔═══██╗██╔════╝██║██╔════╝╚══██╔══╝╚██╗ ██╔╝]],
[[█████╗  ███████╗██║   ██║██║     ██║█████╗     ██║    ╚████╔╝ ]],
[[██╔══╝  ╚════██║██║   ██║██║     ██║██╔══╝     ██║     ╚██╔╝  ]],
[[██║     ███████║╚██████╔╝╚██████╗██║███████╗   ██║      ██║   ]],
[[╚═╝     ╚══════╝ ╚═════╝  ╚═════╝╚═╝╚══════╝   ╚═╝      ╚═╝   ]],
                                                              

        [[                                                    ]],
      }
      
      -- Botões do menu
      dashboard.section.buttons.val = {
        dashboard.button("f", "󰈞  Procurar arquivo", ":Telescope find_files <CR>"),
        dashboard.button("e", "  Novo arquivo", ":ene <BAR> startinsert <CR>"),
        dashboard.button("r", "󰊄  Arquivos recentes", ":Telescope oldfiles <CR>"),
        dashboard.button("g", "󰊢  Procurar texto", ":Telescope live_grep <CR>"),
        dashboard.button("c", "  Configuração", ":e ~/.config/nvim/init.lua <CR>"),
        dashboard.button("l", "󰒲  Lazy", ":Lazy<CR>"),
        dashboard.button("q", "󰅚  Sair", ":qa<CR>"),
      }
      
      -- Footer
      local function footer()
        local stats = require("lazy").stats()
        local ms = (math.floor(stats.startuptime * 100 + 0.5) / 100)
        return "⚡ Neovim carregado em " .. ms .. "ms com " .. stats.count .. " plugins"
      end
      
      dashboard.section.footer.val = footer()
      
      -- Configuração das cores
      dashboard.section.header.opts.hl = "AlphaHeader"
      dashboard.section.buttons.opts.hl = "AlphaButtons"
      dashboard.section.footer.opts.hl = "AlphaFooter"
      
      -- Layout
      dashboard.config.layout = {
        { type = "padding", val = 2 },
        dashboard.section.header,
        { type = "padding", val = 2 },
        dashboard.section.buttons,
        { type = "padding", val = 1 },
        dashboard.section.footer,
      }
      
      -- Carregar tema customizado
      require("config.alpha-theme")
      
      -- Configurar alpha
      alpha.setup(dashboard.config)
      
      -- Atualizar footer após plugins carregarem
      vim.api.nvim_create_autocmd("User", {
        pattern = "LazyVimStarted",
        callback = function()
          local stats = require("lazy").stats()
          local ms = (math.floor(stats.startuptime * 100 + 0.5) / 100)
          dashboard.section.footer.val = "⚡ Neovim carregado em " .. ms .. "ms com " .. stats.count .. " plugins"
          pcall(vim.cmd.AlphaRedraw)
        end,
      })
    end,
  },
  
  -- Linha de status
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("lualine").setup({
        options = {
          theme = "gruvbox",
        },
      })
    end,
  },
  
  -- Indentação visual
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    opts = {},
  },
  
  -- Git signs
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      signs = {
        add = { text = "+" },
        change = { text = "~" },
        delete = { text = "_" },
        topdelete = { text = "‾" },
        changedelete = { text = "~" },
      },
    },
  },
  
  -- Comentários
  {
    "numToStr/Comment.nvim",
    opts = {
      toggler = {
        line = "<leader>/",
        block = "<leader>?",
      },
      opleader = {
        line = "<leader>/",
        block = "<leader>?",
      },
    },
  },
  
  -- Autopairs
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = true,
  },
  
  -- Which-key
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    init = function()
      vim.o.timeout = true
      vim.o.timeoutlen = 300
    end,
    opts = {},
  },
}
