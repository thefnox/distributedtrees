--!strict

--[=[
    Useful for wrapping systems for schedulers which take a function returning a system.

    (
    ```lua
    -- for example
    local function system(world: world)
        return function(dt: number)
            ...
        end
    end
    ```
    )

    @param system
    @return () -> (T...) -> ()
]=]
local function wrap_system<T...>(system: (T...) -> ()): () -> (T...) -> ()
    return function()
        return system
    end
end

return {
    wrap_system = wrap_system,
}
