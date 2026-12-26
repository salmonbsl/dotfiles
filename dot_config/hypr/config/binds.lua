local mainMod = "SUPER"

hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd("ghostty"))
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())

local dirs = {
	h = "left",
	j = "down",
	k = "up",
	l = "right",
}
for key, dir in pairs(dirs) do
	-- Focus
	hl.bind(mainMod .. " + " .. string.upper(key), hl.dsp.focus({ direction = dir }))

	--Move Window
	hl.bind(mainMod .. " + SHIFT + " .. string.upper(key), hl.dsp.window.move({ direction = dir }))
end

-- Workspace
hl.bind(mainMod .. " + CTRL + H", hl.dsp.focus({ workspace = "-1" }))
hl.bind(mainMod .. " + CTRL + L", hl.dsp.focus({ workspace = "+1" }))

-- Move Window to Workspace
hl.bind(mainMod .. " + CTRL + SHIFT + H", hl.dsp.window.move({ workspace = "-1" }))
hl.bind(mainMod .. " + CTRL + SHIFT + L", hl.dsp.window.move({ workspace = "+1" }))

-- Special Workspace (scratchpad)
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special" }))
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special())

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Cycle through windows
hl.bind(mainMod .. " + TAB", hl.dsp.exec_cmd("noctalia msg window-switcher hold"))

