## Recommended
Here are the recommended mappings to put in your config:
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

create_mapping_hook("i", "<cr>", require("autolist").new)
create_mapping_hook("i", "<c-t>", require("autolist").indent)
create_mapping_hook("i", "<c-d>", require("autolist").indent)
create_mapping_hook("i", "dd", require("autolist").force_recalculate)
create_mapping_hook("n", "o", require("autolist").new)
create_mapping_hook("n", "O", require("autolist").new_before)
create_mapping_hook("n", ">>", require("autolist").indent)
create_mapping_hook("n", "<<", require("autolist").indent)
create_mapping_hook("n", "<c-r>", require("autolist").force_recalculate)
create_mapping_hook("n", "<leader>x", require("autolist").invert_entry)
```
It is advised that you add these into ftplugin files or use filetype autocommands, because these functions will run every time the mapping is pressed. For example, **every time** enter/return is pressed, `autolist.new` will run. These are very minute delays, but if you want the cleanest running config, you should put these into only the `md` and `txt` and whatever else ftplugin files.

## Mapping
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
