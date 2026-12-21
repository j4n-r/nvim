-- roc experimental-lsp writes unset optional fields as null ("insertText": null,
-- "detail": null, ...). Neovim's built-in completion takes those nulls (vim.NIL)
-- for values: it inserts "v:null" and warns about the documentation. Drop them
-- from completion items before Neovim sees them.
local function drop_nulls(result)
  if type(result) ~= 'table' then
    return
  end
  for _, item in ipairs(result.items or result) do
    for key, value in pairs(item) do
      if value == vim.NIL then
        item[key] = nil
      end
    end
  end
end

return {
  cmd = { 'roc', 'experimental-lsp' },
  filetypes = { 'roc' },
  root_markers = { 'main.roc', '.git' },
  on_init = function(client)
    local request = client.request
    client.request = function(self, method, params, handler, bufnr)
      if method == 'textDocument/completion' and handler then
        local inner = handler
        handler = function(err, result, ...)
          drop_nulls(result)
          return inner(err, result, ...)
        end
      end
      return request(self, method, params, handler, bufnr)
    end
  end,
}
