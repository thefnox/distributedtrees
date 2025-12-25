--!strict
local sapphire_data = require("@pkg/sapphire_data")

export type data = {
    coins: number,
}

local template: data = {
    coins = 0,
}

return sapphire_data.server({
    template = template,
    store_name = "player_data",
})
