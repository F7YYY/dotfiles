 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#000000',
    base01 = '#151314',
    base02 = '#1e1d1e',
    base03 = '#978e94',
    base04 = '#cdc4ca',
    base05 = '#e7e1e2',
    base06 = '#e7e1e2',
    base07 = '#e7e1e2',
    base08 = '#ffb4ab',
    base09 = '#e1bebf',
    base0A = '#cec3cb',
    base0B = '#d4c1d2',
    base0C = '#e1bebf',
    base0D = '#d4c1d2',
    base0E = '#cec3cb',
    base0F = '#ebdfe7',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e7e1e2',          bg = '#000000' })
  hi('TelescopeBorder',         { fg = '#978e94',             bg = '#000000' })
  hi('TelescopePromptNormal',   { fg = '#e7e1e2',          bg = '#000000' })
  hi('TelescopePromptBorder',   { fg = '#978e94',             bg = '#000000' })
  hi('TelescopePromptPrefix',   { fg = '#d4c1d2',             bg = '#000000' })
  hi('TelescopePromptCounter',  { fg = '#cdc4ca',  bg = '#000000' })
  hi('TelescopePromptTitle',    { fg = '#000000',             bg = '#d4c1d2' })
  hi('TelescopePreviewTitle',   { fg = '#000000',             bg = '#cec3cb' })
  hi('TelescopeResultsTitle',   { fg = '#000000',             bg = '#e1bebf' })
  hi('TelescopeSelection',      { fg = '#e7e1e2',          bg = '#1e1d1e' })
  hi('TelescopeSelectionCaret', { fg = '#d4c1d2',             bg = '#1e1d1e' })
  hi('TelescopeMatching',       { fg = '#d4c1d2',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e7e1e2',          bg = '#000000' })
  hi('MiniPickBorder',         { fg = '#978e94',             bg = '#000000' })
  hi('MiniPickPrompt',   { fg = '#e7e1e2',          bg = '#000000' })
  hi('MiniPickPromptPrefix',   { fg = '#d4c1d2',             bg = '#000000' })
  hi('MiniPickBorderText',    { fg = '#000000',             bg = '#d4c1d2' })
  hi('MiniPickMatchCurrent',      { fg = '#e7e1e2',          bg = '#1e1d1e' })
  hi('MiniPickPromptCaret', { fg = '#d4c1d2',             bg = '#1e1d1e' })
  hi('MiniPickMatchRanges',       { fg = '#d4c1d2',             bold = true })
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
