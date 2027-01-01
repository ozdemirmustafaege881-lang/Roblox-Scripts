
local StringUtils = {}

-- Removes whitespace from the beginning and end
function StringUtils.Trim(value)
	assert(type(value) == "string", "Expected a string")

	return (value:gsub("^%s+", ""):gsub("%s+$", ""))
end

-- Checks whether a string starts with a prefix
function StringUtils.StartsWith(value, prefix)
	assert(type(value) == "string", "Expected a string")
	assert(type(prefix) == "string", "Expected a prefix string")

	return string.sub(value, 1, #prefix) == prefix
end

-- Checks whether a string ends with a suffix
function StringUtils.EndsWith(value, suffix)
	assert(type(value) == "string", "Expected a string")
	assert(type(suffix) == "string", "Expected a suffix string")

	if #suffix == 0 then
		return true
	end

	return string.sub(value, -#suffix) == suffix
end

-- Splits a string using a plain text separator
function StringUtils.Split(value, separator)
	assert(type(value) == "string", "Expected a string")
	assert(type(separator) == "string", "Expected a separator")
	assert(#separator > 0, "Separator cannot be empty")

	local result = {}
	local startIndex = 1

	while true do
		local first, last = string.find(
			value,
			separator,
			startIndex,
			true
		)

		if not first then
			table.insert(result, string.sub(value, startIndex))
			break
		end

		table.insert(result, string.sub(value, startIndex, first - 1))
		startIndex = last + 1
	end

	return result
end

-- Checks whether a string contains only whitespace
function StringUtils.IsBlank(value)
	assert(type(value) == "string", "Expected a string")

	return value:match("^%s*$") ~= nil
end

return StringUtils
