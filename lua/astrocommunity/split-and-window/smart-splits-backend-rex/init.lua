local backend = "smart-splits-backend-rex"
return {
  "smart-splits-nvim/smart-splits.nvim",
  opts = function(_, opts)
    if not opts.mux then opts.mux = {} end
    local prev_backend = opts.mux.backend
    if type(prev_backend) == "table" then
      table.insert(prev_backend, 1, backend)
    elseif type(prev_backend) == "string" then
      opts.mux.backend = { backend, prev_backend }
    elseif type(prev_backend) == "function" then
      opts.mux.backend = function()
        local selected = prev_backend()
        if selected == nil then
          return { backend }
        elseif selected[1] then
          table.insert(selected, 1, backend)
          return selected
        else
          return { backend, selected }
        end
      end
    else
      opts.mux.backend = { backend }
    end
  end,
  specs = {
    { "rawnly/smart-splits-backend-rex", lazy = true, opts = {} },
  },
}
