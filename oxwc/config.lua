---@meta
-------------------------------------------------------------------------------
-- oxwc Configuration File
-------------------------------------------------------------------------------
-- This is the default configuration for oxwc, a dynamic window manager.
-- Edit this file and reload with Mod+Shift+R (no compilation needed)
--
-- For more information about configuring oxwc, see the documentation.
-- The Lua Language Server provides autocomplete and type checking.
-------------------------------------------------------------------------------

---Load type definitions for LSP
---@module 'oxwc'

-------------------------------------------------------------------------------
-- Variables
-------------------------------------------------------------------------------
-- Define your variables here for easy customization throughout the config.
-- This makes it simple to change keybindings, colors, and settings in one place.

-- Modifier key: "Mod4" is the Super/Windows key, "Mod1" is Alt
local modkey = "Mod4"

-- Terminal emulator command (defaults to alacritty)
local terminal = "st"

-- Color palette - customize these to match your theme
-- Alternatively you can import other files in here, such as
-- local colors = require("colors.lua") and make colors.lua a file
-- in the ~/.config/oxwc directory
local colors = {
	fg = "#bbbbbb",
	red = "#f7768e",
	bg = "#1a1b26",
	storm_bg = "#24283b",
	cyan = "#0db9d7",
	green = "#9ece6a",
	lavender = "#a9b1d6",
	light_blue = "#7aa2f7",
	grey = "#bbbbbb",
	blue = "#6dade3",
	purple = "#ad8ee6",
	ace_blue = "#8ba5c7",
	no = "#bbbbbbaa",
}

-- Workspace tags - can be numbers, names, or icons (requires a Nerd Font)
-- The number of tags is deduced from the size of this table (up to a max of 12).
-- The default is 9. To use more, add entries here and uncomment the matching
-- keybinds for tags 10-12 further down in this file.
local tags = { "1", "2", "3", "4", "5", "6", "7", "8", "9" }
-- local tags = { "1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12" } -- Example of 12 tags
--
-- local tags = { "", "󰓓", "󰕼", "", "󰟿", "", "󰂩", "", "󰣇" } -- Example of nerd font icon tags

-- Font for the status bar (use "fc-list" to see available fonts)
local bar_font = "JetBrainsMono Nerd Font Propo:style=Regular:size=11"

-- Define your blocks
-- Similar to widgets in qtile, or dwmblocks
local blocks = {
	oxwc.bar.block.ram({
		format = "Ram: {percent}%",
		interval = 5,
		color = colors.light_blue,
		underline = true,
		font = ACES04,
	}),
	oxwc.bar.block.static({
		text = "│",
		interval = 999999999,
		color = colors.ace_blue,
		underline = false,
	}),
	oxwc.bar.block.shell({
		format = "{} Arch-btw",
		command = "uname -r | cut -d- -f1",
		interval = 999999999,
		color = colors.light_blue,
		underline = true,
		font = ACES04,
	}),
	oxwc.bar.block.static({
		text = "│",
		interval = 999999999,
		color = colors.ace_blue,
		underline = false,
	}),
	oxwc.bar.block.datetime({
		format = "{}",
		date_format = "%a, %b %d - %H:%M",
		interval = 1,
		color = colors.light_blue,
		underline = true,
		font = ACES04,
	}),
	-- Uncomment to add battery status (useful for laptops)
	oxwc.bar.block.battery({
		format = "Bat: {}%",
		charging = "⚡ Bat: {}%",
		discharging = "- Bat: {}%",
		full = "✓ Bat: {}%",
		interval = 30,
		color = colors.green,
		underline = true,
		-- click: run a command when the block is clicked
		-- click = "alacritty -e btop",
		-- click = { command = "bluetui", floating = true },
	}),
};

-------------------------------------------------------------------------------
-- Basic Settings
-------------------------------------------------------------------------------
oxwc.set_terminal(terminal)
oxwc.set_modkey(modkey) -- This is for Mod + mouse binds, such as drag/resize
oxwc.set_tags(tags)

-- Set default layout (tiling by default)
oxwc.set_layout("tiling")

-------------------------------------------------------------------------------
-- Layouts
-------------------------------------------------------------------------------
-- Set custom symbols for layouts (displayed in the status bar)
-- Available layouts: "tiling", "floating" (floating), "grid", "monocle", "tabbed", "dwindle"
oxwc.set_layout_symbol("tiling", "[T]")
oxwc.set_layout_symbol("floating", "[F]")
oxwc.set_layout_symbol("tabbed", "[=]")
-- oxwc.set_layout_symbol("dwindle", "[\\]")

-- Example: bind dwindle (fibonacci) layout
-- oxwc.key.bind({ modkey }, "R", oxwc.layout.set("dwindle"))

-- Set default layout of specific tag (tag_index, layout_name)
-- Unset value uses oxwc.set_layout value
-- oxwc.set_tag_layout(1, "grid")

-- Set the default attach method, similar to the patches from dwm
-- Available methods: "aside" (default), "top", "bottom", "above", "below"
-- For example "above" makes new clients appear above the currently selected one
oxwc.set_attach_method("aside")

-------------------------------------------------------------------------------
-- Appearance
-------------------------------------------------------------------------------
-- Border configuration

-- Width in pixels
oxwc.border.set_width(2)
-- Color of focused window border
oxwc.border.set_focused_color(colors.ace_blue)
-- Color of unfocused window borders
oxwc.border.set_unfocused_color(colors.storm_bg)

-- Where floating windows spawn: "top-left", "top-center", "top-right",
-- "center-left", "center", "center-right", "bottom-left", "bottom-center", "bottom-right"
oxwc.set_floating_position("center")

-- Smart Enabled = No border if 1 window
oxwc.gaps.set_enabled(true)
oxwc.gaps.set_smart(false)
-- Inner gaps (horizontal, vertical) in pixels
oxwc.gaps.set_inner(12, 12)
-- Outer gaps (horizontal, vertical) in pixels
oxwc.gaps.set_outer(15, 15)


-- Input
oxwc.input.touchpad({ accel_profile = "flat"})

-------------------------------------------------------------------------------
-- Window Rules
-------------------------------------------------------------------------------
-- Rules allow you to automatically configure windows based on their properties
-- You can match windows by class, instance, title, or role
-- Available properties: floating, tag, fullscreen, etc.
--
-- Common use cases:
-- - Force floating for certain applications (dialogs, utilities)
-- - Send specific applications to specific workspaces
-- - Configure window behavior based on title or class

-- Examples (uncomment to use):
-- oxwc.rule.add({ instance = "gimp", floating = true })
-- oxwc.rule.add({ class = "Alacritty", tag = 9, focus = true })
-- oxwc.rule.add({ class = "firefox", title = "Library", floating = true })
oxwc.rule.add({ class = "steam", tag = 2 })
oxwc.rule.add({ class = "vlc", tag = 3 })
oxwc.rule.add({ class = "Discord", tag = 5 })
-- oxwc.rule.add({ instance = "mpv", floating = true })

-- To find window properties, use xprop and click on the window
-- WM_CLASS(STRING) shows both instance and class (instance, class)

-------------------------------------------------------------------------------
-- Status Bar Configuration
-------------------------------------------------------------------------------
-- Font configuration
oxwc.bar.set_font("ACES04:size=12")

-- Position configuration (top/bottom, top is default)
-- oxwc.bar.set_position("bottom")

-- Set your blocks here (defined above)
oxwc.bar.set_blocks(blocks)

-- Bar color schemes (for workspace tag display)
-- Parameters: foreground, background, border

-- Unoccupied tags
oxwc.bar.set_scheme_normal(colors.ace_blue, colors.bg, "#444444")
-- Occupied tags
oxwc.bar.set_scheme_occupied(colors.light_blue, colors.bg, colors.light_blue)
-- Currently selected tag
oxwc.bar.set_scheme_selected(colors.light_blue, colors.bg, colors.light_blue)
-- Urgent tags (windows requesting attention)
oxwc.bar.set_scheme_urgent(colors.red, colors.bg, colors.red)

-- Hide tags that have no windows and are not selected
-- oxwc.bar.set_hide_vacant_tags(true)

-------------------------------------------------------------------------------
-- Keybindings
-------------------------------------------------------------------------------
-- Keybindings are defined using oxwc.key.bind(modifiers, key, action)
-- Modifiers: {"Mod4"}, {"Mod1"}, {"Shift"}, {"Control"}, or combinations like {"Mod4", "Shift"}
-- Keys: Use uppercase for letters (e.g., "Return", "H", "J", "K", "L")
-- Actions: Functions that return actions (e.g., oxwc.spawn(), oxwc.client.kill())
--
-- A list of available keysyms can be found in the X11 keysym definitions.
-- Common keys: Return, Space, Tab, Escape, Backspace, Delete, Left, Right, Up, Down

-- Volume Controls
oxwc.key.bind({}, "XF86AudioRaiseVolume", oxwc.spawn("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 2%+"))
oxwc.key.bind({}, "XF86AudioLowerVolume", oxwc.spawn("wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%-"))
oxwc.key.bind({}, "XF86AudioMute", oxwc.spawn("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))

-- Basic window management
oxwc.key.bind({ modkey }, "Q", oxwc.spawn_terminal())
-- Launch Dmenu
oxwc.key.bind({ modkey }, "Space", oxwc.spawn({ "sh", "-c", "rofi -show drun" }))
-- launch Rofi-Power-Menu
oxwc.key.bind({ modkey, "Shift" }, "P",
	oxwc.spawn({ "sh", "-c", "rofi -show power-menu -modi power-menu:/home/awacs/.local/bin/rofi-power-menu" }))
-- Launch Rofi-Wifi-Menu
oxwc.key.bind({ modkey, "Shift" }, "W", oxwc.spawn({ "sh", "-c", "cd rofi-wifi-menu; zsh './rofi-wifi-menu.sh'" }))
-- Copy screenshot to clipboard
oxwc.key.bind({ modkey }, "S", oxwc.spawn({ "sh", "-c", "grim -g '$(slurp)' - | swappy -f -" }))
oxwc.key.bind({ modkey }, "C", oxwc.client.kill())

-- Keybind overlay - Shows important keybindings on screen
oxwc.key.bind({ modkey, "Shift" }, "Slash", oxwc.show_keybinds())

-- Window state toggles
oxwc.key.bind({ modkey, "Shift" }, "F", oxwc.client.toggle_fullscreen())
oxwc.key.bind({ modkey, "Shift" }, "Space", oxwc.client.toggle_floating())

-- Layout management
oxwc.key.bind({ modkey }, "F", oxwc.client.toggle_floating(), "Toggle floating")
oxwc.key.bind({ modkey }, "V", oxwc.layout.set("tiling"))
-- Cycle through layouts
oxwc.key.bind({ modkey }, "N", oxwc.layout.cycle())

-- Master area controls (tiling layout)

-- Decrease/Increase master area width
oxwc.key.bind({ modkey }, "H", oxwc.set_master_factor(-5))
oxwc.key.bind({ modkey }, "L", oxwc.set_master_factor(5))
-- Enable tiled resize mode: Mod+RMB drag adjusts mfact instead of floating
-- oxwc.tiled_resize_mode(true)
-- Increment/Decrement number of master windows
oxwc.key.bind({ modkey }, "I", oxwc.inc_num_master(1))
oxwc.key.bind({ modkey }, "P", oxwc.inc_num_master(-1))

-- Gaps toggle
oxwc.key.bind({ modkey }, "A", oxwc.toggle_gaps())
-- Bar toggle
oxwc.key.bind({ modkey }, "B", oxwc.toggle_bar())

-- Window manager controls
oxwc.key.bind({ modkey, "Shift" }, "Q", oxwc.quit())
oxwc.key.bind({ modkey, "Shift" }, "R", oxwc.restart())

-- Focus movement [1 for up in the stack, -1 for down]
oxwc.key.bind({ modkey }, "J", oxwc.client.focus_stack(1))
oxwc.key.bind({ modkey }, "K", oxwc.client.focus_stack(-1))

-- Window movement (swap position in stack)
oxwc.key.bind({ modkey, "Shift" }, "J", oxwc.client.move_stack(1))
oxwc.key.bind({ modkey, "Shift" }, "K", oxwc.client.move_stack(-1))

-- Multi-monitor support

-- Focus next/previous Monitors
oxwc.key.bind({ modkey }, "Comma", oxwc.monitor.focus(-1))
oxwc.key.bind({ modkey }, "Period", oxwc.monitor.focus(1))
-- Move window to next/previous Monitors
oxwc.key.bind({ modkey, "Shift" }, "Comma", oxwc.monitor.tag(-1))
oxwc.key.bind({ modkey, "Shift" }, "Period", oxwc.monitor.tag(1))

-- Warp the cursor to the focused monitor when switching monitors
-- oxwc.monitor.warp_cursor(true)
-- Warp the cursor along when sending a window to another monitor
-- oxwc.monitor.warp_cursor_on_send(true)

-- Workspace (tag) navigation
-- Switch to workspace N (tags are 0-indexed, so tag "1" is index 0)
oxwc.key.bind({ modkey }, "1", oxwc.tag.view(0))
oxwc.key.bind({ modkey }, "2", oxwc.tag.view(1))
oxwc.key.bind({ modkey }, "3", oxwc.tag.view(2))
oxwc.key.bind({ modkey }, "4", oxwc.tag.view(3))
oxwc.key.bind({ modkey }, "5", oxwc.tag.view(4))
oxwc.key.bind({ modkey }, "6", oxwc.tag.view(5))
oxwc.key.bind({ modkey }, "7", oxwc.tag.view(6))
oxwc.key.bind({ modkey }, "8", oxwc.tag.view(7))
oxwc.key.bind({ modkey }, "9", oxwc.tag.view(8))
-- Tags 10-12 (opt-in): set 12 tags above, then pick keys you like and uncomment.
-- oxwc.key.bind({ modkey }, "0", oxwc.tag.view(9))
-- oxwc.key.bind({ modkey }, "minus", oxwc.tag.view(10))
-- oxwc.key.bind({ modkey }, "equal", oxwc.tag.view(11))

-- Move focused window to workspace N
oxwc.key.bind({ modkey, "Shift" }, "1", oxwc.tag.move_to(0))
oxwc.key.bind({ modkey, "Shift" }, "2", oxwc.tag.move_to(1))
oxwc.key.bind({ modkey, "Shift" }, "3", oxwc.tag.move_to(2))
oxwc.key.bind({ modkey, "Shift" }, "4", oxwc.tag.move_to(3))
oxwc.key.bind({ modkey, "Shift" }, "5", oxwc.tag.move_to(4))
oxwc.key.bind({ modkey, "Shift" }, "6", oxwc.tag.move_to(5))
oxwc.key.bind({ modkey, "Shift" }, "7", oxwc.tag.move_to(6))
oxwc.key.bind({ modkey, "Shift" }, "8", oxwc.tag.move_to(7))
oxwc.key.bind({ modkey, "Shift" }, "9", oxwc.tag.move_to(8))
-- oxwc.key.bind({ modkey, "Shift" }, "0", oxwc.tag.move_to(9))
-- oxwc.key.bind({ modkey, "Shift" }, "minus", oxwc.tag.move_to(10))
-- oxwc.key.bind({ modkey, "Shift" }, "equal", oxwc.tag.move_to(11))

-- Combo view (view multiple tags at once) {argos_nothing}
-- Example: Mod+Ctrl+2 while on tag 1 will show BOTH tags 1 and 2
--oxwc.key.bind({ modkey, "Control" }, "1", oxwc.tag.toggleview(0))
--oxwc.key.bind({ modkey, "Control" }, "2", oxwc.tag.toggleview(1))
--oxwc.key.bind({ modkey, "Control" }, "3", oxwc.tag.toggleview(2))
--oxwc.key.bind({ modkey, "Control" }, "4", oxwc.tag.toggleview(3))
--oxwc.key.bind({ modkey, "Control" }, "5", oxwc.tag.toggleview(4))
--oxwc.key.bind({ modkey, "Control" }, "6", oxwc.tag.toggleview(5))
--oxwc.key.bind({ modkey, "Control" }, "7", oxwc.tag.toggleview(6))
--oxwc.key.bind({ modkey, "Control" }, "8", oxwc.tag.toggleview(7))
--oxwc.key.bind({ modkey, "Control" }, "9", oxwc.tag.toggleview(8))
-- oxwc.key.bind({ modkey, "Control" }, "0", oxwc.tag.toggleview(9))
-- oxwc.key.bind({ modkey, "Control" }, "minus", oxwc.tag.toggleview(10))
-- oxwc.key.bind({ modkey, "Control" }, "equal", oxwc.tag.toggleview(11))

-- Multi tag (window on multiple tags)
-- Example: Mod+Ctrl+Shift+2 puts focused window on BOTH current tag and tag 2
--oxwc.key.bind({ modkey, "Control", "Shift" }, "1", oxwc.tag.toggletag(0))
--oxwc.key.bind({ modkey, "Control", "Shift" }, "2", oxwc.tag.toggletag(1))
--oxwc.key.bind({ modkey, "Control", "Shift" }, "3", oxwc.tag.toggletag(2))
--oxwc.key.bind({ modkey, "Control", "Shift" }, "4", oxwc.tag.toggletag(3))
--oxwc.key.bind({ modkey, "Control", "Shift" }, "5", oxwc.tag.toggletag(4))
--oxwc.key.bind({ modkey, "Control", "Shift" }, "6", oxwc.tag.toggletag(5))
--oxwc.key.bind({ modkey, "Control", "Shift" }, "7", oxwc.tag.toggletag(6))
--oxwc.key.bind({ modkey, "Control", "Shift" }, "8", oxwc.tag.toggletag(7))
--oxwc.key.bind({ modkey, "Control", "Shift" }, "9", oxwc.tag.toggletag(8))
-- oxwc.key.bind({ modkey, "Control", "Shift" }, "0", oxwc.tag.toggletag(9))
-- oxwc.key.bind({ modkey, "Control", "Shift" }, "minus", oxwc.tag.toggletag(10))
-- oxwc.key.bind({ modkey, "Control", "Shift" }, "equal", oxwc.tag.toggletag(11))
-- in ~/.config/oxwc/config.lua

-------------------------------------------------------------------------------
-- Advanced: Keychords
-------------------------------------------------------------------------------
-- Keychords allow you to bind multiple-key sequences (like Emacs or Vim)
-- Format: {{modifiers}, key1}, {{modifiers}, key2}, ...
-- Example: Press Mod4+Space, then release and press T to spawn a terminal
oxwc.key.chord({
	{ { modkey }, "Space" },
	{ {},         "T" }
}, oxwc.spawn_terminal())

-------------------------------------------------------------------------------
-- Autostart
-------------------------------------------------------------------------------
-- Commands to run once when oxwc starts
-- Uncomment and modify these examples, or add your own

-- oxwc.autostart("picom")
oxwc.autostart("swaybg -i ~/Pictures/Wallpapers/dune-wars.jpg")
oxwc.autostart("dunst")
oxwc.autostart({ "oxwc-bar" })
--oxwc.autostart("XCURSOR")
oxwc.autostart("/usr/lib/polkit-kde-authentication-agent-1")
-- oxwc.autostart("nm-applet")
