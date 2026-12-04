## Custom Icons

Zero provides an optional icon set inspired by Mega Man X5/X6.

### Requirements

- Nerd Fonts v3.3 or newer
- nvim-web-devicons
- A terminal configured with a compatible font

### Recommended Font

JetBrainsMono Nerd Font Mono

### Compatible Fonts

- JetBrainsMono Nerd Font Mono
- Hack Nerd Font Mono
- FiraCode Nerd Font Mono
- MesloLGS Nerd Font Mono

Other Nerd Fonts containing the required glyphs may also work.

### Usage

```lua
local icons = require("zero.icons")

-- Neo-tree
default_component_configs = icons.neotree
