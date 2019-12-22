#Text box

A box in which the user can enter text.

##Members

property | description
---------|------------
`anchor` | The sides of the window the text box anchors to.
`background_color` | The text box's background color.
`height` | The text box's height in pixels.
`multiline` | `true` if the text box can show multiple lines of text, `false` if it only shows one.
`selection.from` | If text has been selected in the text box, the index of the first character that is selected. If no text has been selected, the position of the text caret. _v5_
`selection.text` | The text that is currently selected in the text box. _v5_
`selection.to` | If text has been selected in the text box, the index of the last character that is selected, or `nil` if no text has been selected. _v5_
`text` | The text in the text box.
`text_color` | The color of the text in the text box.
`width` | The text box's width in pixels.
`word_wrap` | `true` if words that don't fit in the text box automatically wrap to the next line, `false` if long lines require vertical scrolling.
`x` | The text box's x-coordinate in pixels relative to the [window](./Reference:-Window).
`y` | The text box's y-coordinate in pixels relative to the [window](./Reference:-Window).

function | description
---------|------------
`destroy()` | Removes the text box from its [window](./Reference:-Window). Once a text box is destroyed, you can't access its properties, call its functions, or listen to its events anymore. _v3_
`focus()` | Gives the keyboard focus to the text box. _v4_

event | description
------|------------
`on_mouse_down(button, x, y)` | Occurs when the user releases a mouse button while the mouse cursor is over the text box.
`on_mouse_move(x, y)` | Occurs when the user moves the mouse cursor over the text box.
`on_mouse_up(button, x, y)` | Occurs when the user presses a mouse button while the mouse cursor is over the text box.
`on_text_changed()` | Occurs when the text in the text box has changed.