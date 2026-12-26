# bus_character

The character that starts a bus (`(` or `[`) is a setting of xcircuit.  It is
saved in the file, because `a[3:0]` would otherwise be a plain name if the
file is read with the other setting.  The file is read here by a new
xcircuit, which has the default `(`.
