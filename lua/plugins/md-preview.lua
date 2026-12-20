return {
  "yldm-ai/md-preview.nvim",
  -- modernized continuation of iamcco/markdown-preview.nvim (same g:mkdp_*
  -- options; :MarkdownPreview* still work as aliases of :MdPreview*); the
  -- preview page and server are prebuilt, so the build step only installs
  -- the node runtime dependencies
  cmd = { "MdPreviewToggle", "MdPreview", "MdPreviewStop" },
  ft = { "markdown" },
  build = "cd app && npm install --omit=dev",
  init = function()
    vim.g.mkdp_filetypes = { "markdown" }
  end,
  keys = {
    { "<leader>cp", "<cmd>MdPreviewToggle<cr>", ft = "markdown", desc = "Markdown Preview" },
  },
}
