-- Split Pane Best Fit: cmd+enter -> shift+enter
rex.bind("shift+enter", "pane.split.auto")

-- 各 agent harness の送信キーを cmd+enter に統一する (WezTerm と同じく ctrl+enter として送る)
rex.bind("cmd+enter", "pane.send_key", { key = "ctrl+enter" })
