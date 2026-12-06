-- Keybindings
rex.bind("ctrl+cmd+p", "session.previous")
rex.bind("ctrl+cmd+n", "session.next")
rex.bind("shift+cmd+r", "session.rename")
rex.bind("ctrl+cmd+r", "client.tab.rename")

-- GitHub dashboard: ghui in a floating pane covering most of the window (was Herdr's popup).
rex.action{
  name = "github_dashboard",
  title = "GitHub Dashboard",
  category = "Agents",
  run = function(ctx)
    rex.session.new_layer{
      bounds = { 0.05, 0.05, 0.9, 0.9 },
      focus = true,
      layout = { block = {
        flavor = "com.superlogical.terminal.shell",
        label = "ghui",
        options = { command = { "ghui" } },
      } },
    }
  end,
}
rex.bind("ctrl+cmd+g", "github_dashboard")

-- Open a URL from the focused pane: fzf over its scrollback, in a floating pane (tmux-fzf-url).
rex.action{
  name = "open_url",
  title = "Open URL from Pane",
  category = "Agents",
  run = function(ctx)
    rex.session.new_layer{
      bounds = { 0.2, 0.25, 0.6, 0.5 },
      focus = true,
      layout = { block = {
        flavor = "com.superlogical.terminal.shell",
        label = "urls",
        options = { command = { os.getenv("HOME") .. "/.local/bin/rex-urls", ctx.block_id } },
      } },
    }
  end,
}
rex.bind("ctrl+cmd+u", "open_url")
