-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.keymap.set({ "n", "i", "t" }, "<M-]>", "<cmd>vertical resize +5<CR>", { silent = true })
vim.keymap.set({ "n", "i", "t" }, "<M-[>", "<cmd>vertical resize -5<CR>", { silent = true })
vim.keymap.set({ "n", "i", "t" }, "<M-=>", "<cmd>resize +5<CR>", { silent = true })
vim.keymap.set({ "n", "i", "t" }, "<M-->", "<cmd>resize -5<CR>", { silent = true })

vim.keymap.set("n", "<C-d>", "<C-d>zz", { silent = true })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { silent = true })
vim.keymap.set("n", "n", "nzzzv", { silent = true })
vim.keymap.set("n", "N", "Nzzzv", { silent = true })

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { silent = true })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { silent = true })

vim.keymap.set("n", "D", "0d$", { silent = true })
vim.keymap.set("n", "C", "0c$", { silent = true })

vim.keymap.set("n", "<M-r>", function()
  vim.bo.modifiable = not vim.bo.modifiable
  vim.notify("Modifiable: " .. tostring(vim.bo.modifiable))
end)

vim.keymap.set("n", "<M-c>", function()
  local path = vim.fs.relpath(vim.fn.getcwd(), vim.fn.expand("%"))
  vim.fn.setreg(vim.v.register or "+", path, "c")
  vim.notify("Current relative file path copied")
end)

vim.keymap.set("n", "<M-C>", function()
  local path = vim.fs.abspath(vim.fn.expand("%"))
  vim.fn.setreg(vim.v.register or "+", path, "c")
  vim.notify("Current absolute file path copied")
end)

vim.keymap.set(
  "n",
  "<M-q>",
  function() vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace("nvim.multicursor"), 0, -1) end
)
