-- Decompiled with Potassium's decompiler.

local LocalPlayer = game:GetService("Players").LocalPlayer;
local MarketplaceService = game:GetService("MarketplaceService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Icon = require(ReplicatedStorage:WaitForChild("Icon"));
local TopbarMenu = require(ReplicatedStorage:WaitForChild("TopbarMenu"));
local v1 = Icon.new();
v1:setName("RobloxPlus");
v1:setOrder(2);
v1:setLabel("Roblox Plus");
v1:setImage(109106741061830);
v1:oneClick();
v1:bindEvent("selected", function() -- Line: 12
    -- upvalues: MarketplaceService (copy), LocalPlayer (copy)
    MarketplaceService:PromptRobloxSubscriptionPurchase(LocalPlayer);
end);
TopbarMenu.AddIcon(v1);