 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#000000',
    base01 = '#161217',
    base02 = '#201c21',
    base03 = '#998d99',
    base04 = '#d0c2cf',
    base05 = '#e9e0e7',
    base06 = '#e9e0e7',
    base07 = '#e9e0e7',
    base08 = '#ffb4ab',
    base09 = '#ffb1c3',
    base0A = '#dabde0',
    base0B = '#ecb1ff',
    base0C = '#ffb1c3',
    base0D = '#ecb1ff',
    base0E = '#dabde0',
    base0F = '#f7d9fd',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e9e0e7',          bg = '#000000' })
  hi('TelescopeBorder',         { fg = '#998d99',             bg = '#000000' })
  hi('TelescopePromptNormal',   { fg = '#e9e0e7',          bg = '#000000' })
  hi('TelescopePromptBorder',   { fg = '#998d99',             bg = '#000000' })
  hi('TelescopePromptPrefix',   { fg = '#ecb1ff',             bg = '#000000' })
  hi('TelescopePromptCounter',  { fg = '#d0c2cf',  bg = '#000000' })
  hi('TelescopePromptTitle',    { fg = '#000000',             bg = '#ecb1ff' })
  hi('TelescopePreviewTitle',   { fg = '#000000',             bg = '#dabde0' })
  hi('TelescopeResultsTitle',   { fg = '#000000',             bg = '#ffb1c3' })
  hi('TelescopeSelection',      { fg = '#e9e0e7',          bg = '#201c21' })
  hi('TelescopeSelectionCaret', { fg = '#ecb1ff',             bg = '#201c21' })
  hi('TelescopeMatching',       { fg = '#ecb1ff',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e9e0e7',          bg = '#000000' })
  hi('MiniPickBorder',         { fg = '#998d99',             bg = '#000000' })
  hi('MiniPickPrompt',   { fg = '#e9e0e7',          bg = '#000000' })
  hi('MiniPickPromptPrefix',   { fg = '#ecb1ff',             bg = '#000000' })
  hi('MiniPickBorderText',    { fg = '#000000',             bg = '#ecb1ff' })
  hi('MiniPickMatchCurrent',      { fg = '#e9e0e7',          bg = '#201c21' })
  hi('MiniPickPromptCaret', { fg = '#ecb1ff',             bg = '#201c21' })
  hi('MiniPickMatchRanges',       { fg = '#ecb1ff',             bold = true })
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
