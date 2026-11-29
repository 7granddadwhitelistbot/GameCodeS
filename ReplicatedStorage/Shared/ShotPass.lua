local v1 = {GUARDS = "MapGuards", RAYS = "ShotRays"}

function v1.Register()
    --[[
      name: Register
      line: 17
      upvalues:
        v1 (copy, index: 1)
    ]]
    local physicsService = game:GetService("PhysicsService")

    for _, name in {v1.GUARDS, v1.RAYS} do
        pcall(
            function()
                --[[
                  line: 20
                  upvalues:
                    physicsService (copy, index: 1)
                    name (copy, index: 2)
                ]]
                physicsService:RegisterCollisionGroup(name)
            end
        )
    end

    physicsService:CollisionGroupSetCollidable(v1.RAYS, v1.GUARDS, false)
end

function v1.Apply(a5)
    --[[
      name: Apply
      line: 28
      upvalues:
        v1 (copy, index: 1)
    ]]
    pcall(
        function()
            --[[
              line: 29
              upvalues:
                a5 (copy, index: 1)
                v1 (copy, index: 2)
            ]]
            a5.CollisionGroup = v1.RAYS
        end
    )
    return a5
end

return v1