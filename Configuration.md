## Setup
To use `autolist.nvim`, you must include the setup function in your init files (`init.lua`). Here is how you add configuration (put this in your `init.lua` or for me, `plugins.lua`:
```lua
require('autolist').setup({
	key = value, -- note the comma
	table = {
		otherkey = othervalue,
	},
})
```
## Default Options
```lua
local default_config = {
	enabled = true,
	create_enter_mapping = true,
	new_entry_on_o = true,
	list_cap = 50,
	colon = {
		indent_raw = true,
		indent = true,
		preferred = "-"
	},
	invert = {
		mapping = "<c-r>",
		normal_mapping = "",
		indent = false,
		toggles_checkbox = true,
		ul_marker = "-",
		ol_incrementable = "1",
		ol_delim = ".",
	},
	lists = {
		preloaded = {
			generic = {
				"unordered",
				"digit",
				"ascii",
			},
			latex = {
				"latex_item",
			},
		},
		filetypes = {
			generic = {
				"markdown",
				"text",
			},
			latex = {
				"tex",
				"plaintex",
			},
		},
	},
	recal_hooks = {
		"invert",
		"new",
	},
	checkbox = {
		left = "%[",
		right = "%]",
		fill = "x",
	},
}
```

## Options explanation
Misc:
- `enabled`: enables/disables the plugin
- `create_enter_mapping`: without this, you must create your own `<cr>` mapping
- `new_entry_on_o`: pressing `o` or `O` creates a new list entry after/before the current line respectively.
- `list_cap`: when recalculating an ordered list, this is the max number of entries it will calculate.

`colon`: If a line ends in a colon
- `indent`: if autolist creates a new indented list after the current line when the current line *is a list* and ends in a colon. Emphasis on the current line *is a list*.
- `indent_raw`: if autolist creates a new list after the current line when the current line ends in a colon. Works on non-list lines as well.
- `preferred`: the preferred list marker when creating a new list. Put `1.` or `a)` for an ordered list.

`invert`: Inverts the list type (`ol -> ul`, `ul -> ol`, `[ ] -> [x]`)
- `mapping`: the mapping to activate the invert function in **INSERT** mode
- `normal_mapping`: the mapping to activate the invert function in **NORMAL** mode
- `indent`: when on the top level list, pressing invert inverts the list and indents it. Think about it.

`lists`: Configures the list behaviors
- `preloaded`: This is a list of preloaded lua patterns.
	- `generic`: **NEW CONCEPT**; This is a *"list group"*, such is the `latex` table just below. Each "list group" corresponds to a "list group" in the `filetypes` table explained below.
	- Inside a "list group", there are definitions for what "list types" this "list group" supports. For the "list types", you can have either a preloaded option, which you can use by putting the key for a preloaded option into the *list group*, or a custom pattern, which you just type into the list group.
	- You can see a few preloaded options in the default configuration such as "unordered" and "digit", of which the full set you can find in the #preloaded-lists header.
- `filetypes`:
	- As explained before, each list group inside the `filetypes` table corresponds to a list group inside the `preloaded` table. For each list group in `filetypes`, you can put the filetypes that this list group is activated for. For example, in the default configuration, the `latex` list group is activated for `tex` files and `plaintex` files.
	- --IMPORTANT--: You must put the -file name- for the filetype, not the -file extension-. To get the "file name", it is just `:set filetype?` or `:se ft?`.

`recal_hooks`: Configures what functions recalculate the list at the end of their execution. In the default config, it will recalculate when it creates a new bullet, and also recalculate when you invert.

`checkbox`: Configures the options for checkboxes
- `left`: The pattern for the left checkbox delimiter.
- `right`: The pattern for the right checkbox delimiter.
- `fill`: The pattern for the checkbox fill.
- To make checkboxes look like `(-)`, make `left = "%("`, `right = "%)`, `fill = "%-"`. Search for lua patterns on how to configure the patterns.

### Preloaded lists
```lua
local preloaded_lists = {
	unordered = "[-+*]",
	digit = "%d+[.)]",
	ascii = "%a[.)]",
	latex_item = "\\item"
}
```
