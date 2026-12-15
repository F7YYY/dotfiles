 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#000000',
    base01 = '#151311',
    base02 = '#1f1d1b',
    base03 = '#9b8e86',
    base04 = '#d2c4ba',
    base05 = '#e8e1de',
    base06 = '#e8e1de',
    base07 = '#e8e1de',
    base08 = '#ffb4ab',
    base09 = '#c8c8a8',
    base0A = '#d4c3b7',
    base0B = '#e0c1a7',
    base0C = '#c8c8a8',
    base0D = '#e0c1a7',
    base0E = '#d4c3b7',
    base0F = '#f1dfd2',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e8e1de',          bg = '#000000' })
  hi('TelescopeBorder',         { fg = '#9b8e86',             bg = '#000000' })
  hi('TelescopePromptNormal',   { fg = '#e8e1de',          bg = '#000000' })
  hi('TelescopePromptBorder',   { fg = '#9b8e86',             bg = '#000000' })
  hi('TelescopePromptPrefix',   { fg = '#e0c1a7',             bg = '#000000' })
  hi('TelescopePromptCounter',  { fg = '#d2c4ba',  bg = '#000000' })
  hi('TelescopePromptTitle',    { fg = '#000000',             bg = '#e0c1a7' })
  hi('TelescopePreviewTitle',   { fg = '#000000',             bg = '#d4c3b7' })
  hi('TelescopeResultsTitle',   { fg = '#000000',             bg = '#c8c8a8' })
  hi('TelescopeSelection',      { fg = '#e8e1de',          bg = '#1f1d1b' })
  hi('TelescopeSelectionCaret', { fg = '#e0c1a7',             bg = '#1f1d1b' })
  hi('TelescopeMatching',       { fg = '#e0c1a7',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e8e1de',          bg = '#000000' })
  hi('MiniPickBorder',         { fg = '#9b8e86',             bg = '#000000' })
  hi('MiniPickPrompt',   { fg = '#e8e1de',          bg = '#000000' })
  hi('MiniPickPromptPrefix',   { fg = '#e0c1a7',             bg = '#000000' })
  hi('MiniPickBorderText',    { fg = '#000000',             bg = '#e0c1a7' })
  hi('MiniPickMatchCurrent',      { fg = '#e8e1de',          bg = '#1f1d1b' })
  hi('MiniPickPromptCaret', { fg = '#e0c1a7',             bg = '#1f1d1b' })
  hi('MiniPickMatchRanges',       { fg = '#e0c1a7',             bold = true })
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
