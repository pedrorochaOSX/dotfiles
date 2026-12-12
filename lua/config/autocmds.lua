vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

local function improve_diff_highlights()
  local function ensure_diff_background(name, background)
    local highlight = vim.api.nvim_get_hl(0, {
      name = name,
      link = false,
    })

    if highlight.bg == nil then
      vim.api.nvim_set_hl(0, name, { bg = background })
    end
  end

  ensure_diff_background("DiffAdd", "#142B1D")
  ensure_diff_background("DiffChange", "#142B1D")
  ensure_diff_background("DiffDelete", "#2B1414")

  local change = vim.api.nvim_get_hl(0, {
    name = "DiffChange",
    link = false,
  })

  local text = vim.api.nvim_get_hl(0, {
    name = "DiffText",
    link = false,
  })

  if text.bg == nil or text.bg == change.bg then
    text.bold = true
    text.reverse = true
    vim.api.nvim_set_hl(0, "DiffText", text)
  end
end

vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "*",
  callback = improve_diff_highlights,
})

improve_diff_highlights()

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "lua", "javascript", "typescript", "json", "yaml", "html", "css", "python", "sh", "sql" },
  callback = function()
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.softtabstop = 4
    vim.opt_local.expandtab = true
  end,
})
