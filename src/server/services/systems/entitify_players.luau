--!strict
local Players = game:GetService("Players")

local ecs = require("@pkg/sapphire_jecs")
local ref = ecs.ref

local components = require("@shared/components")
local cplayer = components.player

local types = require("@shared/types")
local util = require("@shared/util")
type player = types.RobloxPlayer
type character = types.R15Character

local player_added = ecs.collect(Players.PlayerAdded)
local player_removing = ecs.collect(Players.PlayerRemoving)

local function system()
    for _, player: player in player_added do
        ref(player.UserId):set(cplayer, player)
    end

    for _, player: player in player_removing do
        ref(player.UserId):delete()
    end
end

return {
    system = util.wrap_system(system),
    phase = "heartbeat",
}
