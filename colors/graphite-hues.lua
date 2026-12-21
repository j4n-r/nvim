-- Blends in with Herdr's Graphite theme (and the neutral dark themes of Claude
-- Code, Codex and Antigravity): Graphite's background and text color, with
-- mini.hues deriving the other colors.
require('mini.hues').setup({
  background = '#17191d',
  foreground = '#d2d4d9',
  saturation = 'medium',
  accent = 'azure',
})
vim.g.colors_name = 'graphite-hues'
