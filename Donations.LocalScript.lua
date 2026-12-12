-- Decompiled with Potassium's decompiler.

local PurchaseIds = require(game:GetService("ReplicatedStorage"):WaitForChild("PurchaseIds"));
local DonationBoardBuy = workspace:WaitForChild("DonationBoardBuy");
local MarketplaceService = game:GetService("MarketplaceService");
local LocalPlayer = game:GetService("Players").LocalPlayer;
local OnSystemMessage = game:GetService("ReplicatedStorage"):WaitForChild("OnSystemMessage");
local NotificationSystem = require(game:GetService("StarterPlayer"):WaitForChild("StarterPlayerScripts"):WaitForChild("NotificationSystem"));
local TextChatService = game:GetService("TextChatService");
local u1 = {
    [5] = "Donate 5 Robux",
    [10] = "Donate 10 Robux",
    [25] = "Donate 25 Robux",
    [50] = "Donate 50 Robux",
    [100] = "Donate 100 Robux",
    [500] = "Donate 500 Robux",
    [1000] = "Donate 1K Robux",
    [10000] = "Donate 10K Robux",
    [100000] = "Donate 100K Robux",
    [1000000] = "Donate 1M Robux"
};

for _, child in pairs(DonationBoardBuy:WaitForChild("SurfaceGui"):WaitForChild("Frame"):GetChildren()) do
    if child:IsA("TextButton") then
        child.Activated:Connect(function() -- Line: 24
            -- upvalues: child (copy), u1 (copy), PurchaseIds (copy), MarketplaceService (copy), LocalPlayer (copy)
            local v2 = child:GetAttribute("PurchaseKey") or u1[child:GetAttribute("Robux")];

            if v2 then
                v2 = PurchaseIds[v2];
            end;

            if v2 and v2 > 0 then
                MarketplaceService:PromptProductPurchase(LocalPlayer, v2);
            end;
        end);
    end;
end;

OnSystemMessage.OnClientEvent:Connect(function(p3, p4) -- Line: 34
    -- upvalues: TextChatService (copy), NotificationSystem (copy)
    TextChatService.TextChannels.RBXGeneral:DisplaySystemMessage(p3);

    if p4 then
        NotificationSystem:SendNotification(p3, 3);
    end;
end);