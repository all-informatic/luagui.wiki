**Creating a label**

```lua
require "gui"

local window = gui.create_window()
window.title = "Label Demo"

local label = window:add_label()
label.x = 10
label.y = 10
label.text = "Hello, world!"

gui.run()
```

**Enabling word wrap** _v3_

```lua
require 'gui'

local window = gui.create_window()
window.title = "Word Wrap Demo"

local label = window:add_label()
label.text = "This text is too long to fit on one line, but who cares!"
label.width = 100
label.word_wrap = true

gui.run()
```

**Destroying a label** _v3_

```lua
require "gui"

local window = gui.create_window()
window.title = "Destroy Demo"

local label = window:add_label()
label.text= "I won't be here for long."
label.y = 30

local button = window:add_button()
button.text = "Destroy!"

function button:on_click()
  label:destroy()
end

gui.run()
```