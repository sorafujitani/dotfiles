-- Split Pane Best Fit: cmd+enter -> shift+enter
rex.bind("shift+enter", "pane.split.auto")

rex.bind("shift+cmd+up", "client.tab.previous")
rex.bind("shift+cmd+down", "client.tab.next")

rex.bind("ctrl+cmd+left", "pane.split.left")
rex.bind("ctrl+cmd+right", "pane.split.right")
rex.bind("ctrl+cmd+up", "pane.split.up")
rex.bind("ctrl+cmd+down", "pane.split.down")

rex.bind("cmd+left", "pane.focus.left")
rex.bind("cmd+right", "pane.focus.right")
rex.bind("cmd+up", "pane.focus.up")
rex.bind("cmd+down", "pane.focus.down")

-- 各 agent harness の送信キーを cmd+enter に統一する (WezTerm と同じく ctrl+enter として送る)
rex.bind("cmd+enter", "pane.send_key", { key = "ctrl+enter" })

rex.action{
  name = "increase_sidebar_text_size",
  title = "Increase Sidebar Text Size One Step",
  run = function()
    rex.client.queue("client.setting.interface.window.sidebar_text_size", { increase = 1 })
  end,
}

rex.action{
  name = "apply_terminal_font_size",
  title = "Apply Terminal Font Size from Lua",
  run = function()
    rex.client.queue("client.setting.terminal.typography.size", { value = 17 })
  end,
}
