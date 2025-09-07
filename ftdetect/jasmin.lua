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

    -- Get the number of lines to check from a global variable, default to 10
    local lines_to_check = vim.g.jasmin_ftdetect_lines or 10

    -- Check the first lines_to_check for Jasmin keywords
    for i = 1, lines_to_check do
      local line = vim.api.nvim_buf_get_lines(0, i - 1, i, false)[1]
      if line and (line:match('^\s*\.class') or line:match('^\s*\.super') or line:match('^\s*\.method')) then
        vim.bo.filetype = 'jasmin'
        return
      end
    end
  end,
})
