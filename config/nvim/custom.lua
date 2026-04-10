-- ~/.config/nvim/lua/custom.lua
-- Personal overrides on top of ntk148v/neovim-config

local M = {}

-- ── Extra plugins ─────────────────────────────────────────────────────────────
M.plugins = {
  -- Seamless Ctrl+hjkl navigation between tmux panes and nvim splits
  {
    "christoomey/vim-tmux-navigator",
    lazy = false,
  },
}

-- ── Config ────────────────────────────────────────────────────────────────────
M.configs = function()

  -- Ctrl+hjkl across tmux panes and nvim splits
  vim.keymap.set("n", "<C-h>", "<cmd>TmuxNavigateLeft<cr>")
  vim.keymap.set("n", "<C-j>", "<cmd>TmuxNavigateDown<cr>")
  vim.keymap.set("n", "<C-k>", "<cmd>TmuxNavigateUp<cr>")
  vim.keymap.set("n", "<C-l>", "<cmd>TmuxNavigateRight<cr>")

  -- yaml LSP with k8s schema detection
  require("lspconfig").yamlls.setup({
    settings = {
      yaml = {
        schemas = {
          kubernetes = "/*.yaml",
          ["https://json.schemastore.org/helm-chart.json"] = "Chart.yaml",
        },
        validate = true,
        hover = true,
        completion = true,
      },
    },
  })

end

-- ── LSPs to auto-install via Mason ────────────────────────────────────────────
M.formatting_servers = {
  "yamlls",
  "bashls",
  "dockerls",
  "gopls",
}

return M
