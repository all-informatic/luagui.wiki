#Timer

A timer that raises an event after a set interval has expired.

Note that when you create a timer, it isn't active yet; you need to call `timer:start()`.

##Members

property | description
---------|------------
`interval` | The interval in seconds between `on_tick` events.

function | description
---------|------------
`start()` | Starts the timer. The timer will start to raise `on_tick` events.
`stop()` | Stops the timer. The timer will stop raising `on_tick` events.

event | description
------|------------
`on_tick(delta_time)` | Occurs each time when the timer's interval expires.