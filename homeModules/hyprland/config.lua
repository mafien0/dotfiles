local nix = require("nix")

hl.monitor({
  output = "HDMI-A-1",
  mode = "1920x1080@144",
  position = "auto",
  scale = 1,
})

hl.config({
  misc = {
    force_default_wallpaper = 0,
    disable_hyprland_logo = true,
    middle_click_paste = false,
  },
  cursor = {
    warp_on_monitor_change = true,
  },
  xwayland = {
    force_zero_scaling = true,
  },
})

hl.on("hyprland.start", function()
  hl.exec_cmd(nix.dms .. " run")
  hl.exec_cmd(nix.fileManager .. " run --session --hidden --keep-running")

  -- SDL3 apps (e.g. Minecraft 26.3+) tag clipboard offers with application/x-sdl3-source-id.
  -- wl-clip-persist re-offers that tag and SDL mistakes the persisted copy for its own recursive
  -- offer, dropping it (paste inside the same app returns empty). Skip SDL-tagged offers;
  -- cliphist still records them in history, and recalling from there re-owns the clipboard.
  hl.exec_cmd(
    nix.wlClipPersist
      .. " --clipboard regular"
      .. " --all-mime-type-regex '(?i)^(?!application/x-sdl3-source-id$).+'"
  )
  hl.exec_cmd(nix.wlPaste .. " --type text --watch " .. nix.cliphist .. " store")
  hl.exec_cmd(nix.wlPaste .. " --type image --watch " .. nix.cliphist .. " store")
end)
