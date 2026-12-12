vim.pack.add({
  _G.gh("lewis6991/gitsigns.nvim"),
  _G.gh("tpope/vim-fugitive")
}, { load = true })  -- needed because of lazy's conflict

require("gitsigns").setup()

local glog = "G log --graph --oneline"
_G.keyset("n", "<leader>gh", ":Gitsigns preview_hunk<cr>", { desc = "Preview the current hunk" })
_G.keyset("n", "<leader>gr", ":Gitsigns reset_hunk<cr>", { desc = "Reset the current hunk" })
_G.keyset("n", "<leader>gs", ":Gitsigns stage_hunk<cr>", { desc = "Stage/Unstage the current hunk" })
_G.keyset("n", "<leader>ga", ":Gwrite<cr>", { desc = "Stage all changes in the current buffer" })
_G.keyset("n", "<leader>gc", ":G commit<cr>", { desc = "Commit the staged changes" })
_G.keyset("n", "<leader>gg", ":tab G<cr>", { desc = "Open vim-fugitive staging area" })
_G.keyset("n", "<leader>glv", ":vertical " .. glog .. "<cr>", { desc = "Open Git Log in vertical split" })
_G.keyset("n", "<leader>gll", ":tab " .. glog .. "<cr>", { desc = "Open Git Log in new tab" })
_G.keyset("n", "<leader>gp", ":G push", { desc = "Populate the command-line with git push" })
