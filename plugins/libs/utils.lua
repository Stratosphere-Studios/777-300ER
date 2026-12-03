-- Replace create_command function
function deferred_command(name, desc, realFunc)
    return replace_command(name, realFunc)
end

-- Replace create_dataref function
function deferred_dataref(name, nilType, callFunction)
    if callFunction ~= nil then
        print("WARN: " .. name .. " is trying to wrap a function to a dataref -> use xlua")
    end
    return find_dataref(name)
end

function refreshDR(dataref)
    local temp = dataref
    return temp; -- this is pretty much for linting purposes. should remove
end

_G.utils = {}

function utils.animate(target, variable, speed)
    if math.abs(target - variable) < 0.1 then return target end
    variable = variable + ((target - variable) * (speed * SIM_PERIOD))
    return variable
end

function utils.ternary(condition, ifTrue, ifFalse)
    if condition then return ifTrue else return ifFalse end
end

function utils.rescale(in1, out1, in2, out2, x)
    if x < in1 then return out1 end
    if x > in2 then return out2 end
    return out1 + (out2 - out1) * (x - in1) / (in2 - in1)
end

function utils.lim(val, upper, lower)
	val = math.max(val, lower)
	val = math.min(val, upper)
	return val
end

function utils.tableLen(T) --Returns length of a table
	local idx = 0
	for _ in pairs(T) do idx = idx + 1 end
	return idx
end

function utils.bool2num(value)
	return value and 1 or 0
end

function utils.round(x) --rounds everything behind the decimal
	return math.floor(x + 0.5)
end

function utils.indexOf(array, value) --returns index of a value in an array.
    for k, v in ipairs(array) do
        if v == value then
            return k
        end
    end
    return nil
end

function utils.split(s, delimiter)
    local result = {};
    for match in (s..delimiter):gmatch("(.-)"..delimiter) do
        table.insert(result, match);
    end
    return result
end

function utils.pad(str, len, indent) -- constant string length
    if indent then
        return string.rep(" ", len - str:len())..str
    else
        return str..string.rep(" ", len - str:len())
    end
end

function utils.getOrDefault(var, default)
    return var or default
end

function utils.animate_const(target, variable, speed)
    if math.abs(target - variable) <= 0.05 then return target end
    if variable < target then
        variable = variable + (speed * SIM_PERIOD)
    else
        variable = variable - (speed * SIM_PERIOD)
    end
    return variable
end

function utils.animate_switch()
--TODO: should start slow, then "snap" (speed up to final position, then maybe slow again at the end)
end

return utils