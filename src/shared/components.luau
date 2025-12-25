--!strict
local ecs = require("@pkg/sapphire_jecs")
local jecs = ecs.jecs
local world = ecs.world
type entity<T = nil> = ecs.entity<T>

local types = require("@shared/types")
-- change the `Character` type in `types` to whichever character your game is using
type character = types.Character
type player = types.RobloxPlayer<character>

return {
    player = world:component() :: entity<player>,

    world_model = world:component() :: entity<BasePart>,

    -- jecs reexports
    on_add = jecs.OnAdd,
    on_remove = jecs.OnRemove,
    on_set = jecs.OnSet,
    child_of = jecs.ChildOf,
    componente = jecs.Component,
    wildcard = jecs.Wildcard,
    w = jecs.Wildcard,
    on_delete = jecs.OnDelete,
    on_delete_target = jecs.OnDeleteTarget,
    delete = jecs.Delete,
    remove = jecs.Remove,
    name = jecs.Name,
    rest = jecs.Rest,

    pair = jecs.pair,
}
