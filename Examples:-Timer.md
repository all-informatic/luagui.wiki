**Running a timer**

```lua
require "gui"

local window = gui.create_window()
window.title = "Timer Demo"

local timer = gui.create_timer()
timer.interval = 1
timer:start()

local label = window:add_label()
local counter = 0

function timer:on_tick()
  counter = counter + 1
  label.text = counter
end

gui.run()
```

**Animating using a timer**

```lua
require "gui"

local window = gui.create_window()
window.title = "Timer Demo"

local label = window:add_label()
label.text = "Look at me go!"

local timer = gui.create_timer()
timer.interval = 0.02
timer:start()

local speed = 50

function timer:on_tick(delta_time)
  label.x = label.x + speed * delta_time
end

gui.run()
```