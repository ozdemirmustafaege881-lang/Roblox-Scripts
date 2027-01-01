local NumberFormatter = {}

local SUFFIXES = {
	"K",
	"M",
	"B",
	"T",
	"Qa",
	"Qi"
}

function NumberFormatter.Format(value)
	value = tonumber(value)

	if not value or value ~= value then
		return "0"
	end

	local sign = value < 0 and "-" or ""
	local number = math.abs(value)

	if number < 1000 then
		return sign .. tostring(math.floor(number))
	end

	local index = 0

	while number >= 1000 and index < #SUFFIXES do
		number = number / 1000
		index = index + 1
	end

	if number >= 999.95 and index < #SUFFIXES then
		number = number / 1000
		index = index + 1
	end

	local formatted = string.format("%.1f", number)
	formatted = formatted:gsub("%.0$", "")

	return sign .. formatted .. SUFFIXES[index]
end

return NumberFormatter
