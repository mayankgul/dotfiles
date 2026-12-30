-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function()
    vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
    vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
  end,
})

vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function()
    local groups = {
      "NormalFloat",
      "FloatBorder",
      "NoicePopup",
      "NoicePopupBorder",
      "NoiceCmdlinePopup",
      "NoiceCmdlinePopupBorder",
      "NoiceConfirm",
      "NoiceConfirmBorder",
    }
    for _, group in ipairs(groups) do
      vim.api.nvim_set_hl(0, group, { bg = "NONE" })
    end
  end,
})

vim.api.nvim_create_autocmd({ "BufWinEnter", "OptionSet" }, {
  callback = function()
    if vim.wo.foldcolumn ~= "0" then
      vim.wo.foldcolumn = "0"
    end
  end,
})

vim.api.nvim_create_autocmd("BufWritePre", {
  group = vim.api.nvim_create_augroup("RelativeSavePath", {
    clear = true,
  }),
  callback = function()
    vim.cmd("cd .")
  end,
})
