#File dialog

A dialog that allows the user to select a file.

##Members

property | description
---------|------------
`default_file` | The name of the file that is selected when the file dialog opens.
`default_folder` | The path of the folder the user starts in when the file dialog opens.
`filters` | A set of file filters that determine which files are visible in the file dialog.
`file_name` | The full path of the file the user selected in the file dialog.
`file_names` | A list of the files the user selected in the file dialog.
`multiselect` | `true` if the user can select multiple files in the file dialog, `false` if the user can select just one.
`title` | The text that is displayed in the title bar of the file dialog.

function | description
---------|------------
`open()` | Shows the file dialog and allows the user to select a file the application will open.
`save()` | Shows the file dialog and allows the user to select a file the application will save data to.