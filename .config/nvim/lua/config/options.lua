--[[
                               ___
      ___        ___          /__/\
     /__/\      /  /\        |  |::\
     \  \:\    /  /:/        |  |:|:\
      \  \:\  /__/::\      __|__|:|\:\
  ___  \__\:\ \__\/\:\__  /__/::::| \:\
 /__/\ |  |:|    \  \:\/\ \  \:\~~\__\/
 \  \:\|  |:|     \__\::/  \  \:\
  \  \:\__|:|     /__/:/    \  \:\
   \__\::::/      \__\/      \  \:\
       ~~~~                   \__\/
--]]

-- Last Change : 2026-12-09
--  Maintainer : 樊 振剛（ハン シンゴウ）
--        Mail : fantaro@gmail.com
--      Github : https://github.com/fantaro

-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.g.mapleader = ","
vim.g.autoformat = false
vim.g.snacks_animate = false

if vim.g.neovide then
    -- vim.g.neovide_cursor_vfx_mode = "railgun"
    -- vim.g.neovide_cursor_vfx_mode = "torpedo"
    -- vim.g.neovide_cursor_vfx_mode = "pixiedust"
    vim.g.neovide_cursor_vfx_mode = "sonicboom"
    -- vim.g.neovide_cursor_vfx_mode = "ripple"
    -- vim.g.neovide_cursor_vfx_mode = "wireframe"
end

vim.opt.background = "dark"
vim.opt.clipboard = ""
vim.opt.expandtab = false
vim.opt.jumpoptions = "stack"
vim.opt.shiftwidth = 4
vim.opt.spelllang = { "en", "cjk" }
vim.opt.tabstop = 4
vim.opt.virtualedit = "onemore"
vim.opt.wrapscan = false
