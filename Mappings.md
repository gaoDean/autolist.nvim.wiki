## Recommended
```lua
function create_mapping_hook(mode, mapping, hook, capture)
  vim.keymap.set(
    mode,
    mapping,
    function(motion)
      if capture then mapping = "" end
      local keys = hook(motion, mapping)
      if not keys then keys = "" end
      return keys
    end,
    { expr = true}
  )
end
```
In the readme you'll find a function like the above which is to help map the keys, you should use it.

Most of the mappings you'll create will look like this:
```lua
create_mapping_hook("i", "<cr>", require("autolist").new)
```
It starts with the helper function, then the mode, mapping and the hook function. With the above mapping, it runs `autolist.new` **after** `<cr>` is pressed.

The `capture` argument captures the mapping, for example in the below mapping, `<leader>x` is captured and does not continue. In the above mapping, `<cr>` is run **before** the `autolist.new` function, whereas in the below one, `autolist.invert_entry` **is** run but `<leader>x` **does not** run.
```lua
create_mapping_hook("n", "<leader>x", require("autolist").invert_entry, true)
```

That's basically it.
