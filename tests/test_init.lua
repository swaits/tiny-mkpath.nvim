local T = MiniTest.new_set()
local eq = MiniTest.expect.equality

T["setup"] = MiniTest.new_set()

T["setup"]["creates augroup"] = function()
  local groups = vim.api.nvim_get_autocmds({ group = "tiny-mkpath" })
  eq(#groups > 0, true)
end

T["setup"]["is idempotent"] = function()
  require("tiny-mkpath").setup()
  require("tiny-mkpath").setup()
  local groups = vim.api.nvim_get_autocmds({ group = "tiny-mkpath" })
  eq(#groups > 0, true)
end

return T
