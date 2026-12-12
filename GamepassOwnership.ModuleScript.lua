-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local MarketplaceService = game:GetService("MarketplaceService");
local ShopPurchaseConfig = require(ReplicatedStorage:WaitForChild("ShopPurchaseConfig"));
local u1 = {};
local u2 = {};
local u3 = {};
local u4 = {};
local u5 = {};
local u6 = false;

local function valid(p7) -- Line: 11
    local v8;

    if type(p7) == "number" and (p7 > 0 and p7 < 9007199254740991) then
        v8 = p7 % 1 == 0;
    else
        v8 = false;
    end;

    return v8;
end;

local function studioPlayer(p9) -- Line: 14
    -- upvalues: RunService (copy), Players (copy)
    if not (RunService:IsStudio() and (type(p9) == "number" and (p9 < 0 and (p9 > -9007199254740991 and p9 % 1 == 0)))) then
        return nil;
    end;

    local PlayerByUserId = Players:GetPlayerByUserId(p9);

    if not (PlayerByUserId and (PlayerByUserId.Parent == Players and PlayerByUserId)) then
        PlayerByUserId = nil;
    end;

    return PlayerByUserId;
end;

local function unlocked(p10, p11) -- Line: 20
    if p10 then
        p10 = p10.UnlockedGamepasses;
    end;

    if type(p10) == "table" then
        return (p10[tostring(p11)] == true or p10[p11] == true) and true or table.find(p10, p11) ~= nil;
    end;

    return false;
end;

local function u14() -- Line: 26
    -- upvalues: u6 (ref), ShopPurchaseConfig (copy), u2 (copy), u4 (copy), u5 (copy), u14 (ref)
    if u6 then
        return;
    end;

    u6 = true;
    task.delay(math.max(1, ShopPurchaseConfig.OwnershipCacheCleanupSeconds), function() -- Line: 29
        -- upvalues: u6 (ref), u2 (ref), u4 (ref), u5 (ref), u14 (ref)
        u6 = false;
        local os_clock_ret = os.clock();

        for i, v in u2 do
            local v12 = i;
            local v13 = v;

            for i2, v2 in v do
                if v2.Expires <= os_clock_ret then
                    v13[i2] = nil;
                end;
            end;

            if not next(v13) then
                u2[v12] = nil;
            end;
        end;

        for i in u4 do
            if not (u2[i] or u5[i]) then
                u4[i] = nil;
            end;
        end;

        if next(u2) or (next(u4) or next(u5)) then
            u14();
        end;
    end);
end;

local function entry(p15, p16) -- Line: 40
    -- upvalues: u2 (copy)
    local v17 = u2[p15];
    local v18;

    if v17 then
        v18 = v17[p16];
    else
        v18 = v17;
    end;

    if v18 and v18.Expires > os.clock() then
        return v18;
    end;

    if v18 then
        v17[p16] = nil;

        if not next(v17) then
            u2[p15] = nil;
        end;
    end;

    return nil;
end;

local function remember(p19, p20, p21) -- Line: 47
    -- upvalues: u2 (copy), ShopPurchaseConfig (copy), u14 (ref)
    u2[p19] = u2[p19] or {};
    u2[p19][p20] = {
        Owned = p21,
        Expires = os.clock() + (p21 and ShopPurchaseConfig.OwnedCacheSeconds or ShopPurchaseConfig.UnownedCacheSeconds)
    };
    u14();
end;

function u1.KnownOwnedUserId(p22, p23) -- Line: 52
    -- upvalues: u2 (copy)
    local v24 = u2[p22];
    local v25;

    if v24 then
        v25 = v24[p23];
    else
        v25 = v24;
    end;

    if not v25 or v25.Expires <= os.clock() then
        if v25 then
            v24[p23] = nil;

            if next(v24) then
                v25 = nil;
            else
                u2[p22] = nil;
                v25 = nil;
            end;
        else
            v25 = nil;
        end;
    end;

    local v26;

    if v25 == nil then
        v26 = false;
    else
        v26 = v25.Owned == true;
    end;

    return v26;
end;

function u1.Invalidate(p27, p28) -- Line: 56
    -- upvalues: u4 (copy), u2 (copy), u14 (ref)
    u4[p27] = (u4[p27] or 0) + 1;

    if u2[p27] then
        if p28 then
            u2[p27][p28] = nil;
        else
            u2[p27] = nil;
        end;
    end;

    u14();
end;

function u1.OwnsUserId(u29, u30, p31, p32) -- Line: 63
    -- upvalues: RunService (copy), Players (copy), u1 (copy), remember (copy), u2 (copy), u3 (copy), u5 (copy), u4 (copy), MarketplaceService (copy), ReplicatedStorage (copy)
    local v33;

    if type(u29) == "number" and (u29 > 0 and u29 < 9007199254740991) then
        v33 = u29 % 1 == 0;
    else
        v33 = false;
    end;

    local v34;

    if v33 then
        if type(u30) == "number" and (u30 > 0 and u30 < 9007199254740991) then
            v34 = u30 % 1 == 0;
        else
            v34 = false;
        end;
    else
        if RunService:IsStudio() and (type(u29) == "number" and (u29 < 0 and (u29 > -9007199254740991 and u29 % 1 == 0))) then
            v34 = Players:GetPlayerByUserId(u29);

            if not (v34 and (v34.Parent == Players and v34)) then
                v34 = nil;
            end;
        else
            v34 = nil;
        end;

        if v34 then
            if type(u30) == "number" and (u30 > 0 and u30 < 9007199254740991) then
                v34 = u30 % 1 == 0;
            else
                v34 = false;
            end;
        end;
    end;

    assert(v34, "Invalid ownership identifier");

    if RunService:IsClient() then
        assert(u29 == Players.LocalPlayer.UserId, "Use the gift service for recipient checks");
    end;

    if u1.KnownOwnedUserId(u29, u30) then
        return true;
    end;

    if RunService:IsServer() then
        local Database = require(game.ServerScriptService:WaitForChild("Database"));
        local PlayerByUserId = Players:GetPlayerByUserId(u29);

        if PlayerByUserId then
            local v35 = os.clock() + 10;

            while PlayerByUserId.Parent == Players and (not Database[PlayerByUserId] and os.clock() < v35) do
                task.wait(0.1);
            end;

            local v36 = Database[PlayerByUserId];
            local v37;

            if v36 then
                v37 = v36:IsActive();
            else
                v37 = v36;
            end;

            assert(v37, "Profile is unavailable");
            local Data = v36.Data;

            if Data then
                Data = Data.UnlockedGamepasses;
            end;

            local v38;

            if type(Data) == "table" then
                v38 = (Data[tostring(u30)] == true or Data[u30] == true) and true or table.find(Data, u30) ~= nil;
            else
                v38 = false;
            end;

            if v38 then
                local LastSavedData = v36.LastSavedData;

                if LastSavedData then
                    LastSavedData = LastSavedData.UnlockedGamepasses;
                end;

                local v39;

                if type(LastSavedData) == "table" then
                    v39 = (LastSavedData[tostring(u30)] == true or LastSavedData[u30] == true) and true or table.find(LastSavedData, u30) ~= nil;
                else
                    v39 = false;
                end;

                if v39 then
                    remember(u29, u30, true);
                end;

                return true;
            end;

            if u29 < 0 then
                return false;
            end;
        else
            local v40 = Database.ReadUserData(u29, p31 == true, p32);

            if v40 then
                v40 = v40.UnlockedGamepasses;
            end;

            local v41;

            if type(v40) == "table" then
                v41 = (v40[tostring(u30)] == true or v40[u30] == true) and true or table.find(v40, u30) ~= nil;
            else
                v41 = false;
            end;

            if v41 then
                remember(u29, u30, true);

                return true;
            end;
        end;
    end;

    local v42 = u2[u29];
    local v43;

    if v42 then
        v43 = v42[u30];
    else
        v43 = v42;
    end;

    if not v43 or v43.Expires <= os.clock() then
        if v43 then
            v42[u30] = nil;

            if next(v42) then
                v43 = nil;
            else
                u2[u29] = nil;
                v43 = nil;
            end;
        else
            v43 = nil;
        end;
    end;

    if v43 and not p31 then
        return v43.Owned;
    end;

    local v44 = tostring(u29) .. "_" .. tostring(u30);

    while u3[v44] do
        task.wait(0.05);
    end;

    local v45 = u2[u29];
    local v46;

    if v45 then
        v46 = v45[u30];
    else
        v46 = v45;
    end;

    if not v46 or v46.Expires <= os.clock() then
        if v46 then
            v45[u30] = nil;

            if next(v45) then
                v46 = nil;
            else
                u2[u29] = nil;
                v46 = nil;
            end;
        else
            v46 = nil;
        end;
    end;

    if v46 and (v46.Owned or not p31) then
        return v46.Owned;
    end;

    u3[v44] = true;
    u5[u29] = (u5[u29] or 0) + 1;
    local v47 = u4[u29] or 0;
    local success, result = pcall(function() -- Line: 96
        -- upvalues: RunService (ref), MarketplaceService (ref), u29 (copy), u30 (copy), ReplicatedStorage (ref)
        if RunService:IsServer() then
            return MarketplaceService:UserOwnsGamePassAsync(u29, u30);
        end;

        local v48, v49 = ReplicatedStorage:WaitForChild("GamepassOwnershipRequest"):InvokeServer(u30);
        local v50;

        if v48 == true then
            v50 = type(v49) == "boolean";
        else
            v50 = false;
        end;

        assert(v50, "Ownership check unavailable");

        return v49;
    end);
    u3[v44] = nil;
    local v51 = u5;
    v51[u29] = v51[u29] - 1;

    if u5[u29] == 0 then
        u5[u29] = nil;
    end;

    if success then
        success = type(result) == "boolean";
    end;

    assert(success, "Ownership check unavailable");

    if v47 ~= (u4[u29] or 0) then
        return u1.OwnsUserId(u29, u30, true, p32);
    end;

    remember(u29, u30, result);

    return result;
end;

function u1.Owns(p52, p53, p54) -- Line: 110
    -- upvalues: u1 (copy)
    return u1.OwnsUserId(p52.UserId, p53, p54);
end;

if RunService:IsClient() then
    ReplicatedStorage:WaitForChild("GamepassOwnershipChanged").OnClientEvent:Connect(function(p55) -- Line: 114
        -- upvalues: u1 (copy), Players (copy)
        u1.Invalidate(Players.LocalPlayer.UserId, p55);
    end);
else
    Players.PlayerRemoving:Connect(function(p56) -- Line: 118
        -- upvalues: u2 (copy), u4 (copy), u14 (ref)
        local v57 = u2[p56.UserId];

        if p56.UserId < 0 then
            u2[p56.UserId] = nil;
            v57 = nil;
        end;

        if v57 then
            for i, v in v57 do
                if not v.Owned then
                    v57[i] = nil;
                end;
            end;
        end;

        u4[p56.UserId] = (u4[p56.UserId] or 0) + 1;
        u14();
    end);
end;

return u1;