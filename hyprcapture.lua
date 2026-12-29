hl.config({
	plugin = {
		hyprcapture = {
			default_mode = "region", -- open()/open_editor() default
			save = true, -- write screenshots to save_dir
			clipboard = true, -- copy screenshots/recordings to clipboard
			save_dir = "$XDG_PICTURES_DIR/Screenshots",
			record_save_dir = "$XDG_VIDEOS_DIR/Screenrecords",
			record_format = "mp4",
			record_audio = "off", -- off|system|microphone|mix
		},
	},
})

hl.bind("Print", function()
	hl.plugin.hyprcapture.open()
end, { description = "Screenshot (region/fusion)" })

hl.bind("SUPER + Print", function()
	hl.plugin.hyprcapture.open_editor()
end, { description = "Screenshot with annotation editor" })

hl.bind("SHIFT + Print", function()
	hl.plugin.hyprcapture.open("fullscreen")
end, { description = "Fullscreen screenshot" })

hl.bind("CTRL + Print", function()
	hl.plugin.hyprcapture.open("window")
end, { description = "Window screenshot" })

hl.bind("ALT + Print", function()
	hl.plugin.hyprcapture.record_toggle()
end, { description = "Start/stop screen recording (overlay to choose target)" })
