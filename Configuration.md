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
	list_cap = 50,
	colon = {
		indent_raw = true,
		indent = true,
		preferred = "-"
	},
	invert = {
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
	recal_function_hooks = {
		"invert",
		"new",
	},
	checkbox = {
		left = "%[",
		right = "%]",
		fill = "x",
	},
	insert_mappings = {
		invert = { "<c-r>+[catch]" },
		new = { "<CR>" },
		tab = { "<c-t>" },
		detab = { "<c-d>" },
		recal = { "<c-z>" },
		indent = {
			"<tab>+[catch]('>>')",
			"<s-tab>+[catch]('<<')",
		},
	},
	normal_mappings = {
		new = { "o" },
		new_before = { "O" },
		normal_recal = {
			"dd",
			"p"
		},
		tab = { ">>" },
		detab = { "<<" },
	},
}
```

## Options explanation
Misc:
- `enabled`: enables/disables the plugin
- `list_cap`: when recalculating an ordered list, this is the max number of entries it will calculate.

`colon`: If a line ends in a colon
- `indent`: if autolist creates a new indented list after the current line when the current line *is a list* and ends in a colon. Emphasis on the current line *is a list*.
- `indent_raw`: if autolist creates a new list after the current line when the current line ends in a colon. Works on non-list lines as well.
- `preferred`: the preferred list marker when creating a new list. Put `1.` or `a)` for an ordered list.

`invert`: Inverts the list type (`ol -> ul`, `ul -> ol`, `[ ] -> [x]`)
- `indent`: when on the top level list, pressing invert inverts the list and indents it. Think about it.
- Dot repeat is also available for inverting in normal mode

`lists`: Configures the list behaviors
- `preloaded`: This is a list of preloaded lua patterns.
	- `generic`: **NEW CONCEPT**; This is a *"list group"*, such is the `latex` table just below. Each "list group" corresponds to a "list group" in the `filetypes` table explained below.
	- Inside a "list group", there are definitions for what "list types" this "list group" supports. For the "list types", you can have either a preloaded option, which you can use by putting the key for a preloaded option into the *list group*, or a custom lua pattern, which you just type into the list group.
	- You can see a few preloaded options in the default configuration such as "unordered" and "digit", of which the full set you can find in the #preloaded-lists header.
- `filetypes`:
	- As explained before, each list group inside the `filetypes` table corresponds to a list group inside the `preloaded` table. For each list group in `filetypes`, you can put the filetypes that this list group is activated for. For example, in the default configuration, the `latex` list group is activated for `tex` files and `plaintex` files.
	- **IMPORTANT**: You must put the -file name- for the filetype, not the -file extension-. To get the "file name", it is just `:set filetype?` or `:se ft?`.

`recal_function_hooks`: Configures what functions recalculate the list at the end of their execution. In the default config, it will recalculate when it creates a new bullet, and also recalculate when you invert.

`checkbox`: Configures the options for checkboxes
- `left`: The pattern for the left checkbox delimiter.
- `right`: The pattern for the right checkbox delimiter.
- `fill`: The pattern for the checkbox fill.
- To make checkboxes look like `(-)`, make `left = "%("`, `right = "%)`, `fill = "%-"`. Search for lua patterns on how to configure the patterns.

`insert_mappings` and `normal_mappings`: Configures the mappings for insert mode and normal mode
- For example in INSERT mode, `<c-r>` is bound to the `invert()` function, and the addition of `+[catch]` just means that `<c-r>` won't be executed, it will be caught.
- It is important to have the **key** as the **function name**, and the **value** as a **table of mappings**.
- Another example is `o` is bound to `new()` as a NORMAL mode mapping, and `O` is bound to `new()` as well, but the `+()` means that anything inside the brackets are passed to the function.
- For `O`, it passes `true`, so the function turns to `new(true)`, which in this case lets the function know that the user wants a bullet point before the current line.
- You can also combine the `[catch]` and the `(arguments)`, as seen in the tab mappings.
- To disable or enable mappings, just set the original mappings to `{}`, and add your own mappings.

### Preloaded lists
```lua
local preloaded_lists = {
	unordered = "[-+*]",
	digit = "%d+[.)]",
	ascii = "%a[.)]",
	latex_item = "\\item"
}
```
