-- Content-based filetype detection for Jasmin
-- Originally by Nathaniel Shead
-- Converted and modernized by Gemini

vim.api.nvim_create_autocmd({'BufRead', 'BufNewFile'}, {
  pattern = '*',
  callback = function()
    -- If the filetype is already set, don't do anything
    if vim.bo.filetype and vim.bo.filetype ~= '' then
      return
    end

    -- Check the first 10 lines for Jasmin keywords
    for i = 1, 10 do
      local line = vim.api.nvim_buf_get_lines(0, i - 1, i, false)[1]
      if line and (line:match('^\s*\.class') or line:match('^\s*\.super') or line:match('^\s*\.method')) then
        vim.bo.filetype = 'jasmin'
        return
      end
    end
  end,
})