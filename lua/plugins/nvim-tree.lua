return {
  "nvim-tree/nvim-tree.lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    local nvimtree = require("nvim-tree")

    vim.g.loaded_netrw = 1
    vim.g.loaded_netrwPlugin = 1

    vim.opt.termguicolors = true

    nvimtree.setup({
      view = {
        width = 35,
        relativenumber = true,
        adaptive_size = false,
      },
      renderer = {
        indent_markers = {
          enable = true,
        },
        icons = {
          glyphs = {
            folder = {
              arrow_closed = "▶",
              arrow_open = "▼",
            },
          },
        },
      },
      actions = {
        open_file = {
          window_picker = {
            enable = false,
          },
        },
      },
      filters = {
        custom = { ".DS_Store" },
      },
      git = {
        ignore = false,
      },
      -- Configurações para melhorar performance
      filesystem_watchers = {
        enable = true,
        debounce_delay = 50, -- Reduz delay de atualização
      },
      update_focused_file = {
        enable = true,
        update_root = false,
        ignore_list = {},
      },
      on_attach = function(bufnr)
        local api = require('nvim-tree.api')
        
        local function opts(desc)
          return { desc = 'nvim-tree: ' .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
        end
        
        -- Default mappings
        api.config.mappings.default_on_attach(bufnr)
        
        -- Custom mappings
        vim.keymap.set('n', 'l', function()
          local node = api.tree.get_node_under_cursor()
          if node.type == 'directory' then
            api.node.open.edit()
          else
            api.node.open.edit()
          end
        end, opts('Open'))
        
        vim.keymap.set('n', 'h', function()
          local node = api.tree.get_node_under_cursor()
          if node.type == 'directory' and node.open then
            api.node.open.edit()
          else
            api.node.navigate.parent_close()
          end
        end, opts('Close'))
      end,
    })

    local keymap = vim.keymap
    keymap.set("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle file explorer" })
    keymap.set("n", "<leader>ef", "<cmd>NvimTreeFindFileToggle<CR>", { desc = "Toggle file explorer on current file" })
    keymap.set("n", "<leader>ec", "<cmd>NvimTreeCollapse<CR>", { desc = "Collapse file explorer" })
    keymap.set("n", "<leader>er", "<cmd>NvimTreeRefresh<CR>", { desc = "Refresh file explorer" })
  end,
}