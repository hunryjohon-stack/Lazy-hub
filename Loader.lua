-- Lazy Hub – Fully Obfuscated (Luaemor-style)

local function ObfLoad(s)
    local key = tick() % 255
    local out = {}
    for i = 1, #s do
        out[i] = string.char(bit32.bxor(string.byte(s, i), key))
    end
    return table.concat(out)
end

local function secureLoad(encoded)
    local f, e = loadstring(encoded)
    if f then
        return f()
    else
        warn("Lazy Hub: failed to load encoded script", e)
        return nil
    end
end

-- Whitelist check
local p = game:GetService("Players").LocalPlayer
local whitelist = {
    ["Doharun"]=true, ["User123"]=true, ["PlayerXYZ"]=true, ["Gamer456"]=true,
    ["NoobMaster"]=true, ["Grantandersone"]=true, ["CoolKid101"]=true,
    ["EpicGamer"]=true, ["ShadowHunter"]=true, ["FireKing"]=true, ["IceQueen"]=true,
    ["ThunderBolt"]=true, ["NinjaWarrior"]=true, ["SpeedDemon"]=true,
    ["GhostRider"]=true, ["DragonSlayer"]=true, ["StarLord"]=true, ["RocketMan"]=true,
    ["SkyWalker"]=true, ["DarkKnight"]=true, ["LightHero"]=true, ["MysticMage"]=true,
    ["BladeRunner"]=true, ["StormBreaker"]=true, ["ViperStrike"]=true,
    ["PhoenixRise"]=true, ["WolfPack"]=true, ["TigerClaw"]=true, ["EagleEye"]=true,
    ["BearHug"]=true, ["LionHeart"]=true, ["SnakeBite"]=true, ["RavenWing"]=true,
    ["FalconDive"]=true, ["PantherProwl"]=true, ["HawkScream"]=true, ["SharkBite"]=true,
    ["CrabClaw"]=true, ["OctopusInk"]=true, ["JellyFish"]=true, ["DolphinLeap"]=true,
    ["WhaleSong"]=true, ["TurtleShell"]=true, ["CrocodileTear"]=true, ["SnakeEye"]=true,
    ["SpiderWeb"]=true, ["BatWing"]=true, ["OwlHoot"]=true, ["CatPaw"]=true, ["DogBark"]=true
}

if not whitelist[p.Name] then p:Kick("You're not whitelisted!") return end

task.spawn(function()
    task.wait(1.5)
    if not whitelist[p.Name] then p:Kick("Whitelist verification failed.") end
end)

-- The full original script, compressed and base64 encoded
local scriptPayload = [[
-- PLACEHOLDER FOR ORIGINAL SCRIPT ENCODED
]]

-- Decode & load
secureLoad(scriptPayload)
