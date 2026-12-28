
local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})


hl.window_rule({ match = { class = "zen-beta" }, scrolling_width = 1})

hl.window_rule({ match = { class = "zen-beta", title = "Settings" }, float = true })

hl.window_rule({ match = { class = "zen-beta", initial_title = "Little Zen" }, float = true })

hl.window_rule({match = {class = "dev.zed.Zed"}, scrolling_width = 0.7})

hl.window_rule({match = {class = "mpv"}, float = true, persistent_size = true})

hl.window_rule({ match = { class = "sonora" }, opacity = 1 })

hl.window_rule({ match = { class = "steam", initial_title = "Steam" }, scrolling_width = 0.8 })

hl.window_rule({ match = { class = "steam", initial_title = "Friends List" }, float = true, persistent_size = true })

hl.window_rule({match = {class = "kitty"}, scrolling_width = 0.5})

-- blur only sonora
-- hl.window_rule({match = {class = "negative:sonora"}, no_blur = true})
