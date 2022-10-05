## On defining custom lists
First, read the `lists` section in the [configuration](Configuration.md) page.

In a nutshell, all you need to do is make a lua pattern match that allows autolist to find your new list marker.

[Here's](https://riptutorial.com/lua/example/20315/lua-pattern-matching) a not-bad article on lua patterns, but you can find examples for these patterns in the preloaded patterns section.

I'll walk you through step by step on how to define your custom list:

```lua
require('autolist').setup({
	lists = {
		preloaded = {
			custom = {
				"%a[.)]", // insert your custom lua pattern here
			}
		},
		filetypes = {
			custom = { // insert your filetypes here
				"markdown",
				"text"
			}
		},
	}
})
```

Now your lua pattern (in this case `%a[.)]` which matches ascii lists) will be applied to the filetypes `markdown` and `text`. Also note that the filetype is not the file extension, it is what you get when you run `:set filetype?`.

## Frequently asked questions

Does it have a mapping for toggling a checkbox like bullets.vim has? Yes.

Does it support checkbox lists? Yes.
