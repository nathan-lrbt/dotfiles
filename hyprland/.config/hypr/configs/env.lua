--- Theme ---
hl.env("GTK_THEME", "Catppuccin-Mauve-Dark-Macchiato")
hl.env("GTK_APPLICATION_PREFER_DARK_THEME", "1")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")

--- Cursor ---
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "phinger-cursors-dark")
hl.env("XCURSOR_SIZE", "24")

--- GTK2 Support ---
hl.env("GTK2_RC_FILES", "$HOME/.config/gtk-2.0/gtkrc")

--- Qt (use GTK theme) ---
hl.env("QT_QPA_PLATFORMTHEME", "gtk")
hl.env("QT_STYLE_OVERRIDE", "Adwaita-dark")

--- GDK scaling / DPI ---
hl.env("GDK_SCALE", "1")
hl.env("GDK_DPI_SCALE", "1")

--- Ensure apps launched from launchers follow this ---
hl.env("DESKTOP_SESSION", "hyprland")

-- remove env prefix in prompt
hl.env("CONDA_CHANGEPS1", "false")

hl.env("ELECTRON_OZONE_PLATFORM_HINT", "wayland")
