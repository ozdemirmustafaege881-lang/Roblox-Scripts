
# Partisan07 Roblox Utilities

A collection of useful, reusable, and lightweight Lua modules for Roblox developers.

Our goal is to make Roblox development easier with simple, organized, and reusable tools.

## Features

### 1. FormatNumber.lua

Formats large numbers into readable values.

Functions:
- Format(value)

Examples:
- 1000 → 1K
- 1500 → 1.5K
- 1000000 → 1M
- 1500000 → 1.5M
- 2000000000 → 2B

### 2. TableUtils.lua

Provides useful table manipulation functions.

Functions:
- ShallowCopy(source)
- DeepCopy(source)
- Count(source)
- Contains(source, target)

### 3. MathUtils.lua

Provides common mathematical functions.

Functions:
- Clamp(value, min, max)
- Lerp(startValue, endValue, alpha)
- Round(value, decimals)
- MapRange(value, inMin, inMax, outMin, outMax)
- IsEven(value)
- IsOdd(value)

### 4. StringUtils.lua

Provides useful string manipulation functions.

Functions:
- Trim(value)
- StartsWith(value, prefix)
- EndsWith(value, suffix)
- Split(value, separator)
- IsBlank(value)

## Installation

1. Download or clone this repository.
2. Open Roblox Studio.
3. Create ModuleScripts for the modules you need.
4. Copy the corresponding Lua code into each ModuleScript.
5. Use require() to load the modules.

## Usage

### FormatNumber

```lua
local Formatter = require(path.To.FormatNumber)

print(Formatter.Format(1500000))
-- Output: 1.5M
```

### TableUtils

```lua
local TableUtils = require(path.To.TableUtils)

local numbers = {10, 20, 30}

print(TableUtils.Count(numbers))
-- Output: 3

print(TableUtils.Contains(numbers, 20))
-- Output: true
```

### MathUtils

```lua
local MathUtils = require(path.To.MathUtils)

print(MathUtils.Clamp(150, 0, 100))
-- Output: 100

print(MathUtils.Lerp(0, 100, 0.5))
-- Output: 50

print(MathUtils.Round(3.14159, 2))
-- Output: 3.14
```

### StringUtils

```lua
local StringUtils = require(path.To.StringUtils)

print(StringUtils.Trim("  Hello  "))
-- Output: Hello

print(StringUtils.StartsWith("Roblox", "Rob"))
-- Output: true

print(StringUtils.IsBlank("   "))
-- Output: true
```

## Project Structure

```text
Partisan07-Roblox-Scripts/
├── README.md
├── LICENSE
├── FormatNumber.lua
├── TableUtils.lua
├── MathUtils.lua
└── StringUtils.lua
```

## Contributions

Contributions are welcome!

You can help by:
- Reporting bugs.
- Suggesting new features.
- Improving existing code.
- Submitting pull requests.

Please keep contributions readable, organized, and useful.

## License

This project is licensed under the MIT License.

See the LICENSE file for details.

## Author

Created and maintained by Partisan07.

---

Made for Roblox developers.
