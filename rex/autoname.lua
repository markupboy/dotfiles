-- Names each session after the folder of its first tab.
-- Run with `rex do autoname.lua`; add dry=true to only print the changes.
local home = os.getenv("HOME")
local state_path = home .. "/.local/state/rex-autoname.json"

local function load_state()
  local f = io.open(state_path)
  if not f then return {} end
  local state = rex.json.decode(f:read("*a"))
  f:close()
  return state or {}
end

local function save_state(state)
  local f = assert(io.open(state_path, "w"))
  f:write(rex.json.encode(state))
  f:close()
end

local function first_tab_folder(view)
  local window = view.windows and view.windows[1]
  local layer = window and window.layers[1]
  local block = layer and layer.blocks[1]
  if not block then return end

  local reply = rex.block.call("com.superlogical.terminal", "pwd",
    { session_id = view.session_id, block_id = block.block_id })
  local path = reply and reply.pwd and reply.pwd:match("^file://[^/]*(/.*)$")
  if not path then return end
  path = path:gsub("%%(%x%x)", function(h) return string.char(tonumber(h, 16)) end)
  path = path:gsub("/+$", "")
  if path == home then return end
  local folder = path:match("[^/]+$")
  return folder and folder:gsub("^%.", "")
end

local state = load_state()

local function sync()
  local list = rex.call("session.list")
  if not list then return end

  local taken, changed = {}, false
  for _, s in ipairs(list.sessions) do taken[s.label] = true end

  for _, s in ipairs(list.sessions) do
    -- a label we didn't set means it was renamed by hand, so leave it alone
    local ours = state[s.session_id]
    if not ours or ours == s.label then
      local attached = rex.call("session.attach", { session_id = s.session_id })
      local view = attached and attached.view
      local folder = view and first_tab_folder(view)
      if folder then
        local name, n = folder, 1
        while name ~= s.label and taken[name] do
          n = n + 1
          name = folder .. "-" .. n
        end

        if rex.args.dry then
          print(s.label .. " -> " .. name)
        else
          if name ~= s.label then
            rex.call("session.set_label", { session_id = s.session_id, label = name })
            taken[name] = true
          end
          if ours ~= name then
            state[s.session_id] = name
            changed = true
          end
        end
      end
    end
  end

  if changed then save_state(state) end
end

sync()
if not rex.args.dry then rex.every(2, sync) end
