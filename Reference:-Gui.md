#Gui

The `gui` object is the starting point of working with Lua GUI. You use it create the application's window and to run the main event loop.

Note that you must call `gui.run()` in order for your application to work. Without it, your application will most likely just quit.

##Members

property | description
---------|------------
`keyboard` | The current state of the [keyboard](./Reference:-Keyboard).
`mouse` | The current state of the [mouse](./Reference:-Mouse).
`version` | The current version of the Lua GUI.

function | description
---------|------------
`create_timer()` | Creates a [timer](./Reference:-Timer).
`create_window()` | Creates and shows a [window](./Reference:-Window).
`run()` | Starts the main event loop.