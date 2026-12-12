-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local MarketplaceService = game:GetService("MarketplaceService");
local PolicyService = game:GetService("PolicyService");
local StarterPlayerScripts = game:GetService("StarterPlayer").StarterPlayerScripts;
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local PanelManager = require(StarterPlayerScripts:WaitForChild("PanelManager"));
local ShopButtonAnimation = require(StarterPlayerScripts:WaitForChild("ShopButtonAnimation"));
local GiftSelection = require(StarterPlayerScripts:WaitForChild("GiftSelection"));
local GamepassOwnership = require(ReplicatedStorage:WaitForChild("GamepassOwnership"));
local GemShopCatalog = require(ReplicatedStorage:WaitForChild("GemShopCatalog"));
local NotificationSystem = require(StarterPlayerScripts:WaitForChild("NotificationSystem"));
local GemShopLayout = require(StarterPlayerScripts:WaitForChild("GemShopLayout"));
local AdventShop = require(StarterPlayerScripts:WaitForChild("AdventShop"));
local UGCShowcaseShopNavigation = require(StarterPlayerScripts:WaitForChild("UGCShowcaseShopNavigation"));
local GlobalGiftRequest = ReplicatedStorage:WaitForChild("GlobalGiftRequest");
local script_Parent = script.Parent;
local shopFrame = script_Parent:WaitForChild("shopFrame");
local topbar = shopFrame:WaitForChild("topbar");
local items = shopFrame:WaitForChild("items");
local u1 = {
    Gems = items:WaitForChild("Gems"),
    Gamepasses = items:WaitForChild("Gamepasses")
};
local u2 = {
    Gems = u1.Gems:WaitForChild("CardContent"),
    Gamepasses = u1.Gamepasses:WaitForChild("CardContent")
};
local u3 = GemShopLayout.Capture(topbar);
local u4 = "Gems";
local u5 = false;
local u6 = 1;
local u7 = nil;
local u8 = {};
local u9 = {};
local ShopPurchaseConfig = require(ReplicatedStorage:WaitForChild("ShopPurchaseConfig"));
local GiftRetryInitialSeconds = ShopPurchaseConfig.GiftRetryInitialSeconds;
local u10 = nil;
local u11 = false;
local u12 = 0;
local u13 = false;
local u14 = {};
local u15 = 0;

local function cooldownRemaining() -- Line: 40
    -- upvalues: GiftSelection (copy), LocalPlayer (copy)
    if not GiftSelection.UserId then
        return 0;
    end;

    local ServerTimeNow = workspace:GetServerTimeNow();
    local Attribute = LocalPlayer:GetAttribute("ShopPurchaseCooldownEndsAt");
    local Attribute2 = LocalPlayer:GetAttribute("GiftListCooldownEndsAt");
    local Attribute3 = LocalPlayer:GetAttribute("GiftDataCooldownEndsAt");
    local v16 = type(Attribute) == "number" and (Attribute - ServerTimeNow or 0) or 0;
    local v17 = type(Attribute2) == "number" and (Attribute2 - ServerTimeNow or 0) or 0;
    local v18 = type(Attribute3) == "number" and (Attribute3 - ServerTimeNow or 0) or 0;

    return math.max(0, v16, v17, v18);
end;

local function notify(p19) -- Line: 48
    -- upvalues: NotificationSystem (copy), ShopPurchaseConfig (copy)
    NotificationSystem:SendNotification(p19, ShopPurchaseConfig.GiftShopNotificationDurationSeconds);
end;

local function isPresent() -- Line: 49
    -- upvalues: script_Parent (copy), PlayerGui (copy), shopFrame (copy), topbar (copy), items (copy), u1 (copy), u2 (copy)
    local v20;

    if script.Parent == script_Parent and (script_Parent.Parent == PlayerGui and (shopFrame.Parent == script_Parent and (topbar.Parent == shopFrame and (items.Parent == shopFrame and (u1.Gems.Parent == items and (u1.Gamepasses.Parent == items and u2.Gems.Parent == u1.Gems)))))) then
        v20 = u2.Gamepasses.Parent == u1.Gamepasses;
    else
        v20 = false;
    end;

    return v20;
end;

local function layout() -- Line: 55
    -- upvalues: isPresent (copy), GemShopLayout (copy), shopFrame (copy), u3 (copy), GiftSelection (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera and isPresent() then
        GemShopLayout.Apply(shopFrame, u3, GiftSelection.UserId ~= nil, workspace_CurrentCamera.ViewportSize);
    end;
end;

local function selfLuckTier() -- Line: 59
    -- upvalues: u7 (ref)
    local v21 = u7 and u7:NextLuckTier();

    return v21;
end;

local function render(p22: boolean?) -- Line: 62
    -- upvalues: isPresent (copy), GiftSelection (copy), u6 (ref), u7 (ref), cooldownRemaining (copy), u2 (copy), GemShopCatalog (copy), u5 (ref), AdventShop (copy), u14 (copy), shopFrame (copy), u4 (ref), u8 (ref), u10 (ref), LocalPlayer (copy), u9 (ref), topbar (copy), GemShopLayout (copy), u3 (copy)
    if not isPresent() then
        return;
    end;

    local v23;

    if GiftSelection.UserId then
        v23 = u6;
    else
        v23 = u7 and u7:NextLuckTier();
    end;

    local v24 = cooldownRemaining();

    for _, v in u2 do
        for _, child in v:GetChildren() do
            local v25 = GemShopCatalog.Items[child.Name];

            if v25 then
                child.Visible = not v25.LuckTier or u5 and v25.LuckTier == v23;
                local v26 = u7 and u7:GetPrice(v25, GiftSelection.UserId ~= nil);
                local v27;

                if GiftSelection.UserId or v25.Kind ~= "Gems" then
                    v27 = nil;
                else
                    v27 = AdventShop.ForCard(v25.Key);
                end;

                u14[child] = v27;
                AdventShop.RenderBadge(child, v27);
                local v28;

                if v27 then
                    v28 = AdventShop.GetPrice(v27, shopFrame.Visible and u4 == "Gems");
                else
                    v28 = nil;
                end;

                local v29 = not GiftSelection.UserId and u8[v25.Id] == true;
                local v30 = u10 == child;
                local v31;

                if GiftSelection.UserId == nil then
                    v31 = false;
                else
                    v31 = LocalPlayer:GetAttribute("GlobalGiftPaused") == true;
                end;

                local v32;

                if GiftSelection.UserId == nil then
                    v32 = false;
                else
                    v32 = LocalPlayer:GetAttribute("GiftPending") == true;
                end;

                local v33;

                if GiftSelection.UserId == nil then
                    v33 = false;
                else
                    v33 = (u9[tostring(v25.ProductId)] or 0) > 0;
                end;

                local v34;

                if v30 then
                    v34 = "Processing...";
                elseif v24 > 0 then
                    v34 = "Wait " .. math.ceil(v24) .. "s";
                elseif v31 then
                    v34 = "Rejoin to retry";
                elseif v33 then
                    v34 = "Send Gift";
                elseif v32 then
                    v34 = "Gift Pending";
                elseif v27 then
                    v34 = AdventShop.PriceText(v28, true);
                else
                    v34 = v26 and (v26.Available and (" " .. tostring(v26.Price) or "Offsale") or "Offsale") or "...";
                end;

                child.buy.price.Text = v34;
                child.buy.DisplayPrice.Text = v34;
                child.buy.DisplayPrice.Visible = not v29 or v30;
                local v35;

                if v29 then
                    v35 = not v30;
                else
                    v35 = v29;
                end;

                child.buy.ClaimedDisplay.Visible = v35;
                local v36;

                if v29 then
                    v36 = not v30;
                else
                    v36 = v29;
                end;

                child.buy.PurchaseCheck.Visible = v36;
                child.buy.UIGradient.Color = child.buy:GetAttribute(v29 and "OwnedGradient" or "AvailableGradient");
                local v37 = (GiftSelection.UserId ~= nil or v25.Kind ~= "Gamepass") and true or u8[v25.Id] ~= nil;

                if u10 == nil and v24 <= 0 then
                    local v38 = not (v31 or v29);

                    if v38 then
                        if v37 then
                            if not v32 or v33 then
                                if v27 == nil then
                                    if not v33 then
                                        if v26 == nil then
                                            v33 = false;
                                        else
                                            v33 = v26.Available;
                                        end;
                                    end;
                                else
                                    v33 = true;
                                end;
                            end;
                        else
                            v33 = v37;
                        end;
                    else
                        v33 = v38;
                    end;
                else
                    v33 = false;
                end;

                child.buy.Active = v33;
                child.buy.Selectable = child.buy.Active;
            end;
        end;
    end;

    topbar.giftbutton.TextLabel.Text = GiftSelection.UserId and "Cancel Gift" or topbar.giftbutton:GetAttribute("DefaultText");
    shopFrame.giftingUserLabel.Visible = GiftSelection.UserId ~= nil;
    shopFrame.giftingUserLabel.Text = GiftSelection.UserId and ("Gifting: " .. tostring(GiftSelection.Username or GiftSelection.UserId) or "") or "";

    if not p22 then
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera and isPresent() then
            GemShopLayout.Apply(shopFrame, u3, GiftSelection.UserId ~= nil, workspace_CurrentCamera.ViewportSize);
        end;
    end;
end;

u7 = require(StarterPlayerScripts:WaitForChild("GemShopPreloader")).new({
    Catalog = GemShopCatalog,
    RetrySeconds = GiftRetryInitialSeconds,

    Price = function(p39, p40) -- Line: 100, Name: Price
        -- upvalues: MarketplaceService (copy)
        return MarketplaceService:GetProductInfoAsync(p40 and p39.ProductId or p39.Id, (not p40 and p39.Kind == "Gamepass" and true or false) and Enum.InfoType.GamePass or Enum.InfoType.Product);
    end,

    Owns = function(p41) -- Line: 105, Name: Owns
        -- upvalues: GamepassOwnership (copy), LocalPlayer (copy)
        return GamepassOwnership.Owns(LocalPlayer, p41);
    end,

    Spawn = task.spawn,
    Defer = task.defer,
    Wait = task.wait,

    Present = function() -- Line: 107, Name: Present
        -- upvalues: LocalPlayer (copy), Players (copy), isPresent (copy)
        local v42;

        if LocalPlayer.Parent == Players then
            v42 = isPresent();
        else
            v42 = false;
        end;

        return v42;
    end,

    Changed = render
});
u8 = u7.Owned;

local function refreshPrices() -- Line: 111
    -- upvalues: u7 (ref)
    u7:Refresh();
end;

local function refreshGiftOwnership() -- Line: 114
    -- upvalues: u12 (ref), u11 (ref), GiftSelection (copy), LocalPlayer (copy), Players (copy), isPresent (copy), GlobalGiftRequest (copy), u6 (ref), render (copy), GiftRetryInitialSeconds (copy)
    u12 = u12 + 1;

    if u11 or not GiftSelection.UserId then
        return;
    end;

    u11 = true;
    task.defer(function() -- Line: 118
        -- upvalues: GiftSelection (ref), LocalPlayer (ref), Players (ref), isPresent (ref), u12 (ref), GlobalGiftRequest (ref), u6 (ref), render (ref), GiftRetryInitialSeconds (ref), u11 (ref)
        while GiftSelection.UserId and (LocalPlayer.Parent == Players and isPresent()) do
            local UserId = GiftSelection.UserId;
            local v43, v44, v45 = pcall(function() -- Line: 122
                -- upvalues: GlobalGiftRequest (ref), UserId (copy)
                return GlobalGiftRequest:InvokeServer("LuckOffer", UserId);
            end);

            if u12 == u12 and UserId == GiftSelection.UserId then
                if v43 and (v44 == true and (type(v45) == "table" and type(v45.NextLuckTier) == "number")) then
                    u6 = v45.NextLuckTier;
                    render();
                    break;
                end;

                task.wait(GiftRetryInitialSeconds);
            end;
        end;

        u11 = false;
    end);
end;

local function setTab(p46) -- Line: 134
    -- upvalues: u15 (ref), u4 (ref), u1 (copy), topbar (copy), render (copy), shopFrame (copy), refreshPrices (copy)
    u15 = u15 + 1;
    u4 = p46;

    for i, v in u1 do
        v.Visible = i == u4;
    end;

    for i, v in {
        Gems = topbar.gemsTab,
        Gamepasses = topbar.gamepassesTab
    } do
        v.UIGradient.Color = v:GetAttribute(i == u4 and "SelectedGradient" or "UnselectedGradient");
        v:SetAttribute("Selected", i == u4);
    end;

    render();

    if shopFrame.Visible then
        task.defer(refreshPrices);
    end;
end;

for _, v in u2 do
    for _, child in v:GetChildren() do
        local u47 = GemShopCatalog.Items[child.Name];

        if u47 then
            ShopButtonAnimation.Bind(child.buy);
            child.buy.Activated:Connect(function() -- Line: 150
                -- upvalues: u10 (ref), child (copy), u14 (copy), render (copy), GiftSelection (copy), AdventShop (copy), NotificationSystem (copy), ShopPurchaseConfig (copy), u7 (ref), u47 (copy), u9 (ref), GlobalGiftRequest (copy), u6 (ref), u8 (ref), u5 (ref), MarketplaceService (copy), LocalPlayer (copy)
                if u10 or not child.buy.Active then
                    return;
                end;

                u10 = child;
                local u48 = u14[child];
                render();
                local UserId = GiftSelection.UserId;
                local success, result = pcall(function() -- Line: 156
                    -- upvalues: u48 (copy), AdventShop (ref), NotificationSystem (ref), ShopPurchaseConfig (ref), u7 (ref), u47 (ref), UserId (copy), u9 (ref), GlobalGiftRequest (ref), u6 (ref), u8 (ref), u5 (ref), MarketplaceService (ref), LocalPlayer (ref)
                    if u48 then
                        local v49, v50 = AdventShop.Purchase(u48);

                        if not v49 then
                            NotificationSystem:SendNotification(v50 or "The Advent checkout could not be opened.", ShopPurchaseConfig.GiftShopNotificationDurationSeconds);
                        end;

                        return;
                    end;

                    local Price = u7:GetPrice(u47, UserId ~= nil);
                    local v51;

                    if UserId == nil then
                        v51 = false;
                    else
                        v51 = (u9[tostring(u47.ProductId)] or 0) > 0;
                    end;

                    if not (v51 or Price) then
                        u7:Refresh();
                        NotificationSystem:SendNotification("The price is still loading. Please try again.", ShopPurchaseConfig.GiftShopNotificationDurationSeconds);

                        return;
                    end;

                    if not (v51 or Price.Available) then
                        NotificationSystem:SendNotification("This item is currently off sale.", ShopPurchaseConfig.GiftShopNotificationDurationSeconds);

                        return;
                    end;

                    if UserId then
                        local v52, v53, v54 = GlobalGiftRequest:InvokeServer("Prompt", u47.ProductId, UserId);

                        if not v52 then
                            if type(v54) == "table" and type(v54.NextLuckTier) == "number" then
                                u6 = v54.NextLuckTier;
                            end;

                            NotificationSystem:SendNotification(v53 or "The gift purchase could not be opened.", ShopPurchaseConfig.GiftShopNotificationDurationSeconds);
                        end;
                    else
                        if u47.PassId then
                            if u8[u47.Id] then
                                return;
                            end;

                            if u47.LuckTier then
                                if not u5 then
                                    return;
                                end;

                                local v55 = u7 and u7:NextLuckTier();

                                if v55 ~= u47.LuckTier then
                                    return;
                                end;
                            end;

                            MarketplaceService:PromptGamePassPurchase(LocalPlayer, u47.Id);

                            return;
                        end;

                        MarketplaceService:PromptProductPurchase(LocalPlayer, u47.Id);
                    end;
                end);
                u10 = nil;

                if not success then
                    warn("Shop purchase failed:", result);
                    NotificationSystem:SendNotification("The purchase could not be opened. Please try again.", ShopPurchaseConfig.GiftShopNotificationDurationSeconds);
                end;

                render();
            end);
        end;
    end;
end;

for _, v in {
    topbar.close,
    topbar.gemsTab,
    topbar.gamepassesTab,
    topbar.giftbutton
} do
    ShopButtonAnimation.Bind(v);
end;

topbar.close.Activated:Connect(function() -- Line: 188
    -- upvalues: PanelManager (copy)
    PanelManager:CloseCurrentPanel();
end);
topbar.gemsTab.Activated:Connect(function() -- Line: 189
    -- upvalues: setTab (copy)
    setTab("Gems");
end);
topbar.gamepassesTab.Activated:Connect(function() -- Line: 190
    -- upvalues: setTab (copy)
    setTab("Gamepasses");
end);
topbar.giftbutton.Activated:Connect(function() -- Line: 191
    -- upvalues: u10 (ref), GiftSelection (copy), shopFrame (copy)
    if u10 then
        return;
    end;

    if GiftSelection.UserId then
        GiftSelection.Clear();

        return;
    end;

    GiftSelection.Open(shopFrame);
end);
GiftSelection.Changed:Connect(function() -- Line: 195
    -- upvalues: u6 (ref), u12 (ref), u11 (ref), GiftSelection (copy), LocalPlayer (copy), Players (copy), isPresent (copy), GlobalGiftRequest (copy), render (copy), GiftRetryInitialSeconds (copy), shopFrame (copy), refreshPrices (copy)
    u6 = nil;
    u12 = u12 + 1;

    if not u11 and GiftSelection.UserId then
        u11 = true;
        task.defer(function() -- Line: 118
            -- upvalues: GiftSelection (ref), LocalPlayer (ref), Players (ref), isPresent (ref), u12 (ref), GlobalGiftRequest (ref), u6 (ref), render (ref), GiftRetryInitialSeconds (ref), u11 (ref)
            while GiftSelection.UserId and (LocalPlayer.Parent == Players and isPresent()) do
                local UserId = GiftSelection.UserId;
                local v56, v57, v58 = pcall(function() -- Line: 122
                    -- upvalues: GlobalGiftRequest (ref), UserId (copy)
                    return GlobalGiftRequest:InvokeServer("LuckOffer", UserId);
                end);

                if u12 == u12 and UserId == GiftSelection.UserId then
                    if v56 and (v57 == true and (type(v58) == "table" and type(v58.NextLuckTier) == "number")) then
                        u6 = v58.NextLuckTier;
                        render();
                        break;
                    end;

                    task.wait(GiftRetryInitialSeconds);
                end;
            end;

            u11 = false;
        end);
    end;

    render();

    if shopFrame.Visible then
        task.defer(refreshPrices);
    end;
end);
ReplicatedStorage.GamepassOwnershipChanged.OnClientEvent:Connect(function(p59) -- Line: 201
    -- upvalues: u7 (ref), render (copy)
    u7:MarkOwned(p59);
    render();
end);

local function updateRecovery() -- Line: 205
    -- upvalues: LocalPlayer (copy), u9 (ref), render (copy)
    local Attribute = LocalPlayer:GetAttribute("RecoverableGlobalGifts");
    local v60, v61;

    if type(Attribute) == "string" then
        local JSONDecode = game:GetService("HttpService").JSONDecode;
        local HttpService = game:GetService("HttpService");
        v60, v61 = pcall(JSONDecode, HttpService, Attribute);
    else
        v60 = false;
        v61 = nil;
    end;

    u9 = not (v60 and (type(v61) == "table" and v61)) and {} or v61;
    render();
end;

LocalPlayer:GetAttributeChangedSignal("RecoverableGlobalGifts"):Connect(updateRecovery);

local function anyCooldownRemaining() -- Line: 215
    -- upvalues: LocalPlayer (copy)
    local ServerTimeNow = workspace:GetServerTimeNow();
    local Attribute = LocalPlayer:GetAttribute("ShopPurchaseCooldownEndsAt");
    local Attribute2 = LocalPlayer:GetAttribute("GiftListCooldownEndsAt");
    local Attribute3 = LocalPlayer:GetAttribute("GiftDataCooldownEndsAt");
    local v62 = type(Attribute) == "number" and (Attribute - ServerTimeNow or 0) or 0;
    local v63 = type(Attribute2) == "number" and (Attribute2 - ServerTimeNow or 0) or 0;
    local v64 = type(Attribute3) == "number" and (Attribute3 - ServerTimeNow or 0) or 0;

    return math.max(0, v62, v63, v64);
end;

local function updateCooldown() -- Line: 222
    -- upvalues: render (copy), u13 (ref), anyCooldownRemaining (copy), LocalPlayer (copy), Players (copy), isPresent (copy), ShopPurchaseConfig (copy)
    render();

    if u13 or anyCooldownRemaining() <= 0 then
        return;
    end;

    u13 = true;
    task.defer(function() -- Line: 226
        -- upvalues: LocalPlayer (ref), Players (ref), isPresent (ref), anyCooldownRemaining (ref), ShopPurchaseConfig (ref), render (ref), u13 (ref)
        while LocalPlayer.Parent == Players and (isPresent() and anyCooldownRemaining() > 0) do
            task.wait(ShopPurchaseConfig.GiftCooldownRefreshSeconds);
            render();
        end;

        u13 = false;
    end);
end;

LocalPlayer:GetAttributeChangedSignal("ShopPurchaseCooldownEndsAt"):Connect(updateCooldown);
LocalPlayer:GetAttributeChangedSignal("GiftListCooldownEndsAt"):Connect(updateCooldown);
LocalPlayer:GetAttributeChangedSignal("GiftDataCooldownEndsAt"):Connect(updateCooldown);
LocalPlayer:GetAttributeChangedSignal("GiftPending"):Connect(render);
LocalPlayer:GetAttributeChangedSignal("GlobalGiftPaused"):Connect(render);
LocalPlayer:GetAttributeChangedSignal("ShopLuckMultiplier"):Connect(function() -- Line: 239
    -- upvalues: render (copy), shopFrame (copy), u4 (ref), refreshPrices (copy)
    render();

    if shopFrame.Visible and u4 == "Gamepasses" then
        task.defer(refreshPrices);
    end;
end);
PlayerGui:WaitForChild("Sidebar"):WaitForChild("Frame"):WaitForChild("GemShopSlot"):WaitForChild("GemShop").Activated:Connect(function() -- Line: 244
    -- upvalues: PanelManager (copy), shopFrame (copy)
    PanelManager:OpenPanel(shopFrame);
end);
shopFrame:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout);
local workspace_CurrentCamera = workspace.CurrentCamera;

if workspace_CurrentCamera then
    workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(layout);
end;

shopFrame:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 248
    -- upvalues: shopFrame (copy), render (copy), refreshPrices (copy), u15 (ref)
    if not shopFrame.Visible then
        u15 = u15 + 1;

        return;
    end;

    render(true);
    task.defer(refreshPrices);
end);
AdventShop.Changed:Connect(function() -- Line: 256
    -- upvalues: shopFrame (copy), u4 (ref), render (copy)
    if shopFrame.Visible and u4 == "Gems" then
        render(true);
    end;
end);
u1.Gems.InputBegan:Connect(function(p65) -- Line: 259
    -- upvalues: u15 (ref)
    if p65.UserInputType == Enum.UserInputType.Touch or p65.UserInputType == Enum.UserInputType.MouseButton1 then
        u15 = u15 + 1;
    end;
end);
u1.Gems.InputChanged:Connect(function(p66) -- Line: 264
    -- upvalues: u15 (ref)
    if p66.UserInputType == Enum.UserInputType.MouseWheel then
        u15 = u15 + 1;
    end;
end);
AdventShop.OpenRequested:Connect(function(p67) -- Line: 267
    -- upvalues: AdventShop (copy), isPresent (copy), u2 (copy), GiftSelection (copy), setTab (copy), u15 (ref), PanelManager (copy), shopFrame (copy), UGCShowcaseShopNavigation (copy), u1 (copy)
    local u68 = AdventShop.Get(p67);

    if not (u68 and u68.GemKey) then
        return;
    end;

    if not isPresent() then
        return;
    end;

    local u69 = u2.Gems:FindFirstChild(u68.GemKey);

    if not u69 then
        return;
    end;

    if GiftSelection.UserId then
        GiftSelection.Clear();
    end;

    setTab("Gems");
    local u70 = u15;

    if not PanelManager:IsPanelOpen(shopFrame) then
        PanelManager:OpenPanel(shopFrame);
    end;

    local function isCurrent() -- Line: 277
        -- upvalues: isPresent (ref), u69 (copy), u2 (ref), u70 (copy), u15 (ref), PanelManager (ref), shopFrame (ref), AdventShop (ref), u68 (copy)
        local v71 = isPresent();

        if v71 then
            if u69.Parent == u2.Gems and u70 == u15 then
                v71 = PanelManager:IsPanelOpen(shopFrame) and AdventShop.Get(u68.Day) == u68;
            else
                v71 = false;
            end;
        end;

        return v71;
    end;

    local v72 = os.clock() + 1;

    while true do
        local v73 = isPresent();

        if v73 then
            if u69.Parent == u2.Gems and u70 == u15 then
                v73 = PanelManager:IsPanelOpen(shopFrame) and AdventShop.Get(u68.Day) == u68;
            else
                v73 = false;
            end;
        end;

        if not (v73 and (shopFrame.UIScale.Scale ~= 1 and os.clock() < v72)) then
            local v74 = isPresent();

            if v74 then
                if u69.Parent == u2.Gems and u70 == u15 then
                    v74 = PanelManager:IsPanelOpen(shopFrame) and AdventShop.Get(u68.Day) == u68;
                else
                    v74 = false;
                end;
            end;

            if v74 then
                UGCShowcaseShopNavigation.ScrollTo(u1.Gems, u69, isCurrent, u69.buy);
            end;

            return;
        end;

        task.wait();
    end;
end);
shopFrame.UIScale.Scale = 0;
shopFrame.Visible = false;
setTab(u4);
updateRecovery();
render();

if not u13 and anyCooldownRemaining() > 0 then
    u13 = true;
    task.defer(function() -- Line: 226
        -- upvalues: LocalPlayer (copy), Players (copy), isPresent (copy), anyCooldownRemaining (copy), ShopPurchaseConfig (copy), render (copy), u13 (ref)
        while LocalPlayer.Parent == Players and (isPresent() and anyCooldownRemaining() > 0) do
            task.wait(ShopPurchaseConfig.GiftCooldownRefreshSeconds);
            render();
        end;

        u13 = false;
    end);
end;

u7:Refresh();
local u75 = false;
local u76 = false;

local function openRecovery() -- Line: 293
    -- upvalues: LocalPlayer (copy), u75 (ref), u76 (ref), GiftSelection (copy), Players (copy), isPresent (copy), shopFrame (copy), NotificationSystem (copy), ShopPurchaseConfig (copy)
    if LocalPlayer:GetAttribute("GiftNeedsRecipient") ~= true then
        u75 = false;

        return;
    end;

    if u75 or (u76 or not GiftSelection.Ready) then
        return;
    end;

    u76 = true;
    task.defer(function() -- Line: 297
        -- upvalues: GiftSelection (ref), LocalPlayer (ref), Players (ref), isPresent (ref), shopFrame (ref), u75 (ref), NotificationSystem (ref), ShopPurchaseConfig (ref), u76 (ref)
        GiftSelection.Clear();

        while LocalPlayer.Parent == Players and (isPresent() and LocalPlayer:GetAttribute("GiftNeedsRecipient") == true) do
            if GiftSelection.Open(shopFrame) then
                u75 = true;
                NotificationSystem:SendNotification("Select a recipient for your paid gift. You will not be charged again.", ShopPurchaseConfig.GiftShopNotificationDurationSeconds);
                break;
            end;

            task.wait(ShopPurchaseConfig.GiftClientReadyRetrySeconds);
        end;

        u76 = false;
    end);
end;

LocalPlayer:GetAttributeChangedSignal("GiftNeedsRecipient"):Connect(openRecovery);
GiftSelection.ReadyChanged:Connect(openRecovery);
task.defer(openRecovery);

if GiftSelection.UserId then
    u6 = nil;
    u12 = u12 + 1;

    if not u11 and GiftSelection.UserId then
        u11 = true;
        task.defer(function() -- Line: 118
            -- upvalues: GiftSelection (copy), LocalPlayer (copy), Players (copy), isPresent (copy), u12 (ref), GlobalGiftRequest (copy), u6 (ref), render (copy), GiftRetryInitialSeconds (copy), u11 (ref)
            while GiftSelection.UserId and (LocalPlayer.Parent == Players and isPresent()) do
                local UserId = GiftSelection.UserId;
                local v77, v78, v79 = pcall(function() -- Line: 122
                    -- upvalues: GlobalGiftRequest (ref), UserId (copy)
                    return GlobalGiftRequest:InvokeServer("LuckOffer", UserId);
                end);

                if u12 == u12 and UserId == GiftSelection.UserId then
                    if v77 and (v78 == true and (type(v79) == "table" and type(v79.NextLuckTier) == "number")) then
                        u6 = v79.NextLuckTier;
                        render();
                        break;
                    end;

                    task.wait(GiftRetryInitialSeconds);
                end;
            end;

            u11 = false;
        end);
    end;
end;

local success, result = pcall(PolicyService.GetPolicyInfoForPlayerAsync, PolicyService, LocalPlayer);

if success then
    if type(result) == "table" then
        success = result.ArePaidRandomItemsRestricted == false;
    else
        success = false;
    end;
end;

u5 = success;
render();