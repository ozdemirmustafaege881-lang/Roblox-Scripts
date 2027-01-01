
# Partisan07 Roblox Utilities

A collection of useful, reusable, and lightweight Lua modules for Roblox developers.

Our goal is to make Roblox development easier with simple tools and reusable functions.

## Features

### 1. FormatNumber.lua

Formats large numbers into shorter, readable values.

**Examples:**
- 1000 → 1K
- 1500 → 1.5K
- 1000000 → 1M
- 1500000 → 1.5M
- 2000000000 → 2B

**Function:**
- `Format(value)`

### 2. TableUtils.lua

Provides useful functions for working with Lua tables.

**Functions:**
- `ShallowCopy(source)` – Creates a shallow copy.
- `DeepCopy(source)` – Creates a deep copy, including nested tables.
- `Count(source)` – Counts all entries in a table.
- `Contains(source, target)` – Checks whether a table contains a value.

### 3. MathUtils.lua

Provides common mathematical helper functions.

**Functions:**
- `Clamp(value, min, max)` – Limits a value between two numbers.
- `Lerp(startValue, endValue, alpha)` – Interpolates between two values.
- `Round(value, decimals)` – Rounds a number.
- `MapRange(value, inMin, inMax, outMin, outMax)` – Maps a value from one range to another.
- `IsEven(value)` – Checks whether a number is even.
- `IsOdd(value)` – Checks whether a number is odd.

## Installation

1. Download or clone this repository.
2. Open your Roblox Studio project.
3. Create ModuleScripts for the modules you need.
4. Copy the corresponding Lua code into each ModuleScript.
5. Use `require()` to load the modules.

## Usage

### FormatNumber Example

```lua
local NumberFormatter = require(path.To.FormatNumber)

print(NumberFormatter.Format(1500000))

-- Output: 1.5M
```

### TableUtils Example

```lua
local TableUtils = require(path.To.TableUtils)

local numbers = {10, 20, 30}

print(TableUtils.Count(numbers))
-- Output: 3

print(TableUtils.Contains(numbers, 20))
-- Output: true

local copiedTable = TableUtils.ShallowCopy(numbers)
```

### MathUtils Example

```lua
local MathUtils = require(path.To.MathUtils)

print(MathUtils.Clamp(150, 0, 100))
-- Output: 100

print(MathUtils.Lerp(0, 100, 0.5))
-- Output: 50

print(MathUtils.Round(3.14159, 2))
-- Output: 3.14

print(MathUtils.IsEven(10))
-- Output: true
```

## Project Structure

```text
Partisan07-Roblox-Scripts/
│
├── README.md
├── LICENSE
│
├── FormatNumber.lua
├── TableUtils.lua
└── MathUtils.lua
```

## Contributions

Contributions are welcome!

You can help improve this project by:
- Reporting bugs.
- Suggesting new features.
- Improving existing code.
- Submitting pull requests.

Please keep contributions readable, organized, and useful.

## License

This project is licensed under the MIT License.
See the LICENSE file for details.

## Author

Created and maintained by **Partisan07**.

---

Made for Roblox developers.
