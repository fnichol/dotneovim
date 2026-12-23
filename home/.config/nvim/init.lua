-- Set <space> as the leader key
-- See `:help mapleader`
--  NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = true

-- [[ Setting options ]]
require("my.options")

-- [[ Basic Keymaps ]]
require("my.keymaps")

-- NOTE: some plugins still call the deprecated `vim.F.if_nil`, so point it at
-- its replacement. Remove once `:checkhealth vim.deprecated` is clean without
-- this.
--
-- As of 2026-12-23 the following plugins make calls to `if_nil`:
-- - telescope.nvim (fixed on main but pending a tagged release greater than 0.2.1)
-- - plenary.nvim (due to be archived in Q2 2026 which is dependent upon by several plugins)
-- - bufferline.nvim (no upstream fix yet)
if vim.nonnil then
  vim.F.if_nil = vim.nonnil
end

-- [[ Install `lazy.nvim` plugin manager, configure, and install plugins ]]
require("my.lazy")

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
