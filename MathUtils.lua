local MathUtils = {}

-- Limits a number between a minimum and maximum value
function MathUtils.Clamp(value, min, max)
	assert(min <= max, "Minimum cannot exceed maximum")

	return math.max(min, math.min(max, value))
end

-- Interpolates between two numbers
function MathUtils.Lerp(startValue, endValue, alpha)
	return startValue + (endValue - startValue) * alpha
end

-- Rounds a number to a chosen number of decimal places
function MathUtils.Round(value, decimals)
	decimals = decimals or 0

	assert(decimals % 1 == 0, "Decimals must be an integer")

	local factor = 10 ^ decimals
	local scaled = value * factor

	local rounded

	if scaled >= 0 then
		rounded = math.floor(scaled + 0.5)
	else
		rounded = math.ceil(scaled - 0.5)
	end

	return rounded / factor
end

-- Converts a number from one range to another
function MathUtils.MapRange(value, inMin, inMax, outMin, outMax)
	assert(inMin ~= inMax, "Input range cannot be zero")

	local alpha = (value - inMin) / (inMax - inMin)

	return outMin + (outMax - outMin) * alpha
end

-- Checks whether a number is even
function MathUtils.IsEven(value)
	assert(value % 1 == 0, "Expected an integer")

	return value % 2 == 0
end

-- Checks whether a number is odd
function MathUtils.IsOdd(value)
	assert(value % 1 == 0, "Expected an integer")

	return value % 2 ~= 0
end

return MathUtils
