---@type LazySpec
return {
  {
    "Julian/lean.nvim",
    event = { "BufReadPre *.lean", "BufNewFile *.lean" },
    opts = {
      mappings = true,
    },
    init = function(plugin)
      local opts = require("lazy.core.plugin").values(plugin, "opts", false)
      vim.g.lean_config = vim.tbl_deep_extend("force", opts, vim.g.lean_config or {})
    end,
    config = function() end,
  },
}
