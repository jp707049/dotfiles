-- clear highlights on search when pressing <Esc> in normal mode
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- quick save
vim.keymap.set("n", "<leader>w", "<cmd>w<cr>")

-- Jump to start and end of line using the home row keys
vim.keymap.set("", "H", "^")
vim.keymap.set("", "L", "$")

-- <leader><leader> toggles between buffers
vim.keymap.set("n", "<leader><leader>", "<c-^>")

-- escape from insert mode
vim.keymap.set("i", "jj", "<Esc>", { silent = true })
vim.keymap.set("i", "kk", "<Esc>", { silent = true })

-- always center search results
vim.keymap.set("n", "n", "nzz", { silent = true })
vim.keymap.set("n", "N", "Nzz", { silent = true })
vim.keymap.set("n", "*", "*zz", { silent = true })
vim.keymap.set("n", "#", "#zz", { silent = true })
vim.keymap.set("n", "g*", "g*zz", { silent = true })

-- fff
vim.keymap.set("n", "<leader>ff", function() require("fff").find_files() end, { desc = "FFFind files" })
vim.keymap.set("n", "<leader>lg", function() require("fff").live_grep() end, { desc = "Live content grep" })

-- lsp format
vim.keymap.set("n", "<leader>fb",
  function()
    vim.lsp.buf.format({ async = true })
  end,
  { desc = "LSP Format buffer" }
)

-- Sidekick / Claude Code
local cli = require("sidekick.cli")

vim.keymap.set({ "n", "t" }, "<leader>ac", function()
  cli.toggle({ name = "claude", focus = true })
end, { desc = "Sidekick: Toggle Claude Code" })

vim.keymap.set("n", "<leader>aa", function()
  cli.toggle()
end, { desc = "Sidekick: Toggle CLI" })

vim.keymap.set("n", "<leader>af", function()
  cli.send({ name = "claude", msg = "{file}" })
end, { desc = "Sidekick: Send Current File to Claude" })

vim.keymap.set("v", "<leader>as", function()
  cli.send({ name = "claude", msg = "{selection}" })
end, { desc = "Sidekick: Send Selection to Claude" })

vim.keymap.set("n", "<leader>ad", function()
  cli.send({ name = "claude", msg = "{diagnostics}" })
end, { desc = "Sidekick: Send Diagnostics to Claude" })
