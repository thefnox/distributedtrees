--!strict
local spawn = require("util/spawn")

spawn.start("lune run install-packages")
spawn.start("rojo sourcemap default.project.json -o sourcemap.json")
spawn.start("darklua process --config .darklua.json src/ dist/", { env = { ROBLOX_DEV = "false" } })
spawn.start("rojo build build.project.json -o build.rbxm")
