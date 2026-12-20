return {
  "yldm-ai/md-preview.nvim",
  -- modernized continuation of iamcco/markdown-preview.nvim (same commands
  -- and g:mkdp_* options); the preview page and server are prebuilt, so the
  -- build step only installs the node runtime dependencies
  cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
  ft = { "markdown" },
  build = "cd app && npm install --omit=dev",
  init = function()
    vim.g.mkdp_filetypes = { "markdown" }
  end,
  keys = {
    { "<leader>cp", "<cmd>MarkdownPreviewToggle<cr>", ft = "markdown", desc = "Markdown Preview" },
  },
}
