local function leader(key, action, args)
  rex.bind("ctrl+a>" .. key, action, args)
end

-- global
leader("p", "client.palette.toggle")

-- sessions
leader("n", "session.new")
leader("shift+n", "session.new.on_host")
leader("cmd+k", "session.switch")
leader("cmd+shift+w", "session.undo_close")

-- tabs
leader("t", "client.tab.new")
leader("w", "client.tab.close")
leader("]", "client.tab.next")
leader("[", "client.tab.previous")

for i = 1, 8 do
  leader(i, "client.tab.goto", { index = i })
end

leader(9, "client.tab.goto", { index = 0 })

leader("shift+[", "client.tab.move.backward")
leader("shift+]", "client.tab.move.forward")
leader("alt+u", "client.tab.unread")

-- panes
leader("v", "pane.split.right")
leader("shift+v", "pane.split.left")
leader("-", "pane.split.down")
leader("shift+-", "pane.split.up")
leader("h", "pane.focus.left")
leader("j", "pane.focus.down")
leader("k", "pane.focus.up")
leader("l", "pane.focus.right")
leader("z", "pane.zoom")
leader("alt+f", "pane.float")

rex.action{
  name  = "autoname",
  title = "Name Sessions After Folders",
  run   = function()
    local home = os.getenv("HOME")
    local cli = home .. "/Library/Application Support/com.superlogical.rex/RexServer"
      .. "/Versions/Current/Rex Server.app/Contents/MacOS/rex"
    local r, err = rex.exec({ cli, "do", home .. "/.config/rex/autoname.lua" })
    if not r then error(err, 0) end
    if not r.ok then error(r.stderr, 0) end
  end,
}
leader("r", "autoname")
