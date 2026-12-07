-- Live Markdown preview in the browser, like VS Code's preview pane.
-- :MarkdownPreviewToggle (or <leader>mp) in a Markdown buffer.
return {
  'iamcco/markdown-preview.nvim',
  ft = { 'markdown' },
  cmd = { 'MarkdownPreview', 'MarkdownPreviewStop', 'MarkdownPreviewToggle' },
  build = 'cd app && npx --yes yarn install',
  keys = {
    { '<leader>mp', '<cmd>MarkdownPreviewToggle<cr>', ft = 'markdown', desc = '[M]arkdown [P]review' },
  },
}
