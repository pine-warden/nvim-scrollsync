local left = vim.env.DIFF_LEFT
local right = vim.env.DIFF_RIGHT
if not (left and right) then return end
vim.cmd("edit " .. vim.fn.fnameescape(left))
vim.cmd("vsplit " .. vim.fn.fnameescape(right))
vim.wo.diff = true
vim.api.nvim_create_autocmd("CursorMoved", {
  callback = function()
    local row = vim.api.nvim_win_get_cursor(0)[1]
    print(os.date("!%Y-%m-%dT%H:%M:%SZ") .. "\t" .. row)
  end,
})