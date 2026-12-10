local function leader(key, action, args)
  rex.bind("ctrl+a>" .. key, action, args)
end

-- global
leader("p", "client.palette.toggle")

-- sessions
leader("n", "session.new")
leader("shift+n", "session.new.on_host")
leader("cmd+k", "session.switch")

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
