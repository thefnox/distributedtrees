--!strict
local sapphire = require("@pkg/sapphire")

local data = require("@server/data")
local ecs = require("@pkg/sapphire_jecs")
local lifecycles = require("@pkg/sapphire_lifecycles")

local services = script.Parent.services

sapphire()
    :register_singletons(services)
    :register_singletons(services.systems)
    :use(data)
    :use(ecs)
    :use(lifecycles)
    :start()
