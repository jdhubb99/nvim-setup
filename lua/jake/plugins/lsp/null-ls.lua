local setup, null_ls = pcall(require, "null-ls")

if not setup then
  return
end

local formatting = null_ls.builtins.formatting -- to setup formatters

-- to setup format on save
local augroup = vim.api.nvim_create_augroup("LspFormatting", {})

local sources = {
  formatting.prettier,
  formatting.stylua,
}

-- eslint_d from none-ls-extras (may not be installed yet on first run)
local eslint_ok, eslint_d = pcall(require, "none-ls.diagnostics.eslint_d")
if eslint_ok then
  table.insert(sources, eslint_d.with({
    condition = function(utils)
      return utils.root_has_file(".eslintrc.js")
    end,
  }))
end

null_ls.setup({
  sources = sources,

  -- configure format on save
  on_attach = function(current_client, bufnr)
    if current_client.supports_method("textDocument/formatting") then
      vim.api.nvim_clear_autocmds({ group = augroup, buffer = bufnr })
      vim.api.nvim_create_autocmd("BufWritePre", {
        group = augroup,
        buffer = bufnr,
        callback = function()
          vim.lsp.buf.format({
            filter = function(client)
              --  only use null-ls for formatting instead of lsp server
              return client.name == "null-ls"
            end,
            bufnr = bufnr,
          })
        end,
      })
    end
  end,
})
