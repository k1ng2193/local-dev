local group = vim.api.nvim_create_augroup("ClaudeCodeIntegration", { clear = true })

-- autoread only checks on certain events. Check again whenever you come back
-- to nvim (needs `set -g focus-events on` in tmux) or pause on a line.
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
  group = group,
  callback = function()
    if vim.fn.mode() ~= "c" and vim.fn.getcmdwintype() == "" then
      vim.cmd("checktime")
    end
  end,
})

-- Say when a buffer was reloaded from disk
vim.api.nvim_create_autocmd("FileChangedShellPost", {
  group = group,
  callback = function(args)
    vim.notify("Reloaded (changed on disk): " .. vim.fn.fnamemodify(args.file, ":~:."), vim.log.levels.INFO)
  end,
})
