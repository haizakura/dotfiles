-- Scrollback (Kitty's show_scrollback)
rex.bind("cmd+f", "pane.copy_mode.enter")

-- Open a shell to the right in the foreground process's directory.
rex.action{
    name = "split_cwd",
    title = "Split Right in Current Directory",
    run = function(ctx)
        local process = rex.block.call("com.superlogical.terminal", "process", {
            block_id = ctx.block_id,
        })
        local cwd = process and process.foreground and process.foreground.cwd
        local split, err = rex.session.new_split{
            anchor_id = ctx.block_id,
            direction = "horizontal",
            side = "after",
            focus = true,
            layout = rex.layout.block{
                flavor = "com.superlogical.terminal.shell",
                options = { cwd = cwd },
            },
        }
        if err then error(err, 0) end
        return split
    end,
}

-- Panes
rex.bind("alt+n", "split_cwd")
rex.bind("alt+p>x", "pane.close")
rex.bind("alt+j", "pane.focus_next")
rex.bind("alt+k", "pane.focus_previous")

-- Tabs
rex.bind("alt+t>n", "client.tab.new")
rex.bind("alt+t>x", "client.tab.close")
rex.bind("alt+l", "client.tab.next")
rex.bind("alt+h", "client.tab.previous")
rex.bind("alt+o", "client.tab.move.forward")
rex.bind("alt+i", "client.tab.move.backward")
rex.bind("alt+t>r", "client.tab.rename")
