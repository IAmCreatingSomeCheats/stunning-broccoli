-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local LocalPlayer = Players.LocalPlayer;
local NotificationSystem = require(game:GetService("StarterPlayer").StarterPlayerScripts:WaitForChild("NotificationSystem"));
local ShopPurchaseConfig = require(ReplicatedStorage:WaitForChild("ShopPurchaseConfig"));
local GemUGCNotification = ReplicatedStorage:WaitForChild("GemUGCNotification");
local ShopUIController = require(script.Parent:WaitForChild("ShopUIController"));
GemUGCNotification.OnClientEvent:Connect(function(p1, p2) -- Line: 10
    -- upvalues: ShopUIController (copy), ShopPurchaseConfig (copy), NotificationSystem (copy)
    if p2 == true then
        ShopUIController.PlayPurchaseSuccess();
    end;

    if type(p1) == "string" and #p1 <= ShopPurchaseConfig.GiftNotificationMaxCharacters then
        NotificationSystem:SendNotification(p1, ShopPurchaseConfig.GiftNotificationDurationSeconds);
    end;
end);
local BonusAttribute = require(ReplicatedStorage:WaitForChild("ShopCatalogConfig")).ViceCityDominus.BonusAttribute;
local u3 = false;

local function showViceCityDominusBonus() -- Line: 19
    -- upvalues: u3 (ref), LocalPlayer (copy), BonusAttribute (copy), ShopUIController (copy), NotificationSystem (copy)
    if not u3 and LocalPlayer:GetAttribute(BonusAttribute) == true then
        u3 = true;
        ShopUIController.PlayPurchaseSuccess();
        NotificationSystem:SendNotification("You received 1M gems for purchasing Vice City Dominus!", 5);
    end;
end;

LocalPlayer:GetAttributeChangedSignal(BonusAttribute):Connect(showViceCityDominusBonus);

if not u3 and LocalPlayer:GetAttribute(BonusAttribute) == true then
    u3 = true;
    ShopUIController.PlayPurchaseSuccess();
    NotificationSystem:SendNotification("You received 1M gems for purchasing Vice City Dominus!", 5);
end;

task.defer(function() -- Line: 31
    -- upvalues: ReplicatedStorage (copy), LocalPlayer (copy), Players (copy), ShopPurchaseConfig (copy)
    local GlobalGiftRequest = ReplicatedStorage:WaitForChild("GlobalGiftRequest");

    while LocalPlayer.Parent == Players do
        local success, result = pcall(function() -- Line: 34
            -- upvalues: GlobalGiftRequest (copy)
            return GlobalGiftRequest:InvokeServer("Ready");
        end);

        if success and result == true then
            return;
        end;

        task.wait(ShopPurchaseConfig.GiftClientReadyRetrySeconds);
    end;
end);