With the things in the wiki, I implore you to try them yourself to get a feel for it.

## Definitions
List markers are the things that the list are started with e.g ` - | + | * ` or `1. | 2. | 3. `

The list type is the type of marker it is e.g `-` is an unordered list, `1.` is an ordered list and `- [x]` is a filled checkbox.

The list entry is a line within a list, so the second list entry is the second line in a list.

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
```

Start your list with your list marker, for example for an ordered list it would start with `1. `, and type in your content. When you are done, simply press `<cr>` (`enter`) and a new list entry will be created (this applies across all indents).

If you want a sub-topic, or just want to indent the list for fun, press `<c-t>`. This mapping is an in-built vim mapping to add a tab (or *n* spaces) at the start of the line, so the whole line gets indented. When you do this with an ordered list, the number is changed such that it follows logical list syntax (for normal indents, this is just reset to 1).
