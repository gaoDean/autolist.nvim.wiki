## Mapping Conflicts

The current solution (tested by one person) is to load `autolist.nvim` *after* the plugin that has the mappings (e.g cmp-nvim).

See [#7](https://github.com/gaoDean/autolist.nvim/issues/7) for the full issue

## Duplicate bullet on CR
It seems like both of these plugins, when enabled (no custom configuration), results in the behavior above:

https://github.com/preservim/vim-markdown
https://github.com/sheerun/vim-polyglot

See [#20](https://github.com/gaoDean/autolist.nvim/issues/20) for the full issue
