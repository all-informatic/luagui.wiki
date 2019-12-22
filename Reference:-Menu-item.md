#Menu item

A menu item in a [menu](./Reference:-Menu).

##Members

property | description
---------|------------
`checked` | `true` if the menu item has a checkmark in front of it, `false` if it doesn't.
`shortcut` | The shortcut key that is displayed next to the menu item. Note that you still have to write code to respond to the shortcut key. _v5_
`text` | The menu item's text.

function | description
---------|------------
`select()` | Select the menu item, just as if the user had clicked it.

event | description
------|------------
`on_select()` | Occurs when the user selects the menu item.