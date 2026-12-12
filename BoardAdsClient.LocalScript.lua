-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local MarketplaceService = game:GetService("MarketplaceService");
local BoardAdsConfig = require(ReplicatedStorage:WaitForChild("BoardAdsConfig"));
local BoardAdsEvent = ReplicatedStorage:WaitForChild("BoardAdsEvent");
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local u1 = #BoardAdsConfig.Slots;

local function waitForGui(p2: string) -- Line: 82
    -- upvalues: LocalPlayer (copy), PlayerGui (copy)
    while LocalPlayer.Parent and (PlayerGui.Parent == LocalPlayer and script.Parent) do
        local v3 = PlayerGui:WaitForChild(p2, 5);

        if v3 then
            return v3;
        end;
    end;

    return nil;
end;

local u4 = waitForGui("BoardAdsSurface");

if not u4 then
    return;
end;

local BoardAdsRoot = u4:WaitForChild("BoardAdsRoot");
local AdsView = BoardAdsRoot:WaitForChild("AdsView");
local PurchaseView = BoardAdsRoot:WaitForChild("PurchaseView");

local function syncButtonShell(u5: userdata) -- Line: 103
    local Parent = u5.Parent;
    Parent.Visible = u5.Visible;
    u5:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 105, Name: updateVisibility
        -- upvalues: Parent (copy), u5 (copy)
        Parent.Visible = u5.Visible;
    end);
end;

local v6 = {};
local v7 = {};

local function syncThumbnail(u8: userdata) -- Line: 112
    local Placeholder = u8:FindFirstChild("Placeholder");

    if not (Placeholder and Placeholder:IsA("GuiObject")) then
        return;
    end;

    Placeholder.Visible = u8.Image == "";
    u8:GetPropertyChangedSignal("Image"):Connect(function() -- Line: 117, Name: updateVisibility
        -- upvalues: Placeholder (copy), u8 (copy)
        Placeholder.Visible = u8.Image == "";
    end);
end;

for i = 1, u1 do
    local v9 = AdsView:WaitForChild("Ad" .. i);
    local Panel = v9:WaitForChild("CyanBorder"):WaitForChild("Panel");
    v6[i] = {
        Card = v9,
        Icon = Panel:WaitForChild("Icon"),
        Name = Panel:WaitForChild("AssetName"),
        Description = Panel:WaitForChild("Description"),
        Username = Panel:WaitForChild("Username"),
        Sponsored = Panel:WaitForChild("Sponsored"),
        Purchase = Panel:WaitForChild("PurchaseButtonShell"):WaitForChild("PurchaseButton")
    };
    local v10 = PurchaseView:WaitForChild("Slot" .. i);
    local CyanBorder = v10:WaitForChild("CyanBorder");
    local Panel2 = CyanBorder:WaitForChild("Panel");
    local Gradient = Panel2:WaitForChild("Gradient");
    local Attribute = v10:GetAttribute("SelectedPanelColor");
    local v11 = {
        Card = v10,
        SelectionStroke = v10:WaitForChild("SelectionStroke"),
        Border = CyanBorder,
        PanelGradient = Gradient,
        DefaultBorderColor = CyanBorder.BackgroundColor3,
        DefaultPanelColor = Gradient.Color
    };
    local v12;

    if typeof(Attribute) == "Color3" then
        v12 = ColorSequence.new(Gradient.Color.Keypoints[1].Value, Attribute);
    else
        v12 = Gradient.Color;
    end;

    v11.SelectedPanelColor = v12;
    v11.Icon = Panel2:WaitForChild("Icon");
    v11.SelectButton = Panel2:WaitForChild("SelectButtonShell"):WaitForChild("SelectButton");
    v11.Check = Panel2:WaitForChild("Check");
    v11.Price = Panel2:WaitForChild("Price");
    v7[i] = v11;
    local Purchase = v6[i].Purchase;
    local Parent = Purchase.Parent;
    Parent.Visible = Purchase.Visible;
    Purchase:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 105, Name: updateVisibility
        -- upvalues: Parent (copy), Purchase (copy)
        Parent.Visible = Purchase.Visible;
    end);
    local SelectButton = v7[i].SelectButton;
    local Parent2 = SelectButton.Parent;
    Parent2.Visible = SelectButton.Visible;
    SelectButton:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 105, Name: updateVisibility
        -- upvalues: Parent2 (copy), SelectButton (copy)
        Parent2.Visible = SelectButton.Visible;
    end);
    syncThumbnail(v6[i].Icon);
    syncThumbnail(v7[i].Icon);
    local _ = i;
end;

local u13 = {
    Root = BoardAdsRoot,
    AdsView = AdsView,
    PurchaseView = PurchaseView,
    CreateButton = AdsView:WaitForChild("CreateButtonShell"):WaitForChild("CreateButton"),
    BackButton = PurchaseView:WaitForChild("BackButtonShell"):WaitForChild("BackButton"),
    Slots = v6,
    Choices = v7,
    BuySelectedButton = PurchaseView:WaitForChild("BuySelectedButtonShell"):WaitForChild("BuySelectedButton")
};
local v14 = waitForGui("BoardAdsModal");

if not v14 then
    return;
end;

local CreateYourAd = v14:WaitForChild("CreateYourAd");
local Panel = CreateYourAd:WaitForChild("CreatorContent"):WaitForChild("CyanBorder"):WaitForChild("Panel");
local Inner = Panel:WaitForChild("InputPanel"):WaitForChild("Inner");
local AssetIDSection = Inner:WaitForChild("AssetIDSection");
local ToggleButton = Inner:WaitForChild("ToggleSection"):WaitForChild("ToggleButtonShell"):WaitForChild("ToggleButton");
local Inner2 = Panel:WaitForChild("PreviewPanel"):WaitForChild("Inner");
local u15 = {
    Gui = v14,
    Root = CreateYourAd,
    CloseButton = CreateYourAd:WaitForChild("CloseButtonShell"):WaitForChild("CloseButton"),
    AssetInput = AssetIDSection:WaitForChild("InputShell"):WaitForChild("AssetInput"),
    PreviewButton = AssetIDSection:WaitForChild("PreviewButtonShell"):WaitForChild("PreviewButton"),
    ToggleButton = ToggleButton,
    ToggleCheck = ToggleButton:WaitForChild("ToggleCheck"),
    PreviewIcon = Inner2:WaitForChild("ThumbnailShell"):WaitForChild("PreviewIcon"),
    PreviewName = Inner2:WaitForChild("PreviewName"),
    SlotLabel = CreateYourAd:WaitForChild("SlotLabel"),
    PurchaseButton = Panel:WaitForChild("PurchaseButtonShell"):WaitForChild("PurchaseButton"),
    Status = Panel:WaitForChild("Status")
};

for _, v in ipairs({
    u13.CreateButton,
    u13.BackButton,
    u13.BuySelectedButton,
    u15.CloseButton,
    u15.PreviewButton,
    u15.ToggleButton,
    u15.PurchaseButton
}) do
    local Parent = v.Parent;
    Parent.Visible = v.Visible;
    v:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 105, Name: updateVisibility
        -- upvalues: Parent (copy), v (copy)
        Parent.Visible = v.Visible;
    end);
end;

syncThumbnail(u15.PreviewIcon);
u15.Gui.Enabled = false;
local u16 = {};
local u17 = {};
local u18 = {};
local u19 = {};
local u20 = {};
local u21 = 0;
local u22 = 0;
local u23 = nil;
local u24 = nil;
local u25 = nil;
local u26 = nil;
local u27 = true;
local u28 = false;
local u29 = false;
local u30 = false;
local u31 = nil;
local u32 = 0;

local function setEnabled(p33: userdata, p34: boolean) -- Line: 225
    p33.Active = p34;
    p33.Selectable = p34;
end;

local function thumbnail(p35: number) -- Line: 230
    return string.format("rbxthumb://type=Asset&id=%.0f&w=420&h=420", p35);
end;

local function parseAssetId() -- Line: 234
    -- upvalues: u15 (copy), BoardAdsConfig (copy)
    local string_match_ret = string.match(u15.AssetInput.Text, "^%s*(%d+)%s*$");

    if not string_match_ret then
        return nil;
    end;

    local v36 = tonumber(string_match_ret);

    if v36 and (v36 >= 1 and (BoardAdsConfig.MaxAssetId >= v36 and v36 % 1 == 0)) then
        return v36;
    end;

    return nil;
end;

local function hasCredit(p37: number) -- Line: 248
    -- upvalues: u19 (copy)
    return (u19[p37] or 0) > 0;
end;

local function canUseSlot(p38: number) -- Line: 252
    -- upvalues: u19 (copy), BoardAdsConfig (copy), u17 (copy)
    local v39 = (u19[p38] or 0) > 0;

    if not v39 then
        if BoardAdsConfig.Slots[p38].ProductId > 0 then
            v39 = u17[p38] ~= nil;
        else
            v39 = false;
        end;
    end;

    return v39;
end;

local function refreshButtons() -- Line: 256
    -- upvalues: u29 (ref), u30 (ref), u24 (ref), u28 (ref), u31 (ref), u23 (ref), u13 (copy), u15 (copy), u26 (ref), u27 (ref), u25 (ref), BoardAdsConfig (copy), u19 (copy), u17 (copy), u18 (copy), u16 (copy)
    local v40 = u29 or u30;
    local v41 = u24;
    local v42 = u28;

    if v42 then
        if u31 == nil then
            v42 = false;
        else
            v42 = not v40 and u23 == nil;
        end;
    end;

    local CreateButton = u13.CreateButton;
    local v43 = u28;

    if v43 then
        if u31 == nil then
            v43 = false;
        else
            v43 = not v40;
        end;
    end;

    CreateButton.Active = v43;
    CreateButton.Selectable = v43;
    local BuySelectedButton = u13.BuySelectedButton;
    local v44;

    if v42 then
        v44 = v41 ~= nil;
    else
        v44 = v42;
    end;

    BuySelectedButton.Active = v44;
    BuySelectedButton.Selectable = v44;
    local PreviewButton = u15.PreviewButton;
    local v45;

    if v42 then
        v45 = u26 == nil;
    else
        v45 = v42;
    end;

    PreviewButton.Active = v45;
    PreviewButton.Selectable = v45;
    local ToggleButton2 = u15.ToggleButton;
    local v46 = not v40;
    ToggleButton2.Active = v46;
    ToggleButton2.Selectable = v46;
    u15.AssetInput.TextEditable = not v40;
    u15.ToggleCheck.Visible = u27;
    local v47 = u25;
    local v48;

    if v47 == nil then
        v48 = false;
    else
        local assetId = v47.assetId;
        local string_match_ret = string.match(u15.AssetInput.Text, "^%s*(%d+)%s*$");
        local v49;

        if string_match_ret then
            v49 = tonumber(string_match_ret);

            if not (v49 and (v49 >= 1 and (BoardAdsConfig.MaxAssetId >= v49 and v49 % 1 == 0))) then
                v49 = nil;
            end;
        else
            v49 = nil;
        end;

        v48 = assetId == v49;
    end;

    local v50;

    if v47 == nil then
        v50 = false;
    else
        v50 = not u27 or v47.purchasable;
    end;

    local PurchaseButton = u15.PurchaseButton;

    if v42 then
        if v41 == nil then
            v50 = false;
        else
            local v51 = (u19[v41] or 0) > 0;

            if not v51 then
                if BoardAdsConfig.Slots[v41].ProductId > 0 then
                    v51 = u17[v41] ~= nil;
                else
                    v51 = false;
                end;
            end;

            if v51 then
                if not v48 then
                    v50 = v48;
                end;
            else
                v50 = v51;
            end;
        end;
    else
        v50 = v42;
    end;

    PurchaseButton.Active = v50;
    PurchaseButton.Selectable = v50;

    if v40 then
        u13.BuySelectedButton.Text = "Purchase pending...";
        u15.PurchaseButton.Text = "Purchase pending...";
    elseif v41 and (u19[v41] or 0) > 0 then
        u13.BuySelectedButton.Text = "Use purchased slot";
        u15.PurchaseButton.Text = "Use purchased slot";
    elseif v41 and u17[v41] then
        local string_format_ret = string.format("%s %d", "", u17[v41]);
        u13.BuySelectedButton.Text = "Buy Selected Slot  " .. string_format_ret;
        u15.PurchaseButton.Text = "Purchase  " .. string_format_ret;
    elseif v41 and BoardAdsConfig.Slots[v41].ProductId <= 0 then
        u13.BuySelectedButton.Text = "  Buy Selected Slot";
        u15.PurchaseButton.Text = "  Purchase";
    elseif v41 and u18[v41] then
        u13.BuySelectedButton.Text = "Price unavailable";
        u15.PurchaseButton.Text = "Price unavailable";
    elseif v41 then
        u13.BuySelectedButton.Text = "Loading price...";
        u15.PurchaseButton.Text = "Loading price...";
    else
        u13.BuySelectedButton.Text = "  Buy Selected Slot";
        u15.PurchaseButton.Text = "  Purchase";
    end;

    u15.PreviewButton.Text = u26 and "Loading preview..." or "Load Preview";

    for i, v in ipairs(u13.Choices) do
        local SelectButton = v.SelectButton;
        SelectButton.Active = v42;
        SelectButton.Selectable = v42;
        v.SelectionStroke.Enabled = u24 == i;
        v.Check.Visible = u24 == i;
        v.SelectButton.Text = u24 == i and "Selected" or "Select";
        local v52 = u24 == i;
        local v53;

        if v52 then
            v53 = v.SelectionStroke.Color;
        else
            v53 = v.DefaultBorderColor;
        end;

        v.Border.BackgroundColor3 = v53;
        local v54;

        if v52 then
            v54 = v.SelectedPanelColor;
        else
            v54 = v.DefaultPanelColor;
        end;

        v.PanelGradient.Color = v54;

        if (u19[i] or 0) > 0 then
            v.Price.Text = "Slot purchase available";
        elseif u17[i] then
            v.Price.Text = string.format("%s %d", "", u17[i]);
        elseif BoardAdsConfig.Slots[i].ProductId <= 0 then
            v.Price.Text = "Unavailable";
        elseif u18[i] then
            v.Price.Text = "Price unavailable";
        else
            v.Price.Text = "Loading price...";
        end;
    end;

    for i, v in ipairs(u13.Slots) do
        local v55 = u16[i];
        local v56;

        if v42 then
            if v55 == nil then
                v56 = false;
            else
                v56 = v55.allowPurchase and v55.purchasable;
            end;
        else
            v56 = v42;
        end;

        local Purchase = v.Purchase;
        Purchase.Active = v56;
        Purchase.Selectable = v56;
    end;
end;

local function sendAction(u57: string, ...) -- Line: 326
    -- upvalues: u20 (copy), BoardAdsConfig (copy), u23 (ref), u21 (ref), u22 (ref), u32 (ref), BoardAdsEvent (copy), u26 (ref), u30 (ref), u15 (copy), refreshButtons (copy)
    local os_clock_ret = os.clock();
    local v58 = u20[u57];
    local v59 = u57 == "BuySlot" and true or u57 == "PurchaseAsset";
    local v60;

    if u57 == "Preview" then
        v60 = BoardAdsConfig.PreviewCooldown;
    elseif v59 then
        v60 = BoardAdsConfig.PurchaseCooldown;
    else
        v60 = BoardAdsConfig.ActionCooldown;
    end;

    if u23 or (os_clock_ret < u21 or v59 and os_clock_ret < u22) or v58 and os_clock_ret - v58 < v60 then
        return false;
    end;

    u20[u57] = os_clock_ret;
    u21 = os_clock_ret + BoardAdsConfig.ActionCooldown;

    if v59 then
        u22 = os_clock_ret + BoardAdsConfig.PurchaseCooldown;
    end;

    u23 = u57;
    u32 = u32 + 1;
    local u61 = u32;
    BoardAdsEvent:FireServer(u57, ...);
    local v62;

    if u57 == "Ready" then
        v62 = BoardAdsConfig.ReadyRetrySeconds;
    else
        v62 = BoardAdsConfig.ClientActionTimeoutSeconds;
    end;

    task.delay(v62, function() -- Line: 347
        -- upvalues: u23 (ref), u57 (copy), u32 (ref), u61 (copy), u26 (ref), u30 (ref), u15 (ref), refreshButtons (ref)
        if u23 ~= u57 or u32 ~= u61 then
            return;
        end;

        u23 = nil;
        u26 = nil;
        u30 = false;

        if u57 ~= "Ready" then
            u15.Status.Text = "Request timed out. Please try again";
        end;

        refreshButtons();
    end);

    return true;
end;

local function clearPreview() -- Line: 362
    -- upvalues: u25 (ref), u23 (ref), u26 (ref), u15 (copy), refreshButtons (copy)
    u25 = nil;

    if u23 ~= "Preview" then
        u26 = nil;
    end;

    u15.PreviewIcon.Image = "";
    u15.PreviewName.Text = "Your UGC preview";
    u15.Status.Text = "Review your UGC before purchasing the slot";
    refreshButtons();
end;

local function loadPreview() -- Line: 396
    -- upvalues: u28 (ref), u29 (ref), u30 (ref), u23 (ref), u26 (ref), u15 (copy), BoardAdsConfig (copy), sendAction (copy), u25 (ref), refreshButtons (copy)
    if not u28 or (u29 or (u30 or (u23 or u26))) then
        return;
    end;

    local string_match_ret = string.match(u15.AssetInput.Text, "^%s*(%d+)%s*$");
    local v63;

    if string_match_ret then
        v63 = tonumber(string_match_ret);

        if not (v63 and (v63 >= 1 and (BoardAdsConfig.MaxAssetId >= v63 and v63 % 1 == 0))) then
            v63 = nil;
        end;
    else
        v63 = nil;
    end;

    if not v63 then
        u15.Status.Text = "Enter a valid numeric UGC asset ID";

        return;
    end;

    if not sendAction("Preview", v63) then
        u15.Status.Text = "Please wait before loading another preview";

        return;
    end;

    u25 = nil;
    u26 = v63;
    u15.Status.Text = "Validating your UGC...";
    refreshButtons();
end;

local function bindBoard(p64: userdata?) -- Line: 418
    -- upvalues: u31 (ref), u4 (copy), u15 (copy), refreshButtons (copy)
    u31 = nil;
    u4.Adornee = nil;
    u4.Enabled = false;

    if p64 then
        local v65 = nil;

        if p64:IsA("BasePart") then
            v65 = p64;
        elseif p64:IsA("Model") then
            v65 = p64.PrimaryPart or p64:FindFirstChildWhichIsA("BasePart", true);
        end;

        if v65 then
            u31 = p64;
            u4.Adornee = v65;
            u4.Enabled = true;
        end;
    else
        u15.Gui.Enabled = false;
    end;

    refreshButtons();
end;

u13.CreateButton.Activated:Connect(function() -- Line: 441
    -- upvalues: u28 (ref), u29 (ref), u30 (ref), u13 (copy), refreshButtons (copy)
    if not u28 or (u29 or u30) then
        return;
    end;

    u13.AdsView.Visible = false;
    u13.PurchaseView.Visible = true;
    refreshButtons();
end);
u13.BackButton.Activated:Connect(function() -- Line: 450
    -- upvalues: u13 (copy)
    u13.AdsView.Visible = true;
    u13.PurchaseView.Visible = false;
end);

local function renderAds() -- Line: 373
    -- upvalues: u13 (copy), u16 (copy), refreshButtons (copy)
    for i, v in ipairs(u13.Slots) do
        local v66 = u16[i];

        if v66 and v66.assetId > 0 then
            v.Icon.Image = string.format("rbxthumb://type=Asset&id=%.0f&w=420&h=420", v66.assetId);
            v.Name.Text = v66.name;
            v.Description.Text = v66.description;
            v.Username.Text = "Sponsored by @" .. v66.username;
            v.Sponsored.Visible = true;
            v.Purchase.Visible = v66.allowPurchase;
            v.Purchase.Text = v66.purchasable and "Purchase" or "Unavailable";
        else
            v.Icon.Image = "";
            v.Name.Text = "Your UGC here";
            v.Description.Text = "Select Create to advertise your UGC";
            v.Username.Text = "Slot " .. i .. " available";
            v.Sponsored.Visible = false;
            v.Purchase.Visible = false;
        end;
    end;

    refreshButtons();
end;

for i, v in ipairs(u13.Choices) do
    v.SelectButton.Activated:Connect(function() -- Line: 456
        -- upvalues: u28 (ref), u29 (ref), u30 (ref), u24 (ref), i (copy), u25 (ref), u23 (ref), u26 (ref), u15 (copy), refreshButtons (copy)
        if not u28 or (u29 or u30) then
            return;
        end;

        if u24 ~= i then
            u24 = i;
            u25 = nil;

            if u23 ~= "Preview" then
                u26 = nil;
            end;

            u15.PreviewIcon.Image = "";
            u15.PreviewName.Text = "Your UGC preview";
            u15.Status.Text = "Review your UGC before purchasing the slot";
            refreshButtons();
        end;

        refreshButtons();
    end);
end;

u13.BuySelectedButton.Activated:Connect(function() -- Line: 468
    -- upvalues: u24 (ref), u28 (ref), u29 (ref), u30 (ref), u15 (copy), u19 (copy), BoardAdsConfig (copy), u17 (copy), refreshButtons (copy)
    local v67 = u24;

    if not (u28 and (v67 and not (u29 or u30))) then
        return;
    end;

    u15.SlotLabel.Text = "Advertising in Slot " .. v67;
    u15.Gui.Enabled = true;
    local v68 = (u19[v67] or 0) > 0;

    if not v68 then
        if BoardAdsConfig.Slots[v67].ProductId > 0 then
            v68 = u17[v67] ~= nil;
        else
            v68 = false;
        end;
    end;

    if not v68 then
        u15.Status.Text = "Slot purchases are unavailable right now";
    end;

    refreshButtons();
end);
u15.CloseButton.Activated:Connect(function() -- Line: 481
    -- upvalues: u15 (copy)
    u15.Gui.Enabled = false;
end);
u15.AssetInput:GetPropertyChangedSignal("Text"):Connect(clearPreview);
u15.AssetInput.FocusLost:Connect(function(p69: boolean) -- Line: 486
    -- upvalues: loadPreview (copy)
    if p69 then
        loadPreview();
    end;
end);
u15.PreviewButton.Activated:Connect(loadPreview);
u15.ToggleButton.Activated:Connect(function() -- Line: 493
    -- upvalues: u29 (ref), u30 (ref), u27 (ref), u25 (ref), u15 (copy), refreshButtons (copy)
    if u29 or u30 then
        return;
    end;

    u27 = not u27;

    if u25 and (not u25.purchasable and u27) then
        u15.Status.Text = "This UGC is off sale; turn off its purchase button to advertise it";
    else
        u15.Status.Text = "Review your UGC before purchasing the slot";
    end;

    refreshButtons();
end);
u15.PurchaseButton.Activated:Connect(function() -- Line: 506
    -- upvalues: u24 (ref), u25 (ref), u28 (ref), u15 (copy), BoardAdsConfig (copy), u19 (copy), u17 (copy), u29 (ref), u30 (ref), u27 (ref), sendAction (copy), refreshButtons (copy)
    local v70 = u24;
    local v71 = u25;

    if u28 and (v70 and v71) then
        local assetId = v71.assetId;
        local string_match_ret = string.match(u15.AssetInput.Text, "^%s*(%d+)%s*$");
        local v72;

        if string_match_ret then
            v72 = tonumber(string_match_ret);

            if not (v72 and (v72 >= 1 and (BoardAdsConfig.MaxAssetId >= v72 and v72 % 1 == 0))) then
                v72 = nil;
            end;
        else
            v72 = nil;
        end;

        if assetId == v72 then
            local v73 = (u19[v70] or 0) > 0;

            if not v73 then
                if BoardAdsConfig.Slots[v70].ProductId > 0 then
                    v73 = u17[v70] ~= nil;
                else
                    v73 = false;
                end;
            end;

            if v73 and not (u29 or u30) then
                if u27 and not v71.purchasable then
                    u15.Status.Text = "This UGC is off sale; turn off its purchase button to advertise it";

                    return;
                end;

                if not sendAction("BuySlot", v70, v71.assetId, u27) then
                    u15.Status.Text = "Please wait before purchasing another slot";

                    return;
                end;

                u30 = true;
                u15.Status.Text = "Preparing your slot purchase...";
                refreshButtons();
            end;
        end;
    end;
end);

for i, v in ipairs(u13.Slots) do
    v.Purchase.Activated:Connect(function() -- Line: 526
        -- upvalues: u16 (copy), i (copy), u28 (ref), u29 (ref), u30 (ref), sendAction (copy), refreshButtons (copy)
        local v74 = u16[i];

        if u28 and (v74 and (v74.allowPurchase and (v74.purchasable and not (u29 or u30)))) then
            sendAction("PurchaseAsset", i);
            refreshButtons();
        end;
    end);
end;

BoardAdsEvent.OnClientEvent:Connect(function(p75, p76) -- Line: 535
    -- upvalues: u1 (copy), u16 (copy), u19 (copy), u28 (ref), u29 (ref), u30 (ref), renderAds (copy), u26 (ref), u15 (copy), BoardAdsConfig (copy), u25 (ref), u27 (ref), refreshButtons (copy), u13 (copy), u23 (ref)
    if p75 == "State" and typeof(p76) == "table" then
        if typeof(p76.Ads) == "table" then
            for i = 1, u1 do
                local v77 = p76.Ads[i];
                local v78;

                if typeof(v77) == "table" and (typeof(v77.assetId) == "number" and (typeof(v77.username) == "string" and (typeof(v77.name) == "string" and typeof(v77.description) == "string"))) then
                    u16[i] = {
                        assetId = v77.assetId,
                        username = v77.username,
                        allowPurchase = v77.allowPurchase == true,
                        name = v77.name,
                        description = v77.description,
                        purchasable = v77.purchasable == true
                    };
                    v78 = i;
                else
                    u16[i] = nil;
                    v78 = i;
                end;
            end;
        end;

        if typeof(p76.Credits) == "table" then
            for i = 1, u1 do
                local v79 = p76.Credits[i];
                u19[i] = (typeof(v79) ~= "number" or v79 <= 0) and 0 or v79;
                local _ = i;
            end;
        end;

        u28 = p76.Ready == true;
        u29 = p76.Pending == true;
        u30 = false;
        renderAds();

        return;
    end;

    if p75 == "Preview" and typeof(p76) == "table" then
        if typeof(p76.assetId) == "number" and p76.assetId == u26 then
            local assetId = p76.assetId;
            local string_match_ret = string.match(u15.AssetInput.Text, "^%s*(%d+)%s*$");
            local v80;

            if string_match_ret then
                v80 = tonumber(string_match_ret);

                if not (v80 and (v80 >= 1 and (BoardAdsConfig.MaxAssetId >= v80 and v80 % 1 == 0))) then
                    v80 = nil;
                end;
            else
                v80 = nil;
            end;

            if assetId == v80 and (typeof(p76.name) == "string" and typeof(p76.description) == "string") then
                u25 = {
                    assetId = p76.assetId,
                    name = p76.name,
                    description = p76.description,
                    purchasable = p76.purchasable == true
                };
                u26 = nil;
                u15.PreviewIcon.Image = string.format("rbxthumb://type=Asset&id=%.0f&w=420&h=420", p76.assetId);
                u15.PreviewName.Text = p76.name;
                u15.Status.Text = u27 and not u25.purchasable and "This UGC is off sale; turn off its purchase button to advertise it" or "Review your UGC before purchasing the slot";
                refreshButtons();

                return;
            end;
        end;

        return;
    end;

    if p75 == "Notice" and typeof(p76) == "string" then
        u26 = nil;
        u30 = false;
        u15.Status.Text = p76;
        refreshButtons();

        return;
    end;

    if p75 == "Prompted" then
        u30 = false;
        u29 = true;
        u15.Status.Text = "Complete the Roblox purchase prompt to publish your ad";
        refreshButtons();

        return;
    end;

    if p75 ~= "Purchased" then
        if p75 == "ActionDone" and (typeof(p76) == "string" and p76 == u23) then
            if u23 == "Preview" and (u26 and not u25) then
                u15.Status.Text = "Preview could not load. Move near the board and try again";
            end;

            u23 = nil;
            u26 = nil;
            u30 = false;
            refreshButtons();
        end;

        return;
    end;

    u30 = false;
    u29 = false;
    u15.Gui.Enabled = false;
    u13.AdsView.Visible = true;
    u13.PurchaseView.Visible = false;
    u25 = nil;

    if u23 ~= "Preview" then
        u26 = nil;
    end;

    u15.PreviewIcon.Image = "";
    u15.PreviewName.Text = "Your UGC preview";
    u15.Status.Text = "Review your UGC before purchasing the slot";
    refreshButtons();
end);
workspace.ChildAdded:Connect(function(p81: userdata) -- Line: 607
    -- upvalues: BoardAdsConfig (copy), bindBoard (copy)
    if p81.Name == BoardAdsConfig.BoardName then
        bindBoard(p81);
    end;
end);
workspace.ChildRemoved:Connect(function(p82: userdata) -- Line: 612
    -- upvalues: u31 (ref), u4 (copy), u15 (copy), refreshButtons (copy)
    if p82 == u31 then
        u31 = nil;
        u4.Adornee = nil;
        u4.Enabled = false;
        u15.Gui.Enabled = false;
        refreshButtons();
    end;
end);
u13.AdsView.Visible = true;
u13.PurchaseView.Visible = false;
bindBoard(workspace:FindFirstChild(BoardAdsConfig.BoardName));
renderAds();
sendAction("Ready");
refreshButtons();

for i, v in ipairs(BoardAdsConfig.Slots) do
    if v.ProductId > 0 then
        local success, result = pcall(function() -- Line: 628
            -- upvalues: MarketplaceService (copy), v (copy)
            return MarketplaceService:GetProductInfoAsync(v.ProductId, Enum.InfoType.Product);
        end);

        if success and (typeof(result) == "table" and (typeof(result.PriceInRobux) == "number" and result.PriceInRobux >= 0)) then
            u17[i] = result.PriceInRobux;
        end;
    end;

    u18[i] = true;
    refreshButtons();
end;

while not u28 do
    task.wait(BoardAdsConfig.ReadyRetrySeconds);

    if not (u28 or u23) then
        sendAction("Ready");
        refreshButtons();
    end;
end;