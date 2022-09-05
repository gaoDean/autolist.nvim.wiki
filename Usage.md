With the things in the wiki, I implore you to try them yourself to get a feel for it.

## Definitions
List markers are the things that the list are started with e.g ` - | + | * ` or `1. | 2. | 3. `

The list type is the type of marker it is e.g `-` is an unordered list, `1.` is an ordered list and `- [x]` is a filled checkbox.

The list entry is a line within a list, so the second list entry is the second line in a list.

`ul` -> unordered list
`ol` -> ordered list

## Generic lists
Generic lists are markdown type lists and they usually look like this:
```
1. this is an ordered list
2. the second list entry

* this is an unordered list
- they come in three varieties
+ asterisk, dash and plus

- [ ] this is a checkbox
- [x] they can be filled
* [ ] they start with unordered list markers
1. [ ] or they can be ordered lists
```

Start your list with your list marker, for example for an ordered list it would start with `1. `, and type in your content. When you are done, simply press `<CR>` (`enter`) and a new list entry will be created (this applies across all indents).

If you want a sub-topic, or just want to indent the list for fun, press `<c-t>`. This mapping is an in-built vim mapping to add a tab (or *n* spaces) at the start of the line, so the whole line gets indented. When you do this with an ordered list, the number is changed such that it follows logical list syntax (for normal indents, this is just reset to 1).

Lets say, perhaps you want the sup-topic's list marker to be some other list marker. When you press `<c-r>` (not `<cr>`), the current marker changes, e.g `ol -> ul`, `ul -> ol`, filled checkbox to empty checkbox. Now when you press enter, the new list type will be continued.

When you are finished your sub-topic, dedenting is as simple as `<c-d>`, which is another in-built vim mapping that deletes a tab (or the equivalent of one tab in spaces) at the start of the line. When you do this, `autolist.nvim` will look at the current context, and change your current list marker accordingly. For example, with our example above, the list currently looks like this.

```
(| indicates the cursor)
1. an ordered list
	- a sub-topic
	- |
```
When you press `<c-d>`, the list changes to this:
```
1. an ordered list
	- a sub-topic
2. |
```
Notice that the list marker was automatically changed to fit the logical flow of the list, and was also renumbered.

Lastly, when you are finished the list, press `<CR>` on an empty list marker, and the list marker will be deleted. With the most recent example, the below is the result of the `enter` key:
```
1. an ordered list
	- a sub-topic

|
```

#### All mappings
##### Insert mode
- `<CR>`: autocompletes list entry or deletes empty list entry. Configured with `config.create_enter_mapping`.
- `<c-t>`: indents the line, context aware relist. Built in mapping.
- `<c-d>`: dedents the line, context aware relist. Built in mapping.
- `<c-r>`: inverts the list marker (ol -> ul, ul -> ol). Configured with `config.invert_ul_mapping`.

##### Normal mode
- `o`: Adds a new list entry. Configured with `config.new_entry_on_o`
- `>>`: indents the line, context aware relist
- `<<`: dedents the line, context aware relist
