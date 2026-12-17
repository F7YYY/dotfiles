 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#000000',
    base01 = '#141312',
    base02 = '#1f1d1c',
    base03 = '#998f86',
    base04 = '#d0c4ba',
    base05 = '#e7e1de',
    base06 = '#e7e1de',
    base07 = '#e7e1de',
    base08 = '#ffb4ab',
    base09 = '#c7c8b0',
    base0A = '#d1c4ba',
    base0B = '#d9c3ad',
    base0C = '#c7c8b0',
    base0D = '#d9c3ad',
    base0E = '#d1c4ba',
    base0F = '#ede0d5',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e7e1de',          bg = '#000000' })
  hi('TelescopeBorder',         { fg = '#998f86',             bg = '#000000' })
  hi('TelescopePromptNormal',   { fg = '#e7e1de',          bg = '#000000' })
  hi('TelescopePromptBorder',   { fg = '#998f86',             bg = '#000000' })
  hi('TelescopePromptPrefix',   { fg = '#d9c3ad',             bg = '#000000' })
  hi('TelescopePromptCounter',  { fg = '#d0c4ba',  bg = '#000000' })
  hi('TelescopePromptTitle',    { fg = '#000000',             bg = '#d9c3ad' })
  hi('TelescopePreviewTitle',   { fg = '#000000',             bg = '#d1c4ba' })
  hi('TelescopeResultsTitle',   { fg = '#000000',             bg = '#c7c8b0' })
  hi('TelescopeSelection',      { fg = '#e7e1de',          bg = '#1f1d1c' })
  hi('TelescopeSelectionCaret', { fg = '#d9c3ad',             bg = '#1f1d1c' })
  hi('TelescopeMatching',       { fg = '#d9c3ad',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e7e1de',          bg = '#000000' })
  hi('MiniPickBorder',         { fg = '#998f86',             bg = '#000000' })
  hi('MiniPickPrompt',   { fg = '#e7e1de',          bg = '#000000' })
  hi('MiniPickPromptPrefix',   { fg = '#d9c3ad',             bg = '#000000' })
  hi('MiniPickBorderText',    { fg = '#000000',             bg = '#d9c3ad' })
  hi('MiniPickMatchCurrent',      { fg = '#e7e1de',          bg = '#1f1d1c' })
  hi('MiniPickPromptCaret', { fg = '#d9c3ad',             bg = '#1f1d1c' })
  hi('MiniPickMatchRanges',       { fg = '#d9c3ad',             bold = true })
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
