--!strict
local Players = game:GetService("Players")

local components = require("@shared/components")
local ecs = require("@pkg/sapphire_jecs")

local player = Players.LocalPlayer
local player_entity = ecs.ref("local-player"):set(components.player, player):id()

return player_entity
