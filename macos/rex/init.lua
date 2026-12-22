-- TODO: Replace this action and the manual README step when Rex supports
-- setting the theme and font directly in init.lua.
rex.action {
    name = "apply_rex_appearance",
    title = "Apply Rex appearance",
    run = function()
        rex.client.queue("client.appearance.switch_mode", { mode = "dark" })
        rex.client.queue("client.theme.change", { name = "Merino Dark" })
        rex.client.queue("client.setting.terminal.typography.font", { value = "JetBrainsMono Nerd Font Mono" })
        rex.client.queue("client.setting.terminal.typography.size", { value = 14 })
        rex.client.queue("client.setting.terminal.typography.style", { value = "Regular" })
    end,
}
