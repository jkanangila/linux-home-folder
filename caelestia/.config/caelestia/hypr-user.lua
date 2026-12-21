-- ==========================================
-- Caelestia: Custom Special Workspaces
-- ==========================================

-- Special workspace toggles
-- Existing defaults SUPER + M and SUPER + D
-- are preserved.

-- Notes
hl.bind("SUPER + ALT + N", hl.dsp.exec_cmd("caelestia toggle notes"))

-- Files
hl.bind("SUPER + ALT + E", hl.dsp.exec_cmd("caelestia toggle files"))

-- Secrets
hl.bind("SUPER + ALT + K", hl.dsp.exec_cmd("caelestia toggle secrets"))

-- ==========================================
-- Window rules
-- ==========================================

-- Notes
hl.window_rule({
	match = { class = "^(obsidian)$" },
	workspace = "special:notes",
})

-- Communication
hl.window_rule({
	match = { class = "^(com.rtosta.zapzap)$" },
	workspace = "special:communication",
})
--
-- File manager
hl.window_rule({
	match = { class = "^(dolphin)$" },
	workspace = "special:files",
})

-- secrets
-- File manager
hl.window_rule({
	match = { class = "^(org.keepassxc.KeePassXC)$" },
	workspace = "special:secrets",
})

-- ==========================================
-- Decoration & Blur Overrides
-- ==========================================

-- hl.config({
-- 	decoration = {
-- 		blur = {
-- 			new_optimizations = true,
-- 			vibrancy = 0.2,
-- 		},
-- 	},
-- })
