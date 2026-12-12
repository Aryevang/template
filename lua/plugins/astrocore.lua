-- if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

-- AstroCore provides a central place to modify mappings, vim options, autocommands, and more!
-- Configuration documentation can be found with `:h astrocore`
-- NOTE: We highly recommend setting up the Lua Language Server (`:LspInstall lua_ls`)
--       as this provides autocomplete and documentation while editing

---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
    -- Configure core features of AstroNvim
    features = {
      large_buf = { size = 1024 * 256, lines = 10000 }, -- set global limits for large files for disabling features like treesitter
      autopairs = true, -- enable autopairs at start
      cmp = true, -- enable completion at start
      diagnostics = { virtual_text = true, virtual_lines = false }, -- diagnostic settings on startup
      highlighturl = true, -- highlight URLs at start
      notifications = true, -- enable notifications at start
    },
    -- Diagnostics configuration (for vim.diagnostics.config({...})) when diagnostics are on
    diagnostics = {
      virtual_text = true,
      underline = true,
    },
    -- passed to `vim.filetype.add`
    filetypes = {
      -- see `:h vim.filetype.add` for usage
      extension = {
        foo = "fooscript",
      },
      filename = {
        [".foorc"] = "fooscript",
      },
      pattern = {
        [".*/etc/foo/.*"] = "fooscript",
      },
    },
    -- vim options can be configured here
    options = {
      opt = { -- vim.opt.<key>
        relativenumber = true, -- sets vim.opt.relativenumber
        number = true, -- sets vim.opt.number
        spell = false, -- sets vim.opt.spell
        signcolumn = "yes", -- sets vim.opt.signcolumn to yes
        wrap = false, -- sets vim.opt.wrap
        scrolloff = 14,
        tabstop = 4,
        shortmess = { I = false }, -- restore the vanilla Neovim intro screen on startup
        -- nvim 0.13+: diffopt no longer accepts mixed list+keyed tables; use string form
        diffopt = "internal,filler,closeoff,algorithm:histogram,indent-heuristic,inline:char,linematch:40",
      },
      g = { -- vim.g.<key>
        -- configure global vim variables (vim.g)
        -- NOTE: `mapleader` and `maplocalleader` must be set in the AstroNvim opts or before `lazy.setup`
        -- This can be found in the `lua/lazy_setup.lua` file
      },
    },
    -- Mappings can be configured through AstroCore as well.
    -- NOTE: keycodes follow the casing in the vimdocs. For example, `<Leader>` must be capitalized
    mappings = {
      -- first key is the mode
      n = {
        -- second key is the lefthand side of the map

        -- navigate buffer tabs
        -- ["<C-p>"] = {
        --   "<CMD>lua require('telescope.builtin').find_files(require('telescope.themes').get_dropdown{previewer = false})<CR>",
        -- },
        -- ["<C-f>"] = { "<CMD>Telescope live_grep theme=ivy<CR>" },
        ["<C-n>"] = { "<CMD>Neotree toggle<CR>" },
        ["<Tab>"] = { function() require("astrocore.buffer").nav(vim.v.count1) end, desc = "Next buffer" },
        ["<S-Tab>"] = { function() require("astrocore.buffer").nav(-vim.v.count1) end, desc = "Previous buffer" },
        ["<C-p>"] = {
          function()
            require("snacks.picker").files {
              layout = {
                preset = "vscode",
                ---@diagnostic disable-next-line: assign-type-mismatch
                preview = false,
                position = "center",
                -- width = 0.6, -- 60% of the editor width
                -- height = 0.3, -- approximately 15 items
                row = 0.5, -- center vertically
                col = 0.5, -- center horizontally
              },
              exclude = { "node_modules" , "obj", "bin" },
            }
          end,
          desc = "Find Files",
        },
        ["<C-f>"] = {
          function()
            require("snacks.picker").grep {
              layout = {
                preset = "ivy",
              },
              exclude = { "node_modules" , "obj", "bin" },
            }
          end,
          desc = "Live Grep",
        },
        -- },
        -- mappings seen under group name "Buffer"
        ["<Leader>bd"] = {
          function()
            require("astroui.status.heirline").buffer_picker(
              function(bufnr) require("astrocore.buffer").close(bufnr) end
            )
          end,
          desc = "Close buffer from tabline",
        },
        ["<C-\\>"] = {
          function()
            require("toggleterm").setup {
              open_mapping = [[<c-\>]],
              direction = "float",
              float_opts = {
                border = "curved",
                winblend = 5,
              },
              shell = "nu",
            }
          end,
        },

        -- tables with just a `desc` key will be registered with which-key if it's installed
        -- this is useful for naming menus
        -- ["<Leader>b"] = { desc = "Buffers" },

        -- setting a mapping to false will disable it
        -- ["<C-S>"] = false,
      },
      t = {
        -- NOTE: setting a mapping to false will disable it
        -- ["<esc>"] = false,
        -- ["<C-v"] = false
      },
    },
  },
}
