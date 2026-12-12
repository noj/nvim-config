-- Runs /ide in the idle Claude sharing this herdr tab, so a freshly launched nvim
-- connects without switching panes.
local function connectHerdrClaude()
  local tab_id = vim.env.HERDR_TAB_ID
  if not tab_id then
    return
  end
  vim.system({ "herdr", "agent", "list" }, { text = true }, function(res)
    local ok, out = pcall(vim.json.decode, res.stdout)
    if not ok then
      return
    end
    for _, agent in ipairs(out.result.agents) do
      if agent.agent == "claude" and agent.tab_id == tab_id
          and (agent.agent_status == "idle" or agent.agent_status == "done") then
        vim.system({ "herdr", "agent", "prompt", agent.pane_id, "/ide" })
        return
      end
    end
  end)
end

return {
  "coder/claudecode.nvim",
  lazy = false,
  config = function()
    require("claudecode").setup({
      -- Claude runs in its own herdr pane; nvim only hosts the IDE server.
      terminal = { provider = "none" },
    })
    connectHerdrClaude()
  end,
  keys = {
    { "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send to Claude" },
    {
      "<leader>as",
      "<cmd>ClaudeCodeTreeAdd<cr>",
      ft = "NvimTree",
      desc = "Add file to Claude",
    },
    { "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", desc = "Add buffer to Claude" },
    { "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept Claude diff" },
    { "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Deny Claude diff" },
  },
}
