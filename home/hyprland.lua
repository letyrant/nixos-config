-- Configuration de Hyprland. Documentation : https://wiki.hypr.land/
-- SUPER est la touche « Windows ».

hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

hl.config({
    general = { gaps_in = 5, gaps_out = 10, border_size = 2, layout = "dwindle" },
    decoration = { rounding = 8 },
    dwindle = { preserve_split = true },
    input = {
        kb_layout = "fr",
        follow_mouse = 1,
        touchpad = { natural_scroll = true },
    },
})

local mod = "SUPER"
-- « uwsm app » lance chaque application dans sa propre unité systemd.
local function app(commande)
    return hl.dsp.exec_cmd("uwsm app -- " .. commande)
end

-- Applications
hl.bind(mod .. " + Return", app("kitty"))
hl.bind(mod .. " + D", app("fuzzel"))
hl.bind(mod .. " + B", app("firefox"))
hl.bind(mod .. " + SHIFT + S", hl.dsp.exec_cmd("grim -g \"$(slurp)\" - | wl-copy"))

-- Fenêtres
hl.bind(mod .. " + C", hl.dsp.window.close())
hl.bind(mod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
for _, direction in ipairs({ "left", "right", "up", "down" }) do
    hl.bind(mod .. " + " .. direction, hl.dsp.focus({ direction = direction }))
    hl.bind(mod .. " + SHIFT + " .. direction, hl.dsp.window.move({ direction = direction }))
end

-- Espaces de travail 1 à 10. En AZERTY, la rangée des chiffres produit « & é " ' » :
-- on désigne donc les touches par leur code physique (10 à 19).
for i = 1, 10 do
    local touche = "code:" .. (i + 9)
    hl.bind(mod .. " + " .. touche, hl.dsp.focus({ workspace = i }))
    hl.bind(mod .. " + SHIFT + " .. touche, hl.dsp.window.move({ workspace = i }))
end

-- Son et luminosité
local repete = { locked = true, repeating = true }
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), repete)
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), repete)
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set 5%+"), repete)
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"), repete)

-- Quitter la session
hl.bind(mod .. " + SHIFT + M", hl.dsp.exec_cmd("uwsm stop"))
