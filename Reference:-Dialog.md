#Dialog

A window without an entry in the task bar. A dialog must be a child of a [window](./Reference:-Window).

A dialog can be either modal or modeless. When a dialog is modal, the dialog's parent is blocked to the user for as long as the dialog is open. When a dialog is modeless, the user can interact with the dialog's parent while the dialog is open.

##Members

property | description
---------|------------
`background_color` | The background color of the inside of the dialog.
`height` | The height of the inside of the dialog in pixels.
`resizable` | `true` if the user can resize the dialog, `false` if the size of the dialog is fixed.
`title` | The text shown in the dialog's title bar.
`width` | The width of the inside of the dialog in pixels.
`x` | The dialog's x-coordinate in pixels relative to the screen.
`y` | The dialog's y-coordinate in pixels relative to the screen.

function | description
---------|------------
`add_button()` | Creates a [button](./Reference:-Button) and adds it to the dialog.
`add_image()` | Creates an [image](./Reference:-Image) and adds it to the dialog.
`add_label()` | Creates a [label](./Reference:-Label) and adds it to the dialog.
`add_text_box()` | Creates a [text box](./Reference:-Text-box) and adds it to the dialog.
`close()` | Closes the dialog.
`show_modal()` | Show the dialog as a modal dialog.
`show_modeless()` | Show the dialog as a modeless dialog.

event | description
------|------------
`on_closing()` | Occurs when the dialog is about to close. Return `false` from the event handler to prevent the dialog from closing. _v4_
`on_key_down(key, modifiers)` | Occurs when the user presses a key while the dialog has focus.
`on_key_up(key, modifiers)` | Occurs when the user releases a key while the dialog has focus.
`on_mouse_down(button, x, y)` | Occurs when the user releases a mouse button while the mouse cursor is over the dialog.
`on_mouse_move(x, y)` | Occurs when the user moves the mouse cursor over the dialog.
`on_mouse_up(button, x, y)` | Occurs when the user presses a mouse button while the mouse cursor is over the dialog.
`on_move()` | Occurs when the user moves the dialog.
`on_resize()` | Occurs when the user resizes the dialog.