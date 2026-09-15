vim.keymap.set("n", "<A-Up>", ":m .-2<CR>==", { silent = true, desc = "Move line up" })
vim.keymap.set("n", "<A-Down>", ":m .+1<CR>==", { silent = true, desc = "Move line down" })
vim.keymap.set("v", "<A-Up>", ":m '<-2<CR>gv=gv", { silent = true, desc = "Move selection up" })
vim.keymap.set("v", "<A-Down>", ":m '>+1<CR>gv=gv", { silent = true, desc = "Move selection down" })

vim.keymap.set("n", "<Leader>bw", ":w<CR>", { silent = true, desc = "Write current buffer" })
vim.keymap.set("n", "<Leader>bW", ":wa<CR>", { silent = true, desc = "Write all buffers" })

vim.keymap.set("n", "<leader>r", function()
  local reloaded = 0

  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_loaded(buf) and vim.bo[buf].buftype == "" and vim.api.nvim_buf_get_name(buf) ~= "" then
      vim.api.nvim_buf_call(buf, function()
        vim.cmd("edit!")
      end)
      reloaded = reloaded + 1
    end
  end

  vim.notify(("Force-reloaded %d buffers from disk (discarded unsaved edits)"):format(reloaded), vim.log.levels.WARN)
end, { desc = "Force reload all buffers from disk (discard edits)" })

vim.keymap.set("n", "<S-A-h>", ":BufferLineMovePrev<CR>", { silent = true, desc = "Move buffer left" })
vim.keymap.set("n", "<S-A-l>", ":BufferLineMoveNext<CR>", { silent = true, desc = "Move buffer right" })

vim.keymap.set("n", "<leader>cw", function()
  local path = vim.fn.expand("%:p")
  vim.fn.setreg("+", path)
  vim.notify('Copied: "' .. path .. '" to clipboard', vim.log.levels.INFO)
end, { desc = "Copy full path to clipboard" })

vim.keymap.set("n", "<leader>cp", function()
  local filename = vim.fn.expand("%:t")
  vim.fn.setreg("+", filename)
  vim.notify('Copied: "' .. filename .. '" to clipboard', vim.log.levels.INFO)
end, { desc = "Copy filename to clipboard" })

vim.keymap.set("n", "<leader>cP", function()
  local path = vim.fn.expand("%:p")
  local cwd = vim.fn.getcwd()
  local relative_path = vim.fs.relpath(vim.fs.dirname(cwd), path) or path
  vim.fn.setreg("+", relative_path)
  vim.notify('Copied: "' .. relative_path .. '" to clipboard', vim.log.levels.INFO)
end, { desc = "Copy working-directory path to clipboard" })

vim.keymap.set("n", "<leader>bU", function()
  local current_buf = vim.api.nvim_get_current_buf()
  local bufs = vim.tbl_filter(function(buf)
    return buf ~= current_buf
      and vim.api.nvim_buf_is_loaded(buf)
      and vim.bo[buf].buflisted
      and vim.bo[buf].buftype == ""
  end, vim.api.nvim_list_bufs())
  local buf_names = vim.tbl_map(function(buf)
    local name = vim.api.nvim_buf_get_name(buf)
    return { buf = buf, name = name ~= "" and name or ("[No Name] #%d"):format(buf) }
  end, bufs)
  if #buf_names == 0 then
    vim.notify("No other buffers to diff with", vim.log.levels.WARN)
    return
  end
  vim.ui.select(buf_names, {
    prompt = "Select buffer to diff with:",
    format_item = function(item)
      return item.name
    end,
  }, function(choice)
    if choice then
      vim.cmd("sbuffer " .. choice.buf)
      vim.cmd("diffthis")
      vim.cmd("wincmd p")
      vim.cmd("diffthis")
      vim.cmd("setlocal diffopt+=context:0")
    end
  end)
end, { desc = "Inline diff with another buffer" })

vim.keymap.set("n", "<leader>bu", function()
  local current_buf = vim.api.nvim_get_current_buf()
  local bufs = vim.tbl_filter(function(buf)
    return buf ~= current_buf
      and vim.api.nvim_buf_is_loaded(buf)
      and vim.bo[buf].buflisted
      and vim.bo[buf].buftype == ""
  end, vim.api.nvim_list_bufs())
  local buf_names = vim.tbl_map(function(buf)
    local name = vim.api.nvim_buf_get_name(buf)
    return { buf = buf, name = name ~= "" and name or ("[No Name] #%d"):format(buf) }
  end, bufs)
  if #buf_names == 0 then
    vim.notify("No other buffers to diff with", vim.log.levels.WARN)
    return
  end
  vim.ui.select(buf_names, {
    prompt = "Select buffer to diff with:",
    format_item = function(item)
      return item.name
    end,
  }, function(choice)
    if choice then
      vim.cmd("vertical sbuffer " .. choice.buf)
      vim.cmd("diffthis")
      vim.cmd("wincmd p")
      vim.cmd("diffthis")
    end
  end)
end, { desc = "Side by side diff with another buffer" })
