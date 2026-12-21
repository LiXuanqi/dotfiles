-- TODO: Once Rex supports setting font family, size, and style directly in init.lua,
-- replace this action with those settings and remove the manual step from README.md.
-- Run "Apply JetBrains Mono font" from the Rex command palette after installing the Brewfile.
rex.action {
    name = "apply_jetbrains_mono",
    title = "Apply JetBrains Mono font",
    run = function()
        rex.client.queue("client.setting.terminal.typography.font", { value = "JetBrainsMono Nerd Font Mono" })
        rex.client.queue("client.setting.terminal.typography.size", { value = 14 })
        rex.client.queue("client.setting.terminal.typography.style", { value = "Regular" })
    end,
}
