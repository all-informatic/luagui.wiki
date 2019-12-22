**Creating a text box**

```lua
require "gui"

local window = gui.create_window()
window.title = "Text Box Demo"
    
local text_box = window:add_text_box()
text_box.x = 8
text_box.y = 8
text_box.width = 150
    
gui.run()
```

**Creating a multiline textbox**

```lua
require "gui"

local window = gui.create_window()
window.title = "Multiline Demo"
    
local text_box = window:add_text_box()
text_box.multiline = true
text_box.x = 8
text_box.y = 8
text_box.width = 150
text_box.height = 200
    
gui.run()
```

**Enabling word wrap**

```lua
require "gui"

local window = gui.create_window()
window.title = "Word Wrap Demo"
    
local text_box = window:add_text_box()
text_box.multiline = true
text_box.word_wrap = true
text_box.x = 8
text_box.y = 8
text_box.width = 150
text_box.height = 200
    
gui.run()
```

**Changing the text in a text box**

```lua
require "gui"

local window = gui.create_window()
window.title = "Text Changed Demo"
    
local text_box = window:add_text_box()
text_box.multiline = true
text_box.width = 250
text_box.height = 100
text_box.text = "It was many and many a year ago,\nIn a kingdom by the sea."
    
gui.run()
```

**Responding to a text change**

```lua
require "gui"

local window = gui.create_window()
window.title = "Text Changed Demo"
    
local label = window:add_label()
local text_box = window:add_text_box()
text_box.y = 16
    
function text_box:on_text_changed()
  label.text = text_box.text
end
    
gui.run()
```

**Giving a text box focus** _v4_

```lua
require "gui"

local window = gui.create_window()
window.title = "Focus Demo"

local text_box = window:add_text_box()
local button = window:add_button()
button.y = text_box.height
button.text = "Focus"

function button:on_click()
  text_box:focus()
end

gui.run()
```

**Selecting text in a text box** _v5_

```lua
require "gui"

local window = gui.create_window()
window.title = "Selection Demo"

local text_box = window:add_text_box()
text_box.text = "One, two, many"
text_box.selection.from = 6
text_box.selection.to = 8

gui.run()
```

**Selecting all text in a text box** _v5_

```lua
require "gui"

local window = gui.create_window()
window.title = "Select All Demo"

local text_box = window:add_text_box()
text_box.text = "One, two, many"
text_box.selection = { from = 1, to = #text_box.text }

gui.run()
```

**Replacing selected text** _v5_

```lua
require "gui"

local window = gui.create_window()
window.title = "Replace Demo"

local text_box = window:add_text_box()
text_box.text = "One, two, many"
text_box.selection = {
  from = 4,
  to = 9,
  text = " too"
}

gui.run()
```

**Destroying a text box** _v3_

```lua
require "gui"

local window = gui.create_window()
window.title = "Destroy Demo"

local text_box = window:add_button()
text_box.y = 30
text_box.text = "Goodbye, cruel world."

local button = window:add_button()
button.text = "Destroy!"

function button:on_click()
  text_box:destroy()
end

gui.run()
```