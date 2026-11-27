return {
  {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot",
    event = "InsertEnter",
    opts = {
      suggestion = {
        enabled = true,
        auto_trigger = true,
        keymap = {
          accept = "<M-l>",
          accept_word = "<M-w>",
          next = "<M-]>",
          prev = "<M-[>",
          dismiss = "<C-]>",
        },
      },
      panel = { enabled = false },
      filetypes = {
        markdown = true,
        help = false,
        gitcommit = false,
        ["."] = false,
      },
    },
  },
  {
    "CopilotC-Nvim/CopilotChat.nvim",
    dependencies = {
      { "zbirenbaum/copilot.lua" },
      { "nvim-lua/plenary.nvim", branch = "master" },
    },
    build = "make tiktoken", -- optional, better token counting (needs make)
    cmd = { "CopilotChat", "CopilotChatToggle" },
    keys = {
      { "<leader>cc", "<cmd>CopilotChatToggle<cr>",  mode = { "n", "v" }, desc = "Copilot Chat" },
      { "<leader>ce", "<cmd>CopilotChatExplain<cr>", mode = "v",          desc = "Explain selection" },
      { "<leader>cf", "<cmd>CopilotChatFix<cr>",     mode = "v",          desc = "Fix selection" },
    },
    opts = {
      window = {
        layout = "vertical",
        width = 0.4,
      },
    },
  },
}
