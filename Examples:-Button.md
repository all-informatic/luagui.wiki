**Creating a button**

```lua
require "gui"

local window = gui.create_window()
window.title = "Button Demo"

local button = window:add_button()
button.x = 10
button.y = 10
button.text = "OK"

gui.run()
```

**Responding to a button click**

```lua
require "gui"

local window = gui.create_window()
window.title = "Click Demo"

local button = window:add_button()
button.x = 10
button.y = 10
button.text = "OK"

function button:on_click()
  button.text = "You clicked?"
end

gui.run()
```

**Changing the alignment of text on a button** _v4_

```lua
require "gui"

local window = gui.create_window()
window.title = "Alignment Demo"

local button = window:add_button()
button.text = "Hello"
button.height = 100
button.alignment = "bottom left"

gui.run()
```
**Enabling word wrap** _v3_

```lua
require "gui"

local window = gui.create_window()
window.title = "Word Wrap Demo"

local button = window:add_button()
button.text = "This text is too long to fit on one line, but who cares!"
button.width = 100
button.height = 100
button.word_wrap = true

function button:on_click()
  button.word_wrap = not button.word_wrap
end

gui.run()
```

**Destroying a button** _v3_

```lua
require "gui"

local window = gui.create_window()
window.title = "Destroy Demo"

local button = window:add_button()
button.text = "Destroy!"

function button:on_click()
  button:destroy()
end

gui.run()
```