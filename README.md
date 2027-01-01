
# Roblox Utilities

A collection of useful and reusable Lua modules for Roblox developers.

## Features

### FormatNumber
Format large numbers with readable suffixes.

Examples:
- 1000 → 1K
- 1500000 → 1.5M
- 2000000000 → 2B

### TableUtils
Useful table manipulation functions.

- ShallowCopy()
- DeepCopy()
- Count()
- Contains()

## Installation

Copy the Lua modules into ModuleScripts in Roblox Studio.

## Usage

```lua
local NumberFormatter = require(path.To.FormatNumber)

print(NumberFormatter.Format(1500000))
-- 1.5M
```

## Contributions

Suggestions, bug reports and improvements are welcome.

## License

No license has been selected yet.
