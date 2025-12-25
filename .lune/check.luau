--!strict
local spawn = require("util/spawn")

spawn.start("lune run analyze")
spawn.start("stylua src/")
spawn.start("selene src/")
