-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local StarterPlayer = game:GetService("StarterPlayer");
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
local StarterPlayerScripts = StarterPlayer.StarterPlayerScripts;
local NotificationSystem = require(StarterPlayerScripts:WaitForChild("NotificationSystem"));
local ShopUIController = require(StarterPlayerScripts:WaitForChild("ShopUIController"));
local ShopCatalogConfig = require(ReplicatedStorage:WaitForChild("ShopCatalogConfig"));
local ShopTryOnEvent = ReplicatedStorage:WaitForChild("ShopTryOnEvent");
local Shop = PlayerGui:WaitForChild("Shop");
local shopFrame = Shop:WaitForChild("shopFrame");
local CardContent = shopFrame:WaitForChild("items"):WaitForChild("ScrollingFrame"):WaitForChild("CardContent");
local u1 = {};
local u2 = {};
local u3 = {};
local u4 = false;
local u5 = 0;
local u6 = 0;
local PanelManager = require(StarterPlayerScripts:WaitForChild("PanelManager"));
ShopUIController.Bind(shopFrame, PanelManager);
ShopUIController.BindGift((Shop:WaitForChild("giftFrame")));

local function render() -- Line: 29
    -- upvalues: u1 (copy), ShopUIController (copy), u3 (ref)
    for i, v in u1 do
        local v7 = i;

        for _, v2 in v do
            ShopUIController.SetTrying(v2, u3[v7] == true);
        end;
    end;
end;

local function requestToggle(p8: string, p9: number) -- Line: 37
    -- upvalues: u4 (ref), u5 (ref), ShopCatalogConfig (copy), u6 (ref), ShopTryOnEvent (copy), NotificationSystem (copy)
    if u4 or os.clock() < u5 then
        return;
    end;

    u4 = true;
    u5 = os.clock() + ShopCatalogConfig.TryCooldown;
    u6 = u6 + 1;
    local u10 = u6;
    ShopTryOnEvent:FireServer(p8, p9);
    task.delay(12, function() -- Line: 47
        -- upvalues: u4 (ref), u6 (ref), u10 (copy), NotificationSystem (ref)
        if u4 and u6 == u10 then
            u4 = false;
            NotificationSystem:SendNotification("Your avatar is still updating. Please try again shortly.", 4);
        end;
    end);
end;

local function bindCard(p11: userdata) -- Line: 55
    -- upvalues: u2 (copy), u1 (copy), ShopUIController (copy), u3 (ref), requestToggle (copy)
    local u12 = tonumber(p11.Name);

    if not (p11:IsA("Frame") and (u12 and not u2[p11])) then
        return;
    end;

    local try = p11:FindFirstChild("try");

    if not try then
        return;
    end;

    u2[p11] = true;
    local u13 = p11:GetAttribute("ItemType") == "Bundle" and "Bundle" or "Asset";
    local v14 = u13 .. ":" .. tostring(u12);

    if not u1[v14] then
        u1[v14] = {};
    end;

    table.insert(u1[v14], try);
    ShopUIController.SetTrying(try, u3[v14] == true);
    try.Activated:Connect(function() -- Line: 72
        -- upvalues: requestToggle (ref), u13 (copy), u12 (copy)
        requestToggle(u13, u12);
    end);
end;

CardContent.ChildAdded:Connect(bindCard);

for _, child in CardContent:GetChildren() do
    bindCard(child);
end;

ShopTryOnEvent.OnClientEvent:Connect(function(p15: string, p16: any) -- Line: 82
    -- upvalues: u3 (ref), u4 (ref), u5 (ref), ShopCatalogConfig (copy), u6 (ref), render (copy), NotificationSystem (copy)
    if p15 ~= "State" then
        if p15 == "Notice" then
            NotificationSystem:SendNotification(p16, 4);

            return;
        end;

        if p15 == "Done" then
            u4 = false;
            local v17 = os.clock() + ShopCatalogConfig.TryCooldown;
            u5 = math.max(u5, v17);
            u6 = u6 + 1;
        end;

        return;
    end;

    u3 = p16.Equipped;
    u4 = false;
    u5 = os.clock() + ShopCatalogConfig.TryCooldown;
    u6 = u6 + 1;
    render();
end);
render();
ShopTryOnEvent:FireServer("Ready");