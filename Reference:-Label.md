#Label

A label with static text.

##Members

property | description
---------|------------
`anchor` | The sides of the window the label anchors to. _v4_
`background_color` | The label's background color. _v4_
`height` | The label's height in pixels.
`text` | The text that is displayed on the label. If `width` is set to 0 when you change the text, the label's width is automatically updated to fit the new text.
`text_color` | The color of the text on the label. _v4_
`width` | The label's width in pixels.
`word_wrap` | `true` if words that don't fit in the label automatically wrap to the next line, `false` if long lines will be cut off. Note that you must set the label's width in order for word wrapping to work. _v3_
`x` | The label's x-coordinate in pixels relative to the [window](./Reference:-Window).
`y` | The label's y-coordinate in pixels relative to the [window](./Reference:-Window).

function | description
---------|------------
`destroy()` | Removes the label from its [window](./Reference:-Window). Once a label is destroyed, you can't access its properties, call its functions, or listen to its events anymore. _v3_

event | description
------|------------
`on_mouse_down(button, x, y)` | Occurs when the user releases a mouse button while the mouse cursor is over the label.
`on_mouse_move(x, y)` | Occurs when the user moves the mouse cursor over the label.
`on_mouse_up(button, x, y)` | Occurs when the user presses a mouse button while the mouse cursor is over the label.