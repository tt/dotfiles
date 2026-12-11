function check(_, err)
  if err ~= nil then
    error(err, 0)
  end
end

local function file_url_path(url)
  local path = url:match("^file://[^/]*(/.*)$")
  if path == nil then
    return nil
  end
  return (path:gsub("%%(%x%x)", function(h)
    return string.char(tonumber(h, 16))
  end))
end

-- Open `command` in a floating layer labelled `label`. If such a layer already
-- exists, focus it instead (un-minimizing it if needed).
local function float_tool(ctx, label, command)
  local view, verr = rex.session.view({})
  check(view, verr)
  for _, window in ipairs(view.windows or {}) do
    for _, layer in ipairs(window.layers or {}) do
      if layer.kind ~= "tiled" then
        for _, block in ipairs(layer.blocks or {}) do
          if block.label == label then
            local res, err = rex.session.set_layer_state({
              layer_id = layer.layer_id,
              state = "normal",
              focus = true,
            })
            check(res, err)
            return
          end
        end
      end
    end
  end

  local dir
  local pwd = rex.block.call("com.superlogical.terminal", "pwd", { block_id = ctx.block_id })
  if pwd ~= nil and pwd.pwd ~= nil then
    dir = file_url_path(pwd.pwd)
  end
  local layer, err = rex.session.new_layer({
    bounds = { 0.05, 0.05, 0.9, 0.9 },
    focus = true,
    layout = rex.layout.block({
      flavor = "com.superlogical.terminal.shell",
      label = label,
      options = { command = command, cwd = dir },
    }),
  })
  check(layer, err)
end

rex.action({
  name = "tig_float",
  title = "Open Tig in Floating Layer",
  category = "Workflows",
  run = function(ctx, args)
    float_tool(ctx, "tig", { "tig" })
  end,
})

rex.action({
  name = "lazygit_float",
  title = "Open Lazygit in Floating Layer",
  category = "Workflows",
  run = function(ctx, args)
    float_tool(ctx, "lazygit", { "lazygit" })
  end,
})
