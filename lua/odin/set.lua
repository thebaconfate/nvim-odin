vim.o.number = true
vim.o.relativenumber = true

vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.softtabstop = 4
vim.o.expandtab = true
vim.o.autoindent = true
vim.o.smartindent = true
vim.o.wrap = true

vim.o.swapfile = false
vim.o.backup = false
vim.o.undofile = true

vim.o.hlsearch = false
vim.o.incsearch = true
vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.winborder = "single"

vim.o.scrolloff = 8
vim.o.signcolumn = "yes"

vim.o.updatetime = 50
vim.o.colorcolumn = "80"

vim.o.foldmethod = "expr"
vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.o.foldlevelstart = 99
vim.o.foldenable = true

vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("odin_prose_textwidth", { clear = true }),
    pattern = { "markdown", "tex", "plaintex", "text" },
    callback = function()
        vim.opt_local.textwidth = 80
    end,
    desc = "Hard-wrap prose filetypes at 80 columns",
})

vim.o.title = true
vim.o.titlestring = "nvim"
vim.api.nvim_create_autocmd({ "BufEnter", "WinEnter", "TabEnter", "TermOpen" }, {
    group = vim.api.nvim_create_augroup("odin_title", { clear = true }),
    callback = function()
        local claude = vim.bo.buftype == "terminal"
            and vim.api.nvim_buf_get_name(0):match("^term://.*//%d+:claude") ~= nil
        vim.o.titlestring = claude and "claude" or "nvim"
    end,
    desc = "Title the terminal claude while a Claude Code terminal is focused",
})

vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
    group = vim.api.nvim_create_augroup("odin_autoread", { clear = true }),
    callback = function()
        if vim.fn.mode() ~= "c" then
            vim.cmd("checktime")
        end
    end,
    desc = "Reload files changed on disk",
})

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
