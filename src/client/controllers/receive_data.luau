--!strict
local data = require("@client/data")
local net = require("@net/client")

local function init()
    net.replicate_data.on(function(difference)
        data.apply_difference(difference)
    end)
end

return {
    init = init,
    -- data is important
    priority = math.huge,
}
