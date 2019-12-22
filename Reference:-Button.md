#Button
A button in a window or on a dialog box.

##Members

property | description
---------|------------
`alignment` | The position of text on the button. Valid values are `top left`, `top right`, `bottom left`, `bottom right`, `top`, `bottom`, `left`, `right`, and `center`. _v4_
`anchor` | The sides of the window the button anchors to.
`background_color` | The button's background color.
`height` | The button's height in pixels.
`text` | The text that is displayed on the button.
`text_color` | The color of the text on the button.
`width` | The button's width in pixels.
`word_wrap` | `true` if words that don't fit on the button automatically wrap to the next line, `false` if long lines will be cut off. _v3_
`x` | The x-coordinate of the button in pixels relative to the [window](./Reference:-Window).
`y` | The y-coordinate of the button in pixels relative to the [window](./Reference:-Window).

function | description
---------|------------
`click()` | Simulates a mouse click on the button.
`destroy()` | Removes the button from its [window](./Reference:-Window). Once a button is destroyed, you can't access its properties, call its functions, or listen to its events anymore. _v3_
`focus()` | Gives the keyboard focus to the button. _v4_

event | description
------|------------
`on_click()` | Occurs when the user clicks the button with the left mouse button.
`on_mouse_down(button, x, y)` | Occurs when the user releases a mouse button while the mouse cursor is over the button.
`on_mouse_move(x, y)` | Occurs when the user moves the mouse cursor over the button.
`on_mouse_up(button, x, y)` | Occurs when the user presses a mouse button while the mouse cursor is over the button.