local ok, rainbow = pcall(require, "rainbow-delimiters")
if not ok then
  return
end

vim.g.rainbow_delimiters = {
  strategy = {
    [""] = rainbow.strategy["global"],
  },
  query = {
    [""] = "rainbow-delimiters",
  },
  highlight = {
    "RainbowDelimiterRed",
    "RainbowDelimiterYellow",
    "RainbowDelimiterBlue",
    "RainbowDelimiterOrange",
    "RainbowDelimiterGreen",
    "RainbowDelimiterViolet",
    "RainbowDelimiterCyan",
  },
}
