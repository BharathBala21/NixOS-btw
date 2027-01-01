hl.config({
    general = {
        gaps_in  = 10,
        gaps_out = 10,

        border_size = 0,

        -- col = {
        --     active_border   = { colors = {"rgba(33ccffee)", "rgba(00ff99ee)"}, angle = 45 },
        --     inactive_border = "rgba(595959aa)",
        -- },

        resize_on_border = false,

        allow_tearing = false,

        layout = "scrolling",
    },

    input = {
        touchpad = {
            natural_scroll = true
        }
    },

    misc = {
        force_default_wallpaper = 0,    -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo   = true, -- If true disables the random hyprland logo / anime girl background. :(
    },

    cursor={
        no_warps = true
    },

    layers = {
        allow_new_top_layers_over_existing_fullscreen = true, -- Set to false to make newly mapped top layers render below existing covering fullscreen window
    },

    xwayland = {
          force_zero_scaling = true;
        },


})
