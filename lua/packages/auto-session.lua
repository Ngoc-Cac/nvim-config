vim.pack.add({ _G.gh("rmagatti/auto-session") })

---@type AutoSession.Config
local opts = {
  suppressed_dirs = { "~/Downloads", "/" },
  auto_create = false,
  auto_save = true,
  auto_restore = false,
  auto_restore_last_session = false,
  bypass_save_filetypes = { "terminal", "netrw", "fugitive", "oil" },
  close_filetypes_on_save = { "checkhealth", "terminal", "netrw", "fugitive", "oil" },
  session_lens = {
    picker = "telescope",
    load_on_setup = false,
    picker_opts = { previewer = true },
    previewer = "summary",
  },
}

require("auto-session").setup(opts)


_G.keyset("n", "<localleader>ss", "<cmd>AutoSession search<CR>", { desc = "Session search" })
_G.keyset("n", "<localleader>sd", "<cmd>AutoSession deletePicker<CR>", { desc = "Session delete" })
_G.keyset("n", "<localleader>sc", ":AutoSession save ", { desc = "Session save" })

vim.api.nvim_create_autocmd("VimEnter", {
  group = "UtilAutoCmd",
  nested = true,
  callback = function()
    local bufname = vim.api.nvim_buf_get_name(0)
    local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
    local is_blank_buf = bufname == "" and #lines == 1 and lines[1] == ""

    if vim.fn.argc() ~= 0
      or not is_blank_buf
      or #vim.api.nvim_list_wins() > 1
      or vim.uv.guess_handle(0) == "pipe"
    then
      return
    end

    vim.schedule(function() vim.cmd("AutoSession search") end)
  end,
})
