#Image

An image, displayed in a [window](./Reference:-Window).

##Members

property | description
---------|------------
`anchor` | The sides of the [window](./Reference:-Window) the image anchors to.
`file_name` | The path of the file that contains the image.
`height` | The image's height in pixels.
`width` | The image's width in pixels.
`x` | The image's x-coordinate in pixels relative to the [window](./Reference:-Window).
`y` | The image's y-coordinate in pixels relative to the [window](./Reference:-Window).

function | description
---------|------------
`destroy()` | Removes the image from its [window](./Reference:-Window). Once an image is destroyed, you can't access its properties, call its functions, or listen to its events anymore. _v3_

event | description
------|------------
`on_mouse_down(button, x, y)` | Occurs when the user releases a mouse button while the mouse cursor is over the image.
`on_mouse_over(x, y)` | Occurs when the user moves the mouse cursor over the image.
`on_mouse_up(button, x, y)` | Occurs when the user presses a mouse button while the mouse cursor is over the image.