# core/nested_selection

A part inside of an object can be selected with a path of handles,
`outer/inner`.  Commands with the handle of another element must use that
element.  They used to be done to the selected part instead, so that for
example `delete` removed the wrong element.
