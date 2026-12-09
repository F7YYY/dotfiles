 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#000000',
    base01 = '#171213',
    base02 = '#221c1d',
    base03 = '#9f8c8e',
    base04 = '#d7c1c4',
    base05 = '#ecdfe0',
    base06 = '#ecdfe0',
    base07 = '#ecdfe0',
    base08 = '#ffb4ab',
    base09 = '#f9ba7e',
    base0A = '#e6bcc2',
    base0B = '#ffb2be',
    base0C = '#f9ba7e',
    base0D = '#ffb2be',
    base0E = '#e6bcc2',
    base0F = '#ffd9de',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#ecdfe0',          bg = '#000000' })
  hi('TelescopeBorder',         { fg = '#9f8c8e',             bg = '#000000' })
  hi('TelescopePromptNormal',   { fg = '#ecdfe0',          bg = '#000000' })
  hi('TelescopePromptBorder',   { fg = '#9f8c8e',             bg = '#000000' })
  hi('TelescopePromptPrefix',   { fg = '#ffb2be',             bg = '#000000' })
  hi('TelescopePromptCounter',  { fg = '#d7c1c4',  bg = '#000000' })
  hi('TelescopePromptTitle',    { fg = '#000000',             bg = '#ffb2be' })
  hi('TelescopePreviewTitle',   { fg = '#000000',             bg = '#e6bcc2' })
  hi('TelescopeResultsTitle',   { fg = '#000000',             bg = '#f9ba7e' })
  hi('TelescopeSelection',      { fg = '#ecdfe0',          bg = '#221c1d' })
  hi('TelescopeSelectionCaret', { fg = '#ffb2be',             bg = '#221c1d' })
  hi('TelescopeMatching',       { fg = '#ffb2be',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#ecdfe0',          bg = '#000000' })
  hi('MiniPickBorder',         { fg = '#9f8c8e',             bg = '#000000' })
  hi('MiniPickPrompt',   { fg = '#ecdfe0',          bg = '#000000' })
  hi('MiniPickPromptPrefix',   { fg = '#ffb2be',             bg = '#000000' })
  hi('MiniPickBorderText',    { fg = '#000000',             bg = '#ffb2be' })
  hi('MiniPickMatchCurrent',      { fg = '#ecdfe0',          bg = '#221c1d' })
  hi('MiniPickPromptCaret', { fg = '#ffb2be',             bg = '#221c1d' })
  hi('MiniPickMatchRanges',       { fg = '#ffb2be',             bold = true })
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
