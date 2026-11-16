local function toggle_git_diff()
  local diff_wins = {}

  for _, win in ipairs(vim.api.nvim_list_wins()) do
    local buf = vim.api.nvim_win_get_buf(win)
    local name = vim.api.nvim_buf_get_name(buf)
    if name:match("^fugitive://") then
      table.insert(diff_wins, win)
    end
  end

  if #diff_wins > 0 then
    for _, win in ipairs(diff_wins) do
      if vim.api.nvim_win_is_valid(win) then
        vim.api.nvim_win_close(win, true)
      end
    end
    vim.cmd("diffoff!")
  else
    vim.cmd("Gvdiffsplit")
  end
end

return {
  "tpope/vim-fugitive",
  cmd = { "Git", "G", "Gdiffsplit", "Gvdiffsplit", "Gwrite", "Gread", "Glog", "Gstatus", "Gblame" },
  keys = {
    { "<leader>gd", toggle_git_diff, desc = "Toggle git diff view" },
  },
}
