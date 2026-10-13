-- if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

-- Customize Treesitter
-- --------------------
-- Treesitter customizations are handled with AstroCore
-- as nvim-treesitter simply provides a download utility for parsers

-- Use the scoop-installed gcc to compile treesitter parsers
-- (tree-sitter CLI defaults to cl.exe, which is not installed here)
local gcc = vim.fn.exepath "gcc"
if gcc == "" then gcc = "C:/Users/User/scoop/apps/gcc/current/bin/gcc.exe" end
if vim.fn.executable(gcc) == 1 then vim.env.CC = gcc end

---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
    treesitter = {
      highlight = true, -- enable/disable treesitter based highlighting
      indent = true, -- enable/disable treesitter based indentation
      auto_install = true, -- enable/disable automatic installation of detected languages
      ensure_installed = {
        "lua",
        "c_sharp",
        "html",
        "css",
        "javascript",
        "typescript",
        "json",
        "tsx",
        -- add more arguments for adding more treesitter parsers
      },
    },
  },
}
