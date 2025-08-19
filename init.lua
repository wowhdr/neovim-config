vim.o.number            = true
vim.o.relativenumber    = true
vim.o.signcolumn        = "yes"

vim.o.splitright        = true
vim.o.splitbelow        = true

vim.o.expandtab         = true
vim.o.shiftwidth        = 4     -- when indenting with > or <
vim.o.softtabstop       = 4     -- when pressing TAB in insert mode
vim.o.tabstop           = 4     -- render TAB character ASCII 9

vim.o.winborder         = "rounded"

vim.g.mapleader         = " "

vim.opt.completeopt:append { "noselect" }

vim.keymap.set("n",     "<leader>o",    ":update<CR> :source<CR>")

vim.keymap.set("n",     "<leader>e",    ":Explore<CR>")
vim.keymap.set("n",     "<leader>ve",   ":Vexplore<CR>")
vim.keymap.set("n",     "<leader>he",   ":Hexplore<CR>")

vim.keymap.set("n",     "<tab>",        ":tabnext<CR>")
vim.keymap.set("n",     "<s-tab>",      ":tabprevious<CR>")
vim.keymap.set("n",     "<leader>te",   ":tabedit | Explore<CR>")
vim.keymap.set("n",     "<leader>tt",   ":tabedit | terminal<CR>")

vim.keymap.set("t", "<Esc>", "<C-\\><C-n>")

local id = vim.api.nvim_create_augroup("test", { clear=true })

vim.api.nvim_create_autocmd("TermOpen", {
    group=id,
    command="startinsert"
});

vim.keymap.set("n", "<space>c", function()
  vim.ui.input({}, function(c)
      if c and c~="" then
        vim.cmd("noswapfile vnew")
        vim.bo.buftype = "nofile"
        vim.bo.bufhidden = "wipe"
        vim.api.nvim_buf_set_lines(0, 0, -1, false, vim.fn.systemlist(c))
      end
  end)
end)

-- vim.pack.add({
--     --     { src = "https://github.com/stevearc/oil.nvim" }
--     { src = "https://github.com/Saghen/blink.cmp" },
--     { src = "https://github.com/L3MON4D3/LuaSnip" },
--     { src = "https://github.com/rafamadriz/friendly-snippets" },
-- })
--
-- require("luasnip.loaders.from_vscode").lazy_load()
-- require("blink.cmp").setup({
--     snippets = { preset = "luasnip" },
--     -- ensure you have the `snippets` source (enabled by default)
--     sources = {
--         default = { "lsp", "path", "snippets", "buffer" },
--     },
-- })

vim.lsp.enable({ "luals" })

vim.lsp.config.luals = {
    -- Command and arguments to start the server.
    cmd = { "lua-language-server" },
    -- Filetypes to automatically attach to.
    filetypes = { "lua" },
    -- Sets the "root directory" to the parent directory of the file in the
    -- current buffer that contains either a ".luarc.json" or a
    -- ".luarc.jsonc" file. Files that share a root directory will reuse
    -- the connection to the same LSP server.
    -- Nested lists indicate equal priority, see |vim.lsp.Config|. << will give error when you do
    -- :checkhealth vim.lsp
    root_markers = { ".luarc.json", ".luarc.jsonc", ".git" },
    -- Specific settings to send to the server. The schema for this is
    -- defined by the server. For example the schema for lua-language-server
    -- can be found here https://raw.githubusercontent.com/LuaLS/vscode-lua/master/setting/schema.json
    settings = {
        Lua = {
            runtime = {
                version = "LuaJIT",
            },
            ["diagnostics.globals"] = { "vim" }
        }
    }
}

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if client:supports_method("textDocument/completion") then
            vim.opt.completeopt = { "menu", "menuone", "noinsert", "fuzzy", "popup" }
            vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
            vim.keymap.set("i", "<c-space>", function()
                vim.lsp.completion.get()
            end)
        end
    end,
})

