-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
game:GetService("Players");
local u1 = {
    Items = { {
            Name = "3 Gems",
            Rarity = 1
        }, {
            Name = "3 Skill Points",
            Rarity = 1
        }, {
            Name = "5 Gems",
            Rarity = 2
        }, {
            Name = "100 Gems",
            Rarity = 2
        }, {
            Name = "100K Gems",
            Rarity = 3
        }, {
            Name = "Free UGC",
            Rarity = 3
        } }
};

if not RunService:IsServer() then
    return u1.Items;
end;

local PopulationWeights = require(game:GetService("ServerScriptService"):WaitForChild("PopulationWeights"));
local ConfigService = game:GetService("ConfigService");
local v4, u5 = (function(p2, p3) -- Line: 19, Name: retryPcall
    for i = 1, p3 or 10 do
        local success, result = pcall(p2);

        if success then
            return true, result;
        end;

        task.wait(1);
        local _ = i;
    end;

    return false;
end)(function() -- Line: 30
    -- upvalues: ConfigService (copy)
    return ConfigService:GetConfigAsync();
end);
local u6 = v4 and (tonumber(u5:GetValue("DefaultCCU")) or 500) or 500;
u5:GetValueChangedSignal("DefaultCCU"):Connect(function() -- Line: 35
    -- upvalues: u5 (copy), u6 (ref)
    u5:Refresh();
    u6 = tonumber(u5:GetValue("DefaultCCU")) or 500;
end);

local function refreshWeights(p7) -- Line: 40
    -- upvalues: PopulationWeights (copy), u1 (copy)
    local v8 = PopulationWeights.CalculateWeights(p7);

    for _, v in ipairs(u1.Items) do
        v.Weight = v8[v.Name];
    end;
end;

local HttpService = game:GetService("HttpService");

local function getGlobalCCU() -- Line: 52
    -- upvalues: u6 (ref), HttpService (copy)
    local game_GameId = game.GameId;

    if game_GameId == 0 then
        warn("Game is not published. Cannot fetch CCU.");

        return u6;
    end;

    local u9 = "https://games.roproxy.com/v1/games?universeIds=" .. tostring(game_GameId);
    local success, result = pcall(function() -- Line: 64
        -- upvalues: HttpService (ref), u9 (copy)
        return HttpService:GetAsync(u9);
    end);

    if success then
        local v10 = HttpService:JSONDecode(result);

        if v10 and (v10.data and v10.data[1]) then
            return v10.data[1].playing;
        end;
    else
        warn("Failed to fetch CCU: " .. tostring(result));
    end;

    return u6;
end;

function u1.RefreshWeights() -- Line: 84
    -- upvalues: getGlobalCCU (copy), u6 (ref), PopulationWeights (copy), u1 (copy)
    local v11 = getGlobalCCU();
    print("Current CCU:", v11);

    if typeof(v11) ~= "number" then
        v11 = u6;
    end;

    if v11 < u6 then
        v11 = u6;
    end;

    local v12 = PopulationWeights.CalculateWeights(v11);

    for _, v in ipairs(u1.Items) do
        v.Weight = v12[v.Name];
    end;
end;

u1.RefreshWeights();

return u1;