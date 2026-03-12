return {
  -- Tmux & Neovim seamless navigation
  {
    "christoomey/vim-tmux-navigator",
    lazy = false,
    keys = {
      { "<C-h>", "<cmd>TmuxNavigateLeft<cr>", desc = "Go to Left Pane" },
      { "<C-j>", "<cmd>TmuxNavigateDown<cr>", desc = "Go to Lower Pane" },
      { "<C-k>", "<cmd>TmuxNavigateUp<cr>", desc = "Go to Upper Pane" },
      { "<C-l>", "<cmd>TmuxNavigateRight<cr>", desc = "Go to Right Pane" },
    },
  },
  {
    "augmentcode/augment.vim",
    -- event = "VeryLazy",
    -- opts = {}, -- configure options here if you want
    ft = { "vim", "lua", "python", "javascript", "typescript", "go" }, -- Example file types
    config = function()
      -- Configuration options can be set here
      vim.g.augment_workspace_folders = {
        "/Users/jeromelp/Public/teknex_inovation_hackathon/gemini-orchestrator/",
        "/Users/jeromelp/.config/nvim/",
      } -- Add your project path

      -- Configure chat window behavior
      vim.g.augment_chat_window = "split" -- or "float" for floating window
      vim.g.augment_chat_split_direction = "vertical" -- or "horizontal"
      vim.g.augment_chat_split_size = 50 -- width/height percentage
      -- Key mappings for Augment commands
      local opts = { noremap = true, silent = true }

      -- Main Augment commands
      vim.keymap.set("n", "<leader>ag", ":Augment chat<CR>", opts) -- 'g' for chat/general
      vim.keymap.set("n", "<leader>ai", ":Augment chat-new<CR>", opts) -- 'i' for insert/code
      vim.keymap.set("n", "<leader>ae", ":AugmentExplain<CR>", opts)
      vim.keymap.set("n", "<leader>af", ":AugmentFix<CR>", opts)
      vim.keymap.set("n", "<leader>ar", ":AugmentRefactor<CR>", opts)
      vim.keymap.set("n", "<leader>at", ":Augment chat-toggle<CR>", opts)

      -- Visual mode mappings for selected code
      vim.keymap.set("v", "<leader>ae", ":AugmentExplain<CR>", opts)
      vim.keymap.set("v", "<leader>af", ":AugmentFix<CR>", opts)
      vim.keymap.set("v", "<leader>ar", ":AugmentRefactor<CR>", opts)
    end,
    build = ":AugmentInstall", -- Use the built-in command to install dependencies
  },
}
