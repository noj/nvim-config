-- Naysayer's highlight rules with an inverted palette: sand paper instead of
-- dark teal, teal ink instead of tan. Injecting the palette keeps plugin
-- updates from overwriting this file.
package.loaded["naysayer.palette"] = {
  _nc = "#efe6d4",
  base = "#f4ecdc",
  surface = "#ebe1cc",
  overlay = "#e8ddc6",
  muted = "#8f8671",
  subtle = "#6b6452",
  text = "#1d3b3e",
  love = "#ad3a2c",
  gold = "#8f5300",
  rose = "#0b7258",
  pine = "#03181b",
  foam = "#1c6680",
  iris = "#23706f",
  highlight_low = "#ece3d1",
  highlight_med = "#d8cbb0",
  highlight_high = "#c9b99a",
  none = "NONE",
}

if vim.o.background ~= "light" then
  vim.o.background = "light"
end
require("naysayer").colorscheme()
vim.g.colors_name = "naysayer-light"
-- Let `:colorscheme naysayer` rebuild its own dark palette.
package.loaded["naysayer.palette"] = nil

-- naysayer finishes with hard-coded dark overrides; replace them.
local set = vim.api.nvim_set_hl
set(0, "Normal", { fg = "#1d3b3e", bg = "#f4ecdc" })
set(0, "Comment", { fg = "#2b7a27" })
set(0, "StatusLine", { fg = "#f4ecdc", bg = "#1d3b3e" })
set(0, "LineNr", { fg = "#8f8671" })
set(0, "NonText", { fg = "#b8ab92" })
set(0, "Visual", { bg = "#bcd6cf" })
