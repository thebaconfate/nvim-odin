-- Neovim's Racket ftplugin maps K in Racket buffers to `raco docs`, in normal and in visual
-- mode. Normal-mode K stays: it's the Racket counterpart of LSP hover. The visual-mode one hides
-- the K that moves selected lines (remap.lua), so it's removed. after/ runs after the ftplugin.
pcall(vim.keymap.del, "x", "K", { buffer = true })
