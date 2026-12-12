-- Decompiled with Potassium's decompiler.

local MarketplaceService = game:GetService("MarketplaceService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local ViceCityDominus = require(ReplicatedStorage:WaitForChild("ShopCatalogConfig")).ViceCityDominus;
local LocalPlayer = Players.LocalPlayer;
local v1 = {};
local u2 = nil;

function v1.IsPromptOpen() -- Line: 12
    -- upvalues: u2 (ref)
    return u2 ~= nil;
end;

function v1.Prompt() -- Line: 16
    -- upvalues: u2 (ref), ViceCityDominus (copy), RunService (copy), ReplicatedStorage (copy), MarketplaceService (copy), LocalPlayer (copy)
    if u2 then
        return nil;
    end;

    local u3 = {};
    u2 = u3;
    local v4 = ViceCityDominus.PurchaseBonusEnabled and not RunService:IsStudio() and ReplicatedStorage:FindFirstChild("ObserveViceCityDominusPrompt");

    if v4 then
        pcall(v4.InvokeServer, v4);
    end;

    local ObserveAdEarningsPrompt = ReplicatedStorage:FindFirstChild("ObserveAdEarningsPrompt");

    if ObserveAdEarningsPrompt then
        pcall(ObserveAdEarningsPrompt.InvokeServer, ObserveAdEarningsPrompt, "Asset", ViceCityDominus.AssetId, false);
    end;

    if pcall(MarketplaceService.PromptPurchase, MarketplaceService, LocalPlayer, ViceCityDominus.AssetId) then
        task.delay(120, function() -- Line: 37
            -- upvalues: u2 (ref), u3 (copy)
            if u2 == u3 then
                u2 = nil;
            end;
        end);

        return true;
    end;

    if u2 == u3 then
        u2 = nil;
    end;

    return false;
end;

MarketplaceService.PromptPurchaseFinished:Connect(function(p5, p6) -- Line: 43
    -- upvalues: LocalPlayer (copy), ViceCityDominus (copy), u2 (ref)
    if p5 == LocalPlayer and p6 == ViceCityDominus.AssetId then
        u2 = nil;
    end;
end);

return v1;