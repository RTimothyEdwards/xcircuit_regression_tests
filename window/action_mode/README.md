# window/action_mode

In Action mode, a click does the action of a component instead of editing the
drawing:

- the command in its parameter `action`, with the handle of the component and the
  position of the click;
- with the action `passthru`, the action of the part at this position, or the
  command after `passthru` if there is none;
- without an action, the parameter window is shown.

What was selected before stays selected, so that the parameter window still
belongs to it.
