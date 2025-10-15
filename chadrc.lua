-- This file needs to have same structure as nvconfig.lua 
-- https://github.com/NvChad/ui/blob/v2.5/lua/nvconfig.lua
--@class ChadrcConfig
local M = {}
M.ui = {
  telescope = { style = "bordered" },
}
M.term = {
  float = {
    relative = "relative",
    border = "rounded",
    height = 0.5,
    width = 0.5,
    col = 0.25,
    row = 0.2,
  },
}
M.base46 = {
  theme = "rosepine",
  integrations = {
    "cmp",
    "dap",
    "hop",
    "lsp",
    "todo",
    "mason",
    "neogit",
    "notify",
    "nvimtree",
    "whichkey",
    "devicons",
    "blankline",
    "rainbowdelimiters",
    "semantic_tokens",
    "codeactionmenu",
  },
}
return M
