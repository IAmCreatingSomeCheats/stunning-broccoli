-- Decompiled with Potassium's decompiler.

local StarterPlayerScripts = game:GetService("StarterPlayer").StarterPlayerScripts;
local WaitForGameToLoad = require(StarterPlayerScripts:WaitForChild("WaitForGameToLoad"));

while WaitForGameToLoad.loaded == false do
    task.wait();
end;

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local CollectionService = game:GetService("CollectionService");
local ProximityPromptService = game:GetService("ProximityPromptService");
local MarketplaceService = game:GetService("MarketplaceService");
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer.PlayerGui;
local ReplicatedStorage = game:GetService("ReplicatedStorage");
game:GetService("TweenService");
local ShopPurchaseConfig = require(ReplicatedStorage:WaitForChild("ShopPurchaseConfig"));
local NotificationSystem = require(game:GetService("StarterPlayer").StarterPlayerScripts:WaitForChild("NotificationSystem"));
local FormatNumber = require(ReplicatedStorage:WaitForChild("FormatNumber"));
local PanelManager = require(StarterPlayerScripts:WaitForChild("PanelManager"));
local ShopUIController = require(StarterPlayerScripts:WaitForChild("ShopUIController"));
local AdventShop = require(StarterPlayerScripts:WaitForChild("AdventShop"));
local UpdateButton = ReplicatedStorage:WaitForChild("UpdateButton");
local u1 = {};
local u2 = nil;
UpdateButton.OnClientEvent:Connect(function(p3, p4, p5) -- Line: 27
    -- upvalues: ShopUIController (copy), u2 (ref), u1 (copy)
    local v6 = tonumber(p3);

    if not (v6 and (v6 > 0 and (v6 < (1 / 0) and (v6 % 1 == 0 and (p4 == "purchasedGamepass" or p4 == "purchasedUGC"))))) then
        return;
    end;

    if p5 == true then
        ShopUIController.PlayPurchaseSuccess();
    end;

    if u2 then
        u2(v6, p4);

        return;
    end;

    if p4 == "purchasedUGC" or u1[v6] ~= "purchasedUGC" then
        u1[v6] = p4;
    end;
end);
local UGCLimiteds = require(ReplicatedStorage:WaitForChild("UGCLimiteds"));
local ViceCityPack = require(ReplicatedStorage:WaitForChild("ViceCityPack"));
local PromptPurchaseEvent = ReplicatedStorage:WaitForChild("PromptPurchaseEvent");
local MultiplierUpdated = ReplicatedStorage:WaitForChild("MultiplierUpdated");
local GetMultipliers = ReplicatedStorage:WaitForChild("GetMultipliers");
local OnGlobalGift = ReplicatedStorage:WaitForChild("OnGlobalGift");
local SendGift = ReplicatedStorage:WaitForChild("SendGift");
local CardContent = PlayerGui:WaitForChild("Shop"):WaitForChild("shopFrame"):WaitForChild("items"):WaitForChild("ScrollingFrame"):WaitForChild("CardContent");
local shopFrame = PlayerGui.Shop:WaitForChild("shopFrame");
local giftFrame = PlayerGui.Shop:WaitForChild("giftFrame");
local topbar = PlayerGui.Shop:WaitForChild("shopFrame"):WaitForChild("topbar");
local giftbutton = topbar:WaitForChild("giftbutton");
topbar:WaitForChild("description");
local input = giftFrame:WaitForChild("input");
local continue = giftFrame:WaitForChild("continue");
local text = continue:WaitForChild("text");
local ImageLabel = giftFrame:WaitForChild("ImageLabel");
local Image = ImageLabel.Image;
local title = giftFrame:WaitForChild("topbar"):WaitForChild("title");
local Text = title.Text;
local giftingUserLabel = topbar:WaitForChild("giftingUserLabel");
local close = topbar:WaitForChild("close");
local Frame = PlayerGui:WaitForChild("Sidebar"):WaitForChild("Frame");
local UGCShop = Frame:WaitForChild("UGCShopSlot"):WaitForChild("UGCShop");
ShopUIController.BindButton(UGCShop);
ShopUIController.BindButton(Frame:WaitForChild("GemShopSlot"):WaitForChild("GemShop"));
local gemshopbutton = topbar:WaitForChild("gemshopbutton");
local secondarymarketbutton = topbar:WaitForChild("secondarymarketbutton");
TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.In);
local GiftSelection = require(StarterPlayerScripts:WaitForChild("GiftSelection"));
local u7 = false;
local u8 = nil;
local u9 = nil;
local u10 = false;
local u11 = false;
giftFrame.Visible = false;
local RequestUGCGemQuote = ReplicatedStorage:WaitForChild("RequestUGCGemQuote");

local function notifyShop(p12) -- Line: 80
    -- upvalues: NotificationSystem (copy)
    NotificationSystem:SendNotification(p12, 4);
end;

local u17 = require(StarterPlayerScripts:WaitForChild("GemUGCConfirmation")).new(PlayerGui.Shop:WaitForChild("GemPurchaseModal"), shopFrame, {
    CanOpen = function() -- Line: 84, Name: CanOpen
        -- upvalues: u11 (ref), u7 (ref), PanelManager (copy), shopFrame (copy)
        local v13 = u11 and (not u7 and PanelManager:IsPanelOpen(shopFrame)) and shopFrame.Visible;

        return v13;
    end,

    RequestQuote = function(p14) -- Line: 87, Name: RequestQuote
        -- upvalues: RequestUGCGemQuote (copy)
        return RequestUGCGemQuote:InvokeServer(p14);
    end,

    Confirm = function(p15, p16) -- Line: 90, Name: Confirm
        -- upvalues: PromptPurchaseEvent (copy)
        PromptPurchaseEvent:FireServer(p15, true, false, p16);
    end,

    Notify = notifyShop
});
PanelManager.CurrentPanelChanged:Connect(function(p18) -- Line: 95
    -- upvalues: shopFrame (copy), u17 (copy)
    if p18 ~= shopFrame then
        u17:Close();
    end;
end);
local u26 = require(StarterPlayerScripts:WaitForChild("ShopItemController")).new(CardContent, {
    MarketplaceService = MarketplaceService,
    Player = LocalPlayer,
    Limiteds = UGCLimiteds,
    OnPurchaseSucceeded = ShopUIController.PlayPurchaseSuccess,
    FormatNumber = FormatNumber,
    Notify = notifyShop,

    PurchaseLimited = function(u19, p20) -- Line: 108, Name: PurchaseLimited
        -- upvalues: u7 (ref), u10 (ref), SendGift (copy), u8 (ref), NotificationSystem (copy), u11 (ref), UGCLimiteds (copy), PromptPurchaseEvent (copy), u17 (copy)
        if u7 then
            if u10 then
                return;
            end;

            u10 = true;
            local v21, v22, v23 = pcall(function() -- Line: 114
                -- upvalues: SendGift (ref), u19 (copy), u8 (ref)
                return SendGift:InvokeServer(tostring(u19), u8);
            end);
            u10 = false;

            if not v21 then
                NotificationSystem:SendNotification("The gift couldn\'t be sent. Please try again.", 4);

                return;
            end;

            if not v22 then
                NotificationSystem:SendNotification(v23 or "The gift couldn\'t be sent.", 4);
            end;
        else
            if u11 then
                local v24 = UGCLimiteds[u19];

                if v24.waitingForClaim or v24.hasGift then
                    PromptPurchaseEvent:FireServer(u19, true, false, "Claim");

                    return;
                end;

                if not v24.PriceInGems then
                    NotificationSystem:SendNotification("This UGC cannot be purchased with Gems.", 4);

                    return;
                end;

                local v25;

                if type(v24.name) == "string" and v24.name ~= "" then
                    v25 = v24.name;
                else
                    v25 = tostring(u19);
                end;

                u17:Open(u19, v25);

                return;
            end;

            PromptPurchaseEvent:FireServer(u19, false, p20);
        end;
    end
});

u2 = function(p27, p28) -- Line: 139
    -- upvalues: UGCLimiteds (copy), u26 (copy)
    local v29 = UGCLimiteds[p27];

    if not v29 then
        return;
    end;

    if p28 == "purchasedGamepass" then
        v29.waitingForClaim = true;
    elseif p28 == "purchasedUGC" then
        v29.owned = true;
        v29.waitingForClaim = nil;
    end;

    local v30 = u26.Records[p27];

    if v30 and not v30.IsRoblox then
        u26:Render(v30);
    end;
end;

for i, v in pairs(u1) do
    u2(i, v);
end;

table.clear(u1);
close.Activated:Connect(function() -- Line: 154
    -- upvalues: PanelManager (copy)
    PanelManager:CloseCurrentPanel();
end);

local function ResetPurchaseButton(p31) -- Line: 158
    -- upvalues: u26 (copy)
    local v32 = u26.Records[tonumber(p31)];

    if v32 and not v32.IsRoblox then
        u26:Render(v32);
    end;
end;

local function CancelGift() -- Line: 165
    -- upvalues: GiftSelection (copy), u7 (ref), u9 (ref), u8 (ref), giftbutton (copy), giftingUserLabel (copy), u26 (copy), u11 (ref)
    GiftSelection.Clear();
    u7 = false;
    u9 = nil;
    u8 = nil;
    giftbutton:WaitForChild("TextLabel").Text = "Send a Gift";
    giftingUserLabel.Visible = false;
    u26:SetModes(u7, u11);
end;

local function CancelGemPurchase() -- Line: 176
    -- upvalues: u11 (ref), u17 (copy), shopFrame (copy), gemshopbutton (copy), u26 (copy), u7 (ref)
    u11 = false;
    u17:Close();
    shopFrame:SetAttribute("GemShopMode", false);
    gemshopbutton.TextLabel.Text = "Gem Shop";
    u26:SetModes(u7, u11);
end;

local function CancelSecondaryMarket() -- Line: 184
    -- upvalues: secondarymarketbutton (copy), u26 (copy), CardContent (copy)
    secondarymarketbutton.TextLabel.Text = "Secondary Market";
    u26:SetSecondaryMode(false);
    CardContent.Parent.CanvasPosition = Vector2.zero;
end;

local u33 = require(StarterPlayerScripts:WaitForChild("UGCShowcaseShopNavigation")).new(shopFrame, CardContent, PlayerGui.Shop:WaitForChild("ShowcasePreview"), PanelManager, u26, function() -- Line: 191
    -- upvalues: u26 (copy), secondarymarketbutton (copy), CardContent (copy), u7 (ref), GiftSelection (copy), u9 (ref), u8 (ref), giftbutton (copy), giftingUserLabel (copy), u11 (ref), u17 (copy), shopFrame (copy), gemshopbutton (copy)
    if u26.SecondaryMode then
        secondarymarketbutton.TextLabel.Text = "Secondary Market";
        u26:SetSecondaryMode(false);
        CardContent.Parent.CanvasPosition = Vector2.zero;
    end;

    if u7 then
        GiftSelection.Clear();
        u7 = false;
        u9 = nil;
        u8 = nil;
        giftbutton:WaitForChild("TextLabel").Text = "Send a Gift";
        giftingUserLabel.Visible = false;
        u26:SetModes(u7, u11);
    end;

    if u11 then
        u11 = false;
        u17:Close();
        shopFrame:SetAttribute("GemShopMode", false);
        gemshopbutton.TextLabel.Text = "Gem Shop";
        u26:SetModes(u7, u11);
    end;
end);
AdventShop.OpenRequested:Connect(function(p34) -- Line: 197
    -- upvalues: AdventShop (copy), u26 (copy), ViceCityPack (copy), u33 (copy), NotificationSystem (copy)
    local u35 = AdventShop.Get(p34);

    if not u35 or u35.GemKey then
        return;
    end;

    if u35.AssetId then
        local v36 = u26.Records[u35.AssetId];

        if v36 and not v36.AdventClaimable then
            u26:RefreshRecord(v36);
        end;
    elseif u35.Pack then
        for _, v in ViceCityPack.AssetIds do
            local v37 = u26.Records[v];

            if v37 and not v37.AdventClaimable then
                u26:RefreshRecord(v37);
            end;
        end;
    end;

    u33:OpenTarget(function(p38) -- Line: 209
        -- upvalues: AdventShop (ref), u35 (copy), u26 (ref), NotificationSystem (ref)
        local v39 = os.clock() + 3;

        while p38() and AdventShop.Get(u35.Day) == u35 do
            local AdventCard = u26:GetAdventCard(u35);

            if AdventCard then
                return AdventCard, AdventCard:FindFirstChild("buy");
            end;

            task.wait(0.1);

            if v39 <= os.clock() then
                if p38() then
                    NotificationSystem:SendNotification("This Advent item is unavailable right now.", 4);
                end;

                return;
            end;
        end;

        return nil;
    end);
end);
ProximityPromptService.PromptTriggered:Connect(function(p40, p41) -- Line: 221
    -- upvalues: LocalPlayer (copy), CollectionService (copy), u33 (copy)
    if p41 ~= LocalPlayer or not (CollectionService:HasTag(p40, "UGCShowcasePrompt") and p40:IsDescendantOf(workspace)) then
        return;
    end;

    local Attribute = p40:GetAttribute("ShowcaseAssetId");
    local Attribute2 = p40:GetAttribute("ShowcaseImage");

    if typeof(Attribute) ~= "number" or typeof(Attribute2) ~= "string" then
        return;
    end;

    u33:OpenAsset(Attribute, p40.ObjectText, Attribute2);
end);
UGCShop.Activated:Connect(function() -- Line: 231
    -- upvalues: u33 (copy), PanelManager (copy), shopFrame (copy)
    u33:Clear();
    PanelManager:OpenPanel(shopFrame);
end);
secondarymarketbutton.Activated:Connect(function() -- Line: 236
    -- upvalues: u33 (copy), u26 (copy), secondarymarketbutton (copy), CardContent (copy), u7 (ref), GiftSelection (copy), u9 (ref), u8 (ref), giftbutton (copy), giftingUserLabel (copy), u11 (ref), u17 (copy), shopFrame (copy), gemshopbutton (copy)
    u33:Clear();

    if u26.SecondaryMode then
        secondarymarketbutton.TextLabel.Text = "Secondary Market";
        u26:SetSecondaryMode(false);
        CardContent.Parent.CanvasPosition = Vector2.zero;

        return;
    end;

    if u7 then
        GiftSelection.Clear();
        u7 = false;
        u9 = nil;
        u8 = nil;
        giftbutton:WaitForChild("TextLabel").Text = "Send a Gift";
        giftingUserLabel.Visible = false;
        u26:SetModes(u7, u11);
    end;

    if u11 then
        u11 = false;
        u17:Close();
        shopFrame:SetAttribute("GemShopMode", false);
        gemshopbutton.TextLabel.Text = "Gem Shop";
        u26:SetModes(u7, u11);
    end;

    secondarymarketbutton.TextLabel.Text = "Cancel";
    u26:SetSecondaryMode(true);
    CardContent.Parent.CanvasPosition = Vector2.zero;
end);
gemshopbutton.Activated:Connect(function() -- Line: 253
    -- upvalues: u33 (copy), u26 (copy), secondarymarketbutton (copy), CardContent (copy), u7 (ref), GiftSelection (copy), u9 (ref), u8 (ref), giftbutton (copy), giftingUserLabel (copy), u11 (ref), gemshopbutton (copy), shopFrame (copy), u17 (copy)
    u33:Clear();

    if u26.SecondaryMode then
        secondarymarketbutton.TextLabel.Text = "Secondary Market";
        u26:SetSecondaryMode(false);
        CardContent.Parent.CanvasPosition = Vector2.zero;
    end;

    if u7 == true then
        GiftSelection.Clear();
        u7 = false;
        u9 = nil;
        u8 = nil;
        giftbutton:WaitForChild("TextLabel").Text = "Send a Gift";
        giftingUserLabel.Visible = false;
        u26:SetModes(u7, u11);
    end;

    if u11 == false then
        u11 = true;
        gemshopbutton.TextLabel.Text = "Cancel";
        u26:SetModes(u7, u11);
        shopFrame:SetAttribute("GemShopMode", true);

        return;
    end;

    u11 = false;
    u17:Close();
    shopFrame:SetAttribute("GemShopMode", false);
    gemshopbutton.TextLabel.Text = "Gem Shop";
    u26:SetModes(u7, u11);
end);
giftbutton.Activated:Connect(function() -- Line: 272
    -- upvalues: u33 (copy), u26 (copy), secondarymarketbutton (copy), CardContent (copy), u11 (ref), u17 (copy), shopFrame (copy), gemshopbutton (copy), u7 (ref), giftbutton (copy), GiftSelection (copy), u9 (ref), u8 (ref), giftingUserLabel (copy)
    u33:Clear();

    if u26.SecondaryMode then
        secondarymarketbutton.TextLabel.Text = "Secondary Market";
        u26:SetSecondaryMode(false);
        CardContent.Parent.CanvasPosition = Vector2.zero;
    end;

    if u11 == true then
        u11 = false;
        u17:Close();
        shopFrame:SetAttribute("GemShopMode", false);
        gemshopbutton.TextLabel.Text = "Gem Shop";
        u26:SetModes(u7, u11);
    end;

    if giftbutton:WaitForChild("TextLabel").Text ~= "Cancel" then
        GiftSelection.Open(shopFrame);

        return;
    end;

    GiftSelection.Clear();
    u7 = false;
    u9 = nil;
    u8 = nil;
    giftbutton:WaitForChild("TextLabel").Text = "Send a Gift";
    giftingUserLabel.Visible = false;
    u26:SetModes(u7, u11);
end);
giftFrame:WaitForChild("topbar"):WaitForChild("closebutton").Activated:Connect(function() -- Line: 288, Name: CloseGiftPanel
    -- upvalues: PanelManager (copy), GiftSelection (copy), shopFrame (copy)
    PanelManager:OpenPanel(GiftSelection.ReturnPanel or shopFrame);
end);
input.Focused:Connect(function() -- Line: 294
    -- upvalues: text (copy), title (copy), Text (copy)
    text.Text = "Continue";
    title.Text = Text;
end);

local function resolveGiftRecipient(p42) -- Line: 300
    -- upvalues: RunService (copy), Players (copy)
    local v43 = tonumber(p42);

    if v43 and (v43 == 0 or (math.abs(v43) >= 9007199254740991 or v43 % 1 ~= 0)) then
        return nil;
    end;

    local v44 = nil;

    if RunService:IsStudio() then
        if v43 and v43 < 0 then
            v44 = Players:GetPlayerByUserId(v43);
        elseif not v43 then
            for _, v in Players:GetPlayers() do
                if v.UserId < 0 and v.Name:lower() == p42:lower() then
                    v44 = v;
                    break;
                end;
            end;
        end;
    end;

    if v44 and v44.Parent == Players then
        return v44.UserId, v44.Name, true;
    end;

    local v45;

    if v43 or p42 == "" then
        v45 = v43;
    else
        local v46;
        v46, v45 = pcall(Players.GetUserIdFromNameAsync, Players, p42);

        if not v46 then
            v45 = v43;
        end;
    end;

    if type(v45) ~= "number" or (v45 <= 0 or (v45 >= 9007199254740991 or v45 % 1 ~= 0)) then
        return nil;
    end;

    local success, result = pcall(Players.GetNameFromUserIdAsync, Players, v45);

    if success and (type(result) == "string" and result ~= "") then
        return v45, result, false;
    end;

    return nil;
end;

local u47 = false;
continue.Activated:Connect(function() -- Line: 330
    -- upvalues: u47 (ref), text (copy), input (copy), resolveGiftRecipient (copy), u8 (ref), u9 (ref), title (copy), ImageLabel (copy), Image (copy), Players (copy), ShopPurchaseConfig (copy), Text (copy), giftbutton (copy), u7 (ref), GiftSelection (copy), PanelManager (copy), shopFrame (copy), giftingUserLabel (copy), u26 (copy), u11 (ref)
    if u47 then
        return;
    end;

    u47 = true;

    if text.Text ~= "Continue" then
        if text.Text == "Confirm" then
            text.Text = "Continue";
            title.Text = Text;
            giftbutton:WaitForChild("TextLabel").Text = "Cancel";
            u7 = true;
            GiftSelection.Set(u8, u9);
            PanelManager:OpenPanel(GiftSelection.ReturnPanel or shopFrame);
            giftingUserLabel.Text = "Gifting: " .. (u9 or u8);
            giftingUserLabel.Visible = true;
            u26:SetModes(u7, u11);
            u47 = false;
        end;

        return;
    end;

    local Text2 = input.Text;
    local u48, v49, v50 = resolveGiftRecipient(Text2);

    if input.Text ~= Text2 then
        u47 = false;

        return;
    end;

    if u48 then
        u8 = u48;
        u9 = v49;
        title.Text = "Is this the right person?";
        ImageLabel.Image = Image;

        if not v50 then
            local success, result = pcall(function() -- Line: 346
                -- upvalues: Players (ref), u48 (copy)
                return Players:GetUserThumbnailAsync(u48, Enum.ThumbnailType.AvatarThumbnail, Enum.ThumbnailSize.Size180x180);
            end);

            if input.Text ~= Text2 then
                u47 = false;

                return;
            end;

            if success then
                ImageLabel.Image = result;
            end;
        end;

        local v51 = os.clock() + ShopPurchaseConfig.GiftRecipientConfirmationSeconds;
        text.Text = string.format("%.1f", ShopPurchaseConfig.GiftRecipientConfirmationSeconds);

        while true do
            if text.Text == "Continue" then
                u47 = false;

                return;
            end;

            local v52 = v51 - os.clock();

            if v52 <= 0 then
                break;
            end;

            text.Text = string.format("%.1f", math.ceil(v52 * 10) / 10);
            task.wait((math.min(0.1, v52)));
        end;

        text.Text = "Confirm";
    end;

    u47 = false;
end);
GiftSelection.Changed:Connect(function() -- Line: 384
    -- upvalues: u8 (ref), u9 (ref), GiftSelection (copy), u7 (ref), u26 (copy), secondarymarketbutton (copy), CardContent (copy), u11 (ref), u17 (copy), shopFrame (copy), gemshopbutton (copy), giftbutton (copy), giftingUserLabel (copy)
    u8 = GiftSelection.UserId;
    u9 = GiftSelection.Username;
    u7 = u8 ~= nil;

    if u7 then
        if u26.SecondaryMode then
            secondarymarketbutton.TextLabel.Text = "Secondary Market";
            u26:SetSecondaryMode(false);
            CardContent.Parent.CanvasPosition = Vector2.zero;
        end;

        if u11 then
            u11 = false;
            u17:Close();
            shopFrame:SetAttribute("GemShopMode", false);
            gemshopbutton.TextLabel.Text = "Gem Shop";
            u26:SetModes(u7, u11);
        end;
    end;

    giftbutton.TextLabel.Text = u7 and "Cancel" or "Send a Gift";
    giftingUserLabel.Visible = u7;
    giftingUserLabel.Text = u7 and ("Gifting: " .. tostring(u9 or u8) or "") or "";
    u26:SetModes(u7, u11);
end);
GiftSelection.MarkReady();
OnGlobalGift.OnClientEvent:Connect(function(u53, p54) -- Line: 399
    -- upvalues: ViceCityPack (copy), UGCLimiteds (copy), u26 (copy), RunService (copy), Players (copy), NotificationSystem (copy)
    local v55 = tonumber(p54);
    local v56;

    if v55 == ViceCityPack.GamePassId then
        v56 = ViceCityPack.Name;

        for _, v in ViceCityPack.AssetIds do
            UGCLimiteds[v].hasGift = true;
            local v57 = u26.Records[tonumber(v)];

            if v57 and not v57.IsRoblox then
                u26:Render(v57);
            end;
        end;
    else
        local v58 = u26.Records[v55];

        if not v58 or v58.IsRoblox then
            return;
        end;

        v56 = UGCLimiteds[v55].name;
        UGCLimiteds[v55].hasGift = true;
        local v59 = u26.Records[tonumber(v55)];

        if v59 and not v59.IsRoblox then
            u26:Render(v59);
        end;
    end;

    local success, result = pcall(function() -- Line: 416
        -- upvalues: RunService (ref), u53 (copy), Players (ref)
        local v60 = RunService:IsStudio();

        if v60 then
            if type(u53) == "number" and u53 < 0 then
                v60 = Players:GetPlayerByUserId(u53);
            else
                v60 = false;
            end;
        end;

        if v60 then
            return v60.Name;
        end;

        if type(u53) == "number" and u53 > 0 then
            return Players:GetNameFromUserIdAsync(u53);
        end;

        return nil;
    end);

    if success and type(result) == "string" then
        NotificationSystem:SendNotification(result .. " sent you a gift! (" .. v56 .. ")", 5);

        return;
    end;

    NotificationSystem:SendNotification("Someone sent you a gift! (" .. v56 .. ")", 5);
end);
local GemCounter = PlayerGui:WaitForChild("GemCounter"):WaitForChild("GemCounter");
local u61 = {
    FriendBoost = GemCounter:WaitForChild("FriendBoost"),
    GamepassBoost = GemCounter:WaitForChild("GamepassBoost"),
    MembershipBoost = GemCounter:WaitForChild("MembershipBoost")
};
local u62 = {};

for i, v in u61 do
    u62[i] = v.Text:gsub("^%+0%% ", "");
end;

local function updateMultiplierLabels(p63) -- Line: 440
    -- upvalues: u61 (copy), u62 (copy)
    for i, v in u61 do
        v.Text = ("+%g%% %s"):format((p63 and (p63[i] or 0) or 0) * 100, u62[i]);
    end;
end;

MultiplierUpdated.OnClientEvent:Connect(updateMultiplierLabels);
updateMultiplierLabels(GetMultipliers:InvokeServer());
local u64 = nil;
local u65 = time() + 30;
u26:Refresh();

local function refreshVisibleShop() -- Line: 456
    -- upvalues: u64 (ref), shopFrame (copy), u65 (ref), u26 (copy), refreshVisibleShop (copy)
    u64 = nil;

    if not shopFrame.Visible then
        return;
    end;

    local v66 = time();

    if u65 <= v66 then
        u65 = v66 + 30;
        u26:Refresh();
    end;

    local task_delay = task.delay;
    local v67 = u65 - time();
    u64 = task_delay(math.max(0.05, v67), refreshVisibleShop);
end;

shopFrame:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 467
    -- upvalues: u64 (ref), shopFrame (copy), refreshVisibleShop (copy)
    if u64 then
        task.cancel(u64);
        u64 = nil;
    end;

    if shopFrame.Visible then
        refreshVisibleShop();
    end;
end);

if shopFrame.Visible then
    refreshVisibleShop();
end;