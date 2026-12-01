vim.opt.signcolumn = "yes"
vim.opt.updatetime = 300

local keyset = vim.keymap.set

-- Diagnostics navigation and list
keyset("n", "[g", function()
  vim.diagnostic.jump({ count = -1 })
end, { silent = true, desc = "Previous diagnostic" })

keyset("n", "]g", function()
  vim.diagnostic.jump({ count = 1 })
end, { silent = true, desc = "Next diagnostic" })

keyset("n", "<space>a", vim.diagnostic.setloclist, { silent = true, desc = "Buffer diagnostics" })

-- Buffer-local LSP keymaps attached when a language server connects
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspKeymaps", { clear = true }),
  callback = function(ev)
    local opts = { buffer = ev.buf, silent = true }

    keyset("n", "gd", vim.lsp.buf.definition, opts)
    keyset("n", "gy", vim.lsp.buf.type_definition, opts)
    keyset("n", "gi", vim.lsp.buf.implementation, opts)
    keyset("n", "gr", vim.lsp.buf.references, opts)
    keyset("n", "K", vim.lsp.buf.hover, opts)

    keyset("n", "<leader>rn", vim.lsp.buf.rename, opts)
    keyset({ "n", "x" }, "<leader>f", function()
      vim.lsp.buf.format({ async = true })
    end, opts)
    keyset({ "n", "x" }, "<leader>a", vim.lsp.buf.code_action, opts)
    keyset("n", "<leader>ac", vim.lsp.buf.code_action, opts)
  end,
})
