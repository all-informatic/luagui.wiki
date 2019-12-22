**Creating an Open File dialog**

```lua
require "gui"

local window = gui.create_window()
window.title = "Open File Dialog Demo"
    
local file_dialog = window:create_file_dialog()
file_dialog:open()
    
gui.run()
```

**Creating a Save File dialog**

```lua
require "gui"

local window = gui.create_window()
window.title = "Save File Dialog Demo"
    
local file_dialog = window:create_file_dialog()
file_dialog:save()
    
gui.run()
```

**Opening the file that has been selected in a file dialog**

```lua
require "gui"

local window = gui.create_window()
window.title = "Open File Demo"
    
local text_box = window:add_text_box()
text_box.multiline = true
text_box.width = window.width
text_box.height = window.height
    
local file_dialog = window:create_file_dialog()
if file_dialog:open() then
  local file = io.open(file_dialog.file_name)
  text_box.text = file:read("*a")
  file:close()
end
    
gui.run()
```

**Saving to a file that has been selected in the file dialog**

```lua
require "gui"

local window = gui.create_window()
window.title = "Save File Demo"

local file_dialog = window:create_file_dialog()
if file_dialog:save() then
  local file = io.open(file_dialog.file_name, "w")
  file:write("Remember: save early, save often!")
  file:close()
end

gui.run()
```

**Filtering the files in a file dialog**

```lua
require "gui"

local window = gui.create_window()
window.title = "Filter Demo"
    
local file_dialog = window:create_file_dialog()
file_dialog.filters = {
  { "Text files", "*.txt" },
  { "Image files", "*.jpg", "*.png", "*.gif" },
  { "All files", "*.*" }
}
    
file_dialog:open()
    
gui.run()
```