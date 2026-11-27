return {
  "FabijanZulj/blame.nvim",
  cmd = "BlameToggle",
  keys = {
    { "<leader>bl", "<cmd>BlameToggle<cr>", desc = "Toggle git blame view" },
  },
  opts = {
    focus_blame = false,
  },
}
