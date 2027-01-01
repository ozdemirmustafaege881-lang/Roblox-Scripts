local TableUtils = {}

-- Creates a shallow copy of a table
function TableUtils.ShallowCopy(source)
	assert(type(source) == "table", "Expected a table")

	local copy = {}

	for key, value in pairs(source) do
		copy[key] = value
	end

	return copy
end

-- Creates a deep copy, including nested tables
function TableUtils.DeepCopy(source, seen)
	if type(source) ~= "table" then
		return source
	end

	seen = seen or {}

	if seen[source] then
		return seen[source]
	end

	local copy = {}
	seen[source] = copy

	for key, value in pairs(source) do
		copy[TableUtils.DeepCopy(key, seen)] =
			TableUtils.DeepCopy(value, seen)
	end

	return copy
end

-- Counts all entries in a table
function TableUtils.Count(source)
	assert(type(source) == "table", "Expected a table")

	local count = 0

	for _ in pairs(source) do
		count = count + 1
	end

	return count
end

-- Checks whether a table contains a value
function TableUtils.Contains(source, target)
	assert(type(source) == "table", "Expected a table")

	for _, value in pairs(source) do
		if value == target then
			return true
		end
	end

	return false
end

return TableUtils
