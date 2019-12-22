#Window

A window with an entry in the task bar. Normally, you only have one of these in your application.

##Members

property | description
---------|------------
`background_color` | The background color of the window's inside, given as red, green, blue values. Example: window.background_color = {1, 0, 0.5} 
`cursor` | The mouse cursor you see when the cursor is inside the window. Valid values are `arrow`, `right arrow`, `hand`, `magnifier`, `no entry`, `question`, `size sinister`, `size baroque`, `size horizontal`, `size vertical`, `move`, `wait`, and `wait arrow`. _v4_
`height` | The height of the inside of the window in pixels.
`menu_bar` | The window's [menu bar](./Reference:-Menu-bar).
`resizable` | `true` if the user can resize the window, `false` if the size of the window is fixed.
`title` | The text that is shown in the window's title bar.
`width` | The width of the inside of the window in pixels.
`x` | The window's x-coordinate in pixels relative to the screen.
`y` | The window's y-coordinate in pixels relative to the screen.

function | description
---------|------------
`add_button()` | Creates a [button](./Reference:--Button) and adds it to the window.
`add_image()` | Creates an [image](./Reference:-Image) and adds it to the window.
`add_label()` | Creates a [label](./Reference:-Label) and adds it to the window.
`add_text_box()` | Creates a [text box](./Reference:-Text-box) and adds it to the window.
`close()` | Closes the window.
`create_dialog()` | Creates a [dialog](./Reference:-Dialog) with the window as its parent.
`create_file_dialog()` | Creates a [file dialog](./Reference:-File-dialog) with the window as its parent.

event | description
------|------------
`on_closing()` | Occurs when the window is about to close. Return `false` from the event handler to prevent the window from closing. _v4_
`on_key_down(key, modifiers)` | Occurs when the user presses a key while the window has focus.
`on_key_up(key, modifiers)` | Occurs when the user releases a key while the window has focus.
`on_mouse_down(button, x, y)` | Occurs when the user releases a mouse button while the mouse cursor is over the window.
`on_mouse_move(x, y)` | Occurs when the user moves the mouse cursor over the window.
`on_mouse_up(button, x, y)` | Occurs when the user presses a mouse button while the mouse cursor is over the window.
`on_move()` | Occurs when the user moves the window.
`on_resize()` | Occurs when the user resizes the window.