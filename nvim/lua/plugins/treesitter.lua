local ok, ts = pcall(require, "nvim-treesitter")
if not ok or type(ts.install) ~= "function" then
  vim.notify("nvim-treesitter: run :PackUpdate to checkout the 'main' branch", vim.log.levels.WARN)
  return
end

local ensure = {
  "bash",
  "c",
  "cpp",
  "css",
  "go",
  "gomod",
  "gowork",
  "javascript",
  "json",
  "jsonc",
  "lua",
  "luadoc",
  "markdown",
  "markdown_inline",
  "python",
  "rust",
  "toml",
  "tsx",
  "typescript",
  "vim",
  "vimdoc",
  "yaml",
}

ts.install(ensure)

local function enable(buf, lang)
  if not vim.api.nvim_buf_is_valid(buf) then
    return
  end
  pcall(vim.treesitter.start, buf, lang)
  vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
end

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("plugins.treesitter", { clear = true }),
  callback = function(event)
    local buf = event.buf
    local ft = vim.bo[buf].filetype

    if vim.bo[buf].buftype ~= "" or ft == "oil" or ft == "" then
      return
    end

    local lang = vim.treesitter.language.get_lang(ft)
    if not lang or lang == "html" then
      return
    end

    if vim.treesitter.language.add(lang) then
      enable(buf, lang)
    elseif vim.tbl_contains(ts.get_available(), lang) then
      ts.install(lang):await(function()
        vim.schedule(function()
          enable(buf, lang)
        end)
      end)
    end
  end,
})
