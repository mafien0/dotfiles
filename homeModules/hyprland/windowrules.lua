local function rules(matches, effects)
  for _, match in ipairs(matches) do
    local rule = {match = match}
    for key, value in pairs(effects) do
      rule[key] = value
    end
    hl.window_rule(rule)
  end
end

local function lrules(matches, effects)
  for _, match in ipairs(matches) do
    local rule = {match = match}
    for key, value in pairs(effects) do
      rule[key] = value
    end
    hl.layer_rule(rule)
  end
end

-- Window rules --

hl.window_rule({
  name = "picture-in-picture",
  match = {title = "(?i)^picture[ _-]in[ _-]picture$"},
  float = true,
  pin = true,
  no_initial_focus = true,
  border_size = 0,
  no_shadow = true,
  rounding = 0,
  keep_aspect_ratio = true,
  move = {"monitor_w-window_w", "monitor_h-window_h"}, -- bottom-right
})
hl.window_rule({
  name = "discord-popout-pin",
  match = {
    initial_title = "(?i)Discord Popout",
  },
  float = true,
  pin = true,
  border_size = 0,
  no_shadow = true,
  rounding = 0,
})

hl.window_rule({
  name = "steam-notification-toast",
  match = {
    class = "(?i).*steam.*",
    title = "(?i)^notificationtoasts_[0-9]+_desktop$",
  },
  float = true,
  no_initial_focus = true,
  border_size = 0,
  no_shadow = true,
  move = {"monitor_w-window_w", "monitor_h-window_h"},
})

hl.window_rule({
  name = "qalculate",
  match = {class = "(?i)^qalculate-gtk$"},
  float = true,
  size = {794, 554},
})
hl.window_rule({
  name = "waywall-fullscreen",
  match = {class = "(?i)^waywall$"},
  fullscreen = true,
})

rules({
  {title = "(?i)terminal-popup"},
  {class = "(?i)popup"},
  {class = "(?i)waypaper"},
  {class = "(?i)^.*\\.satty$"},
  {class = "(?i)^dev\\.duxlabs\\.files$"},
  {class = "(?i)^imv$"},
  {class = "(?i)^org\\.xfce\\.mousepad$"},
  {class = "(?i)modrinth-app.*"},
  {class = "(?i)Bitwarden"},
  {class = "(?i)ninjabrainbot.*"},
  {class = "(?i)^.*\\.Celluloid$"},
  {class = "(?i)^.*\\.pwvucontrol$"},
  {class = "(?i)^.*\\.MissionCenter$"},
  {class = "(?i)^.*\\.Warehouse$"},
  {class = "(?i)^.*\\.Flatseal$"},
  {class = "(?i)^.*\\.devtoolbox$"},
  {class = "(?i)^.*\\.Bazaar$"},
  {class = "(?i)^.*\\.spider$"},
  {title = "(?i)[Ss]ave [Ff]ile"},
}, {
  float = true,
  size = {"monitor_w*0.8", "monitor_h*0.8"},
})

rules({
  {class = "(?i)org.gnome.*"},
}, {
  float = true,
})

rules({
  {title = "(?i)Welcome to.*"},
}, {
  float = true,
})

rules({
  {class = "(?i)md.obsidian.Obsidian"},
}, {
  no_screen_share = true,
})

-- Layer Rules --

-- https://wiki.hypr.land/useful-utilities/screen-sharing/
hl.window_rule({
    name = "xwayland-video-bridge-fixes",
    match = {
        class = "xwaylandvideobridge"
    },

    no_initial_focus = true,
    no_focus = true,
    no_anim = true,
    no_blur = true,
    max_size = {1,1},
    opacity = 0.0
})

lrules({
  -- DMS shell surfaces: launcher overlay, popouts, tray/context menus,
  -- notifications and toasts. Every DMS layer is namespaced `dms:*`.
  "^dms:spotlight(:.*)?$", -- launcher overlay + its full-screen clickcatcher
  "^dms:.*menu$", -- tray, dock, desktop, notification, bar-widget context menus
  "^dms:context-menu$", -- generic context menu host
  "^dms:.*popout$", -- bar popouts (process list, notification center, ...)
  "^dms:.*modal$", -- confirm/input/switch-user/notification-center dialogs
  "^dms:plugins:.*$", -- plugin popouts
  "^dms:(dash|control-center|app-launcher|power-menu|power-profiles|system-update|color-picker|keybinds|clipboard|filebrowser|qr-generator|mux|vpn|battery|layout|duration|icc-profile-info|bar-overflow|tray-overflow)$",
  "^dms:(settings|tooltip|osd|slideout|bluetooth-pairing|wifi-password|wifi-qrcode|control-center-widget-options|polkit-auth-surface)$",
  "^dms:(notification-popup|notification-center-popout|notification-center-modal|toast)$",
  "^dms:(dankisland|dankisland-dismiss|dankisland:dismiss)$", -- island/popout host
}, {
  no_anim = true,
  blur = true,
  ignore_alpha = 0.5,
})

lrules({{namespace = ".*"}}, {
  no_anim = true;
})


