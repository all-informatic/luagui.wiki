**Adding a menu to the menu bar**

```lua
require "gui"

local window = gui.create_window()
window.title = "Menu Demo"

window.menu_bar:add_menu("&File")

gui.run()
```

**Adding a menu item to a menu**

```lua
require "gui"

local window = gui.create_window()
window.title = "Menu Item Demo"

local file_menu = window.menu_bar:add_menu("&File")
file_menu:add_item("E&xit")

gui.run()
```

**Adding a separator to a menu** _v4_

```lua
require "gui"

local window = gui.create_window()
window.title = "Separator Demo"

local file_menu = window.menu_bar:add_menu("&File")
file_menu:add_item("&New")
file_menu:add_separator()
file_menu:add_item("E&xit")

gui.run()
```

**Responding to selecting a menu item**

```lua
require "gui"

local window = gui.create_window()
window.title = "Select Demo"

local file_menu = window.menu_bar:add_menu("&File")
local exit_menu_item = file_menu:add_item("E&xit")
    
function exit_menu_item:on_select()
  window:close()
end

gui.run()
```