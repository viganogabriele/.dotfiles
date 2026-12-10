-- Keep window opacity stable when focus changes.
hl.config({ decoration = { active_opacity = 1.0, inactive_opacity = 1.0 } })
o.window(".*", { opacity = "1.0 1.0" })
