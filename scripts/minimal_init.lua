-- Minimal init for testing tiny-mkpath.nvim
vim.opt.rtp:prepend(".")
vim.opt.rtp:prepend("deps/mini.nvim")
vim.cmd("runtime plugin/tiny-mkpath.lua")
