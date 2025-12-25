--!strict
local data = require("@server/data")
local net = require("@net/server")

local function init()
    -- this fires every time the data is changed including initial data load
    data.on_data_changed(function(player)
        local difference = data.calculate_difference(player)
        if not difference then
            -- weird.. but ok
            return
        end

        net.replicate_data.fire(player, difference)
    end)
end

return {
    init = init,
    -- data is important
    priority = math.huge,
}
