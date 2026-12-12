-- Decompiled with Potassium's decompiler.

local MarketplaceService = game:GetService("MarketplaceService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local StarterPlayerScripts = game:GetService("StarterPlayer"):WaitForChild("StarterPlayerScripts");
local PanelManager = require(StarterPlayerScripts:WaitForChild("PanelManager"));
local NotificationSystem = require(StarterPlayerScripts:WaitForChild("NotificationSystem"));
local ShopUIController = require(StarterPlayerScripts:WaitForChild("ShopUIController"));
local RobuxLimitedListing = require(ReplicatedStorage:WaitForChild("RobuxLimitedListing"));
local ViceCityDominusPurchase = require(StarterPlayerScripts:WaitForChild("ViceCityDominusPurchase"));
local ViceCityDominus = require(ReplicatedStorage:WaitForChild("ShopCatalogConfig")).ViceCityDominus;
local utf8_char_ret = utf8.char(57346);
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local script_Parent = script.Parent;
local Panel = script_Parent:WaitForChild("Panel");
local Backdrop = script_Parent:WaitForChild("Backdrop");
local ViceCityDominusSlot = PlayerGui:WaitForChild("Sidebar"):WaitForChild("Frame"):WaitForChild("GemShopSlot"):WaitForChild("ViceCityDominusSlot");
local ViceCityDominus2 = ViceCityDominusSlot:WaitForChild("ViceCityDominus");
local Buy = Panel.BuySlot.Buy;
local Close = Panel.CloseSlot.Close;
local Count = Panel.Stock.Count;
local u1 = RunService:IsStudio();
local u2 = false;
local u3 = nil;
Panel.Bonus.Visible = u1 or ViceCityDominus.PurchaseBonusEnabled;

local function render() -- Line: 33
    -- upvalues: u3 (ref), ViceCityDominusSlot (copy), u1 (copy), ViceCityDominus (copy), Count (copy), Buy (copy), utf8_char_ret (copy), PanelManager (copy), Panel (copy)
    local v4;

    if u3 == nil then
        v4 = false;
    else
        v4 = u3.Available == true;
    end;

    ViceCityDominusSlot.Visible = u1 or v4;

    if ViceCityDominusSlot.Visible then
        local v5 = v4 and u3.Remaining or ViceCityDominus.StudioStock;
        local v6;

        if v4 then
            v6 = u3.Total;
        else
            v6 = ViceCityDominus.StudioStock;
        end;

        local v7 = v4 and u3.Price or ViceCityDominus.StudioPrice;
        local v8;

        if v6 then
            v8 = string.format("%d / %d", v5, v6);
        else
            v8 = tostring(v5);
        end;

        Count.Text = v8;
        Buy.Price.Text = tostring(v7) .. utf8_char_ret;
    elseif PanelManager:IsPanelOpen(Panel) then
        PanelManager:CloseCurrentPanel();
    end;

    Buy.Interactable = ViceCityDominusSlot.Visible;
end;

local function refresh() -- Line: 48
    -- upvalues: u2 (ref), u3 (ref), RobuxLimitedListing (copy), ViceCityDominus (copy), render (copy)
    if u2 then
        return false;
    end;

    u2 = true;
    u3 = RobuxLimitedListing.Fetch(ViceCityDominus.AssetId);
    u2 = false;
    render();

    return true;
end;

local function buyAsset() -- Line: 57
    -- upvalues: PanelManager (copy), Panel (copy), ViceCityDominusPurchase (copy), u2 (ref), u3 (ref), RobuxLimitedListing (copy), ViceCityDominus (copy), render (copy), ViceCityDominusSlot (copy), NotificationSystem (copy)
    if not PanelManager:IsPanelOpen(Panel) or ViceCityDominusPurchase.IsPromptOpen() then
        return;
    end;

    local v9;

    if u2 then
        v9 = false;
    else
        u2 = true;
        u3 = RobuxLimitedListing.Fetch(ViceCityDominus.AssetId);
        u2 = false;
        render();
        v9 = true;
    end;

    if not (v9 and (ViceCityDominusSlot.Visible and PanelManager:IsPanelOpen(Panel))) then
        return;
    end;

    if ViceCityDominusPurchase.Prompt() == false then
        NotificationSystem:SendNotification("The purchase prompt couldn’t open. Please try again.", 4);
    end;
end;

for _, v in { ViceCityDominus2, Close, Buy } do
    ShopUIController.BindButton(v);
end;

local ButtonGloss = PlayerGui:WaitForChild("Shop"):WaitForChild("ButtonGloss");
ShopUIController.BindPurchaseGloss(Panel, Buy, PanelManager, ButtonGloss);
Panel:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 72
    -- upvalues: Backdrop (copy), Panel (copy)
    Backdrop.Visible = Panel.Visible;
end);
ViceCityDominus2.Activated:Connect(function() -- Line: 76
    -- upvalues: ViceCityDominusSlot (copy), PanelManager (copy), Panel (copy)
    if ViceCityDominusSlot.Visible then
        PanelManager:OpenPanel(Panel);
    end;
end);
Close.Activated:Connect(function() -- Line: 80
    -- upvalues: PanelManager (copy), Panel (copy)
    if PanelManager:IsPanelOpen(Panel) then
        PanelManager:CloseCurrentPanel();
    end;
end);
Buy.Activated:Connect(buyAsset);
MarketplaceService.PromptPurchaseFinished:Connect(function(p10, p11, p12) -- Line: 86
    -- upvalues: LocalPlayer (copy), ViceCityDominus (copy), u2 (ref), u3 (ref), RobuxLimitedListing (copy), render (copy)
    if p10 == LocalPlayer and (p11 == ViceCityDominus.AssetId and p12) then
        if u2 then
            return;
        end;

        u2 = true;
        u3 = RobuxLimitedListing.Fetch(ViceCityDominus.AssetId);
        u2 = false;
        render();
    end;
end);
render();

while script:IsDescendantOf(game) do
    if not u2 then
        u2 = true;
        u3 = RobuxLimitedListing.Fetch(ViceCityDominus.AssetId);
        u2 = false;
        render();
    end;

    task.wait(30);
end;