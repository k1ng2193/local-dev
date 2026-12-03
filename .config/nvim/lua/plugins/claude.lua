-- local function claude_tmux(args)
--   if vim.env.TMUX == nil then
--     vim.notify("Not inside tmux", vim.log.levels.WARN)
--     return
--   end
--   local cmd = "claude" .. (args and (" " .. args) or "")
--   vim.fn.system { "tmux", "split-window", "-h", "-l", "40%", "-c", vim.fn.getcwd(), cmd }
-- end

local function claude_tmux(args)
  if vim.env.TMUX == nil then
    vim.notify("Not inside tmux", vim.log.levels.WARN)
    return
  end
  -- Use the full path: the tmux server's PATH can differ from nvim's
  local bin = vim.fn.exepath("claude")
  if bin == "" then
    vim.notify("`claude` not found on nvim's PATH", vim.log.levels.ERROR)
    return
  end
  -- --ide connects to nvim on startup, so no /ide needed
  local cmd = vim.fn.shellescape(bin) .. " --ide" .. (args and (" " .. args) or "")
  local out = vim.fn.system { "tmux", "split-window", "-h", "-l", "40%", "-c", vim.fn.getcwd(), cmd }
  if vim.v.shell_error ~= 0 then
    vim.notify("tmux split failed: " .. out, vim.log.levels.ERROR)
  end
end

return {
  "coder/claudecode.nvim",
  event = "VeryLazy", -- load at startup so the server is running before you /ide
  opts = {
    auto_start = true, -- start the server Claude connects to via /ide
    log_level = "info",
    track_selection = true, -- Claude sees your current file and selection
    focus_after_send = false,

    -- Claude runs in tmux, not inside nvim. If your plugin version rejects
    -- "none", delete this block; the plugin still works, you just won't use :ClaudeCode.
    terminal = {
      provider = "none",
    },

    diff_opts = {
      vertical_split = true,
      open_in_current_tab = true,
      keep_terminal_focus = false, -- put the cursor in the diff so you can review it
    },
  },
  keys = {
    { "<leader>a", nil, desc = "AI/Claude Code" },

    -- tmux pane
    {
      "<leader>ac",
      function()
        claude_tmux()
      end,
      desc = "Claude in tmux pane",
    },
    {
      "<leader>aC",
      function()
        claude_tmux("--continue")
      end,
      desc = "Continue last Claude session",
    },
    {
      "<leader>ar",
      function()
        claude_tmux("--resume")
      end,
      desc = "Resume a Claude session",
    },

    -- send context to Claude
    { "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", desc = "Add current buffer" },
    { "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send selection to Claude" },
    {
      "<leader>as",
      "<cmd>ClaudeCodeTreeAdd<cr>",
      desc = "Add file from tree",
      ft = { "NvimTree", "neo-tree", "oil", "minifiles", "netrw" },
    },

    -- review Claude's proposed edits
    { "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept diff" },
    { "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Deny diff" },

    { "<leader>ai", "<cmd>ClaudeCodeStatus<cr>", desc = "Claude connection status" },
  },
}
