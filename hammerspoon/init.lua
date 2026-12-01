local hyper = { "ctrl", "alt", "cmd", "shift" }

local event = hs.eventtap.event
local props = event.properties
local types = event.types

local activeTimer = nil

local function outerScreen(direction)
	local screens = hs.screen.allScreens()
	local selected = screens[1]

	for _, screen in ipairs(screens) do
		local f = screen:fullFrame()
		local sf = selected:fullFrame()

		if direction < 0 then
			if f.x < sf.x then
				selected = screen
			end
		else
			if (f.x + f.w) > (sf.x + sf.w) then
				selected = screen
			end
		end
	end

	return selected
end

local function switchComputer(direction)
	if activeTimer then
		activeTimer:stop()
		activeTimer = nil
	end

	local screen = outerScreen(direction)
	if not screen then
		return
	end

	local frame = screen:fullFrame()

	-- Jump almost to the outer edge first.
	local point = {
		x = direction < 0 and frame.x + 2 or frame.x + frame.w - 2,
		y = frame.y + frame.h / 2,
	}

	hs.mouse.absolutePosition(point)

	-- Then continuously "push" through the edge.
	local iterations = 0

	activeTimer = hs.timer.doEvery(0.01, function()
		iterations = iterations + 1

		local pos = hs.mouse.absolutePosition()

		local e = event.newMouseEvent(types.mouseMoved, pos)

		e:setProperty(props.mouseEventDeltaX, direction * 80)

		e:setProperty(props.mouseEventDeltaY, 0)

		e:post()

		-- ~500ms maximum push
		if iterations >= 50 then
			activeTimer:stop()
			activeTimer = nil
		end
	end)
end

hs.hotkey.bind(hyper, "[", function()
	switchComputer(-1)
end)

hs.hotkey.bind(hyper, "]", function()
	switchComputer(1)
end)
