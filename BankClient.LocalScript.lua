-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local StarterPlayerScripts = game:GetService("StarterPlayer"):WaitForChild("StarterPlayerScripts");
local LocalPlayer = Players.LocalPlayer;
local PlayerScripts = LocalPlayer:WaitForChild("PlayerScripts");
local PanelManager = require(StarterPlayerScripts:WaitForChild("PanelManager"));
local NotificationSystem = require(PlayerScripts:WaitForChild("NotificationSystem"));
local ShopButtonAnimation = require(PlayerScripts:WaitForChild("ShopButtonAnimation"));
local FormatNumber = require(ReplicatedStorage:WaitForChild("FormatNumber"));
local BankZoneCheck = require(ReplicatedStorage:WaitForChild("BankZoneCheck"));
local BankRequest = ReplicatedStorage:WaitForChild("BankRequest");
local InteractionBounds = workspace:WaitForChild("BankZone"):WaitForChild("InteractionBounds");
local script_Parent = script.Parent;
local Panel = script_Parent:WaitForChild("Panel");
local Panel2 = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("VIP"):WaitForChild("Panel");
local ReturnFromVIP = script_Parent:WaitForChild("ReturnFromVIP");
local Overview = Panel.Overview;
local Transfer = Panel.Transfer;
local Balance = Overview.BalanceSlot.Balance;
local Limits = Overview.LimitsSlot.Limits;
local Vip = Overview.VipSlot.Vip;
local Summary = Transfer.SummarySlot.Summary;
local u1 = {};
local v2 = "Preset" .. 1;
u1[1] = Transfer[v2 .. "Slot"][v2];
local v3 = "Preset" .. 2;
u1[2] = Transfer[v3 .. "Slot"][v3];
local v4 = "Preset" .. 3;
u1[3] = Transfer[v4 .. "Slot"][v4];
local v5 = "Preset" .. 4;
u1[4] = Transfer[v5 .. "Slot"][v5];
local Custom = Transfer.CustomSlot.Custom;
local AmountInput = Custom.AmountInput;
local All = Transfer.AllSlot.All;
local Deposit = Overview.DepositSlot.Deposit;
local Withdraw = Overview.WithdrawSlot.Withdraw;
local ConfirmDeposit = Transfer.ConfirmDepositSlot.ConfirmDeposit;
local ConfirmWithdraw = Transfer.ConfirmWithdrawSlot.ConfirmWithdraw;
local OptionStyles = script_Parent.Assets.OptionStyles;
local u6 = {
    BankBalance = "You don\'t have that many Gems in the bank.",
    DailyLimit = "That amount exceeds today\'s deposit allowance.",
    DepositSpace = "There isn\'t enough deposit space for that amount.",
    InvalidAmount = "Enter a whole number of Gems.",
    Loading = "Your bank is still loading.",
    Outside = "Step into the blue bank zone to use the bank.",
    RateLimited = "Give the bank a moment and try again.",
    Unavailable = "The bank is unavailable. Check your balance and try again.",
    WalletBalance = "You don\'t have that many Gems in your wallet."
};
local u7 = nil;
local u8 = 0;
local u9 = nil;
local u10 = nil;
local u11 = false;
local u12 = 0;
local u13 = false;
local u14 = false;
local u15 = (1 / 0);
local u16 = 0;
Panel.Visible = false;
Panel.UIScale.Scale = 0;

local function format(p17) -- Line: 71
    return string.format("%.0f", p17):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
end;

local function limitText(p18, p19) -- Line: 76
    return string.format("%.0f", p18):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " / " .. string.format("%.0f", p19):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " Gems";
end;

local function setEnabled(p20, p21) -- Line: 80
    p20.Interactable = p21;
    p20.Active = p21;
    p20.Selectable = p21;
end;

local function renderOverview() -- Line: 86
    -- upvalues: Overview (copy), u7 (ref), Balance (copy), u8 (ref), Limits (copy), Deposit (copy), Withdraw (copy), Vip (copy)
    Overview.LoadingSlot.Visible = u7 == nil;
    Balance.Amount.Text = not u7 and "—" or string.format("%.0f", u7.Balance):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " Gems";
    Balance.Rate.Text.Text = not u7 and "—" or u7.InterestPercent .. "% per day on deposits";
    Overview.TotalEarnedSlot.TotalEarned.Amount.Text = not u7 and "—" or string.format("%.0f", u7.TotalEarned):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " Gems";
    Overview.SinceLastCheckSlot.SinceLastCheck.Amount.Text = not u7 and "—" or "+" .. string.format("%.0f", u8):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " Gems";
    local DailyValue = Limits.DailyValue;
    local v22;

    if u7 then
        local DailyLimit = u7.DailyLimit;
        v22 = string.format("%.0f", u7.DailyLeft):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " / " .. string.format("%.0f", DailyLimit):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " Gems";
    else
        v22 = "—";
    end;

    DailyValue.Text = v22;
    local SpaceValue = Limits.SpaceValue;
    local v23;

    if u7 then
        local DepositLimit = u7.DepositLimit;
        v23 = string.format("%.0f", u7.DepositSpace):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " / " .. string.format("%.0f", DepositLimit):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " Gems";
    else
        v23 = "—";
    end;

    SpaceValue.Text = v23;
    local v24 = Deposit;
    local v25 = u7 ~= nil;
    v24.Interactable = v25;
    v24.Active = v25;
    v24.Selectable = v25;
    local v26 = Withdraw;
    local v27 = u7 ~= nil;
    v26.Interactable = v27;
    v26.Active = v27;
    v26.Selectable = v27;
    local v28;

    if u7 == nil then
        v28 = false;
    else
        v28 = u7.IsVIP;
    end;

    Vip.GetVipSlot.Visible = not v28;
    Vip.VipActive.Visible = v28;

    if u7 then
        Vip.Benefits.Text = u7.VipInterestPercent .. "% per day · " .. (u7.DoubleVipLimits and "Double deposit limits" or "VIP deposit limits");
    end;
end;

local function maxAmount() -- Line: 106
    -- upvalues: u9 (ref), u7 (ref)
    if u9 == "Deposit" then
        return math.min(u7.Wallet, u7.DailyLeft, u7.DepositSpace);
    end;

    return u7.Balance;
end;

local function presetAmount(p29) -- Line: 113
    -- upvalues: u9 (ref)
    return p29:GetAttribute(u9 .. "Amount");
end;

local function customAmount() -- Line: 117
    -- upvalues: AmountInput (copy)
    local v30 = AmountInput.Text:match("^%s*(.-)%s*$");

    if not v30 or #v30 > 24 then
        return nil;
    end;

    local v31 = v30:gsub(",", "");
    local v32 = tonumber(v31);

    if not (v32 and (v32 > 0 and (v32 <= 9007199254740991 and v32 % 1 == 0))) then
        return nil;
    end;

    if v30:match("^%d+$") or v30 == string.format("%.0f", v32):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") then
        return v32;
    end;

    return nil;
end;

local function selectedAmount() -- Line: 126
    -- upvalues: u10 (ref), Custom (copy), customAmount (copy), All (copy), u9 (ref), u7 (ref), presetAmount (copy)
    if u10 == Custom then
        return customAmount();
    end;

    if u10 == All then
        if u9 == "Deposit" then
            return math.min(u7.Wallet, u7.DailyLeft, u7.DepositSpace);
        end;

        return u7.Balance;
    end;

    if u10 then
        return presetAmount(u10);
    end;

    return nil;
end;

local function styleOption(p33, p34, p35) -- Line: 133
    -- upvalues: u10 (ref), OptionStyles (copy), ShopButtonAnimation (copy), Custom (copy), u13 (ref)
    local v36;

    if p34 then
        v36 = u10 == p33;
    else
        v36 = p34;
    end;

    local v37;

    if v36 then
        v37 = OptionStyles.Selected;
    elseif p34 then
        v37 = OptionStyles.Normal;
    else
        v37 = OptionStyles.Unavailable;
    end;

    ShopButtonAnimation.SetPalette(p33, Color3.new(1, 1, 1), v37.Fill.Color);
    p33.Title.TextColor3 = v37:GetAttribute("TitleColor");
    p33.Detail.TextColor3 = v37:GetAttribute("DetailColor");
    local v38;

    if p34 then
        v38 = not v36;
    else
        v38 = p34;
    end;

    p33.Title.TextOutline.Enabled = v38;
    p33.Title.SelectedOutline.Enabled = v36;
    p33.NormalRim.Enabled = not v36;
    p33.NormalRim.Transparency = p34 and 0 or 0.57;
    p33.SelectedRim.Enabled = v36;
    p33.SelectedBadge.Visible = v36;
    p33.Title.Position = UDim2.fromScale(0.065, (p35 or p33 == Custom) and 0.12 or 0.25);
    p33.Detail.Text = p35 or "";
    p33.Detail.Visible = p35 ~= nil;

    if p34 then
        p34 = not u13;
    end;

    p33.Interactable = p34;
    p33.Active = p34;
    p33.Selectable = p34;
end;

local function renderTransfer() -- Line: 151
    -- upvalues: u9 (ref), u7 (ref), Summary (copy), u1 (copy), FormatNumber (copy), styleOption (copy), u10 (ref), Custom (copy), AmountInput (copy), u13 (ref), All (copy), customAmount (copy), ConfirmDeposit (copy), ConfirmWithdraw (copy), Transfer (copy)
    if not (u9 and u7) then
        return;
    end;

    local v39 = u9 == "Deposit";
    local v40;

    if u9 == "Deposit" then
        v40 = math.min(u7.Wallet, u7.DailyLeft, u7.DepositSpace);
    else
        v40 = u7.Balance;
    end;

    local v41;

    if v39 then
        v41 = u7.Wallet;
    else
        v41 = u7.Balance;
    end;

    Summary.MainBalance.Text = string.format("%.0f", v41):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " Gems";
    local DailyLimit = u7.DailyLimit;
    Summary.DepositInfo.DailyValue.Text = string.format("%.0f", u7.DailyLeft):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " / " .. string.format("%.0f", DailyLimit):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " Gems";
    local DepositLimit = u7.DepositLimit;
    Summary.DepositInfo.SpaceValue.Text = string.format("%.0f", u7.DepositSpace):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " / " .. string.format("%.0f", DepositLimit):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " Gems";
    Summary.WithdrawInfo.Amount.Text = string.format("%.0f", u7.Wallet):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " Gems";

    for _, v in u1 do
        local Attribute = v:GetAttribute(u9 .. "Amount");
        local v42 = Attribute <= v40;
        local v43;

        if v39 then
            v43 = math.min(u7.DailyLeft, u7.DepositSpace) < Attribute;
        else
            v43 = v39;
        end;

        v.Title.Text = FormatNumber(Attribute);
        styleOption(v, v42, not v42 and (v43 and "Over limit" or "Not enough Gems") or nil);
    end;

    local v44 = u10 == Custom;
    styleOption(Custom, v40 > 0, not v44 and "Enter an amount" or nil);
    AmountInput.Visible = v44;
    AmountInput.TextEditable = not u13;
    styleOption(All, v40 > 0, (v39 and "Up to " or "") .. string.format("%.0f", v40):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " Gems");
    local v45;

    if u10 == Custom then
        v45 = customAmount();
    elseif u10 == All then
        if u9 == "Deposit" then
            v45 = math.min(u7.Wallet, u7.DailyLeft, u7.DepositSpace);
        else
            v45 = u7.Balance;
        end;
    elseif u10 then
        v45 = u10:GetAttribute(u9 .. "Amount");
    else
        v45 = nil;
    end;

    local v46;

    if v45 == nil or v45 <= 0 then
        v46 = false;
    else
        v46 = v45 <= v40;
    end;

    local v47;

    if v39 then
        v47 = ConfirmDeposit;
    else
        v47 = ConfirmWithdraw;
    end;

    v47.Title.Text = u13 and "Working…" or (not v46 and "Choose an amount" or u9 .. " " .. string.format("%.0f", v45):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " Gems");
    local v48;

    if v46 then
        v48 = not u13;
    else
        v48 = v46;
    end;

    v47.Interactable = v48;
    v47.Active = v48;
    v47.Selectable = v48;
    v47.OuterEdge.Transparency = v46 and 0 or 0.38;

    if v40 <= 0 then
        Transfer.Status.Text = v39 and "No Gems available to deposit" or "No Gems available to withdraw";

        return;
    end;

    if v44 and (AmountInput.Text ~= "" and not v46) then
        Transfer.Status.Text = not v45 and "Enter a whole number of Gems." or "Maximum is " .. string.format("%.0f", v40):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " Gems";

        return;
    end;

    Transfer.Status.Text = "";
end;

local function showPage(p49) -- Line: 191
    -- upvalues: AmountInput (copy), u9 (ref), u10 (ref), Overview (copy), Transfer (copy), Panel (copy), Summary (copy), ConfirmDeposit (copy), ConfirmWithdraw (copy), renderOverview (copy), renderTransfer (copy)
    if AmountInput:IsFocused() then
        AmountInput:ReleaseFocus();
    end;

    u9 = p49;
    u10 = nil;
    AmountInput.Text = "";
    AmountInput.Visible = false;
    local v50 = u9 == "Deposit";
    Overview.Visible = u9 == nil;
    Transfer.Visible = u9 ~= nil;
    Panel.BackSlot.Visible = u9 ~= nil;
    Transfer.DepositHeading.Visible = v50;
    Transfer.WithdrawHeading.Visible = not v50;
    Summary.WalletCaption.Visible = v50;
    Summary.BankCaption.Visible = not v50;
    Summary.DepositInfo.Visible = v50;
    Summary.WithdrawInfo.Visible = not v50;
    ConfirmDeposit.Parent.Visible = v50;
    ConfirmWithdraw.Parent.Visible = not v50;
    renderOverview();
    renderTransfer();
end;

local function invoke(p51, p52) -- Line: 213
    -- upvalues: u14 (ref), BankRequest (copy)
    if u14 then
        return nil, "RateLimited";
    end;

    u14 = true;
    local v53, v54, v55 = pcall(BankRequest.InvokeServer, BankRequest, p51, p52);
    u14 = false;

    if v53 then
        return v54, v55;
    end;

    return nil, "Unavailable";
end;

local function stillOpen(p56) -- Line: 222
    -- upvalues: u12 (ref), u11 (ref), PanelManager (copy), Panel (copy)
    local v57;

    if p56 == u12 then
        v57 = u11 and PanelManager:IsPanelOpen(Panel);
    else
        v57 = false;
    end;

    return v57;
end;

local function applySnapshot(p58) -- Line: 226
    -- upvalues: u7 (ref), renderOverview (copy), renderTransfer (copy)
    u7 = p58;
    renderOverview();
    renderTransfer();
end;

local function openBank() -- Line: 232
    -- upvalues: u12 (ref), u7 (ref), u8 (ref), Overview (copy), showPage (copy), PanelManager (copy), Panel (copy), u11 (ref), u14 (ref), BankRequest (copy), renderOverview (copy), renderTransfer (copy)
    u12 = u12 + 1;
    local v59 = u12;
    u7 = nil;
    u8 = 0;
    Overview.LoadingSlot.Loading.Message.Text = "Loading your bank…";
    showPage(nil);
    PanelManager:OpenPanel(Panel);

    for i = 1, 20 do
        local v60;

        if v59 == u12 then
            v60 = u11 and PanelManager:IsPanelOpen(Panel);
        else
            v60 = false;
        end;

        if not v60 then
            return;
        end;

        local v61, v62;

        if u14 then
            v61 = nil;
            v62 = "RateLimited";
        else
            u14 = true;
            local v63;
            v63, v61, v62 = pcall(BankRequest.InvokeServer, BankRequest, "Open", nil);
            u14 = false;

            if not v63 then
                v61 = nil;
                v62 = "Unavailable";
            end;
        end;

        local v64;

        if v59 == u12 then
            v64 = u11 and PanelManager:IsPanelOpen(Panel);
        else
            v64 = false;
        end;

        if not v64 then
            return;
        end;

        if v61 then
            u8 = v61.SinceLastCheck;
            u7 = v61;
            renderOverview();
            renderTransfer();

            return;
        end;

        if v62 ~= "Loading" and (v62 ~= "RateLimited" and v62 ~= "Outside") then
            break;
        end;

        local v65;

        if i < 20 then
            task.wait(0.45);
            v65 = i;
        else
            v65 = i;
        end;
    end;

    Overview.LoadingSlot.Loading.Message.Text = "Step out and back in to try again.";
end;

local function choose(p66) -- Line: 262
    -- upvalues: u10 (ref), Custom (copy), AmountInput (copy), renderTransfer (copy)
    u10 = p66;

    if p66 ~= Custom and AmountInput:IsFocused() then
        AmountInput:ReleaseFocus();
    end;

    renderTransfer();

    if p66 == Custom then
        AmountInput:CaptureFocus();
    end;
end;

local function submit() -- Line: 269
    -- upvalues: u10 (ref), Custom (copy), customAmount (copy), All (copy), u9 (ref), u7 (ref), u13 (ref), u12 (ref), u11 (ref), PanelManager (copy), Panel (copy), AmountInput (copy), renderTransfer (copy), u14 (ref), BankRequest (copy), NotificationSystem (copy), u6 (copy), renderOverview (copy)
    local v67;

    if u10 == Custom then
        v67 = customAmount();
    elseif u10 == All then
        if u9 == "Deposit" then
            v67 = math.min(u7.Wallet, u7.DailyLeft, u7.DepositSpace);
        else
            v67 = u7.Balance;
        end;
    elseif u10 then
        v67 = u10:GetAttribute(u9 .. "Amount");
    else
        v67 = nil;
    end;

    if not u13 then
        local v68;

        if u12 == u12 then
            v68 = u11 and PanelManager:IsPanelOpen(Panel);
        else
            v68 = false;
        end;

        if v68 and (u9 and (v67 and v67 > 0)) then
            local v69;

            if u9 == "Deposit" then
                v69 = math.min(u7.Wallet, u7.DailyLeft, u7.DepositSpace);
            else
                v69 = u7.Balance;
            end;

            if v69 >= v67 then
                local v70 = u9;
                u13 = true;

                if AmountInput:IsFocused() then
                    AmountInput:ReleaseFocus();
                end;

                renderTransfer();
                local v71, v72;

                if u14 then
                    v71 = nil;
                    v72 = "RateLimited";
                else
                    u14 = true;
                    local v73;
                    v73, v71, v72 = pcall(BankRequest.InvokeServer, BankRequest, v70, v67);
                    u14 = false;

                    if not v73 then
                        v71 = nil;
                        v72 = "Unavailable";
                    end;
                end;

                u13 = false;

                if v71 and not v72 then
                    NotificationSystem:SendNotification((v70 == "Deposit" and "Deposited" or "Withdrew") .. " " .. string.format("%.0f", v67):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " Gems.", 3);
                end;

                local v74;

                if u12 == u12 then
                    v74 = u11 and PanelManager:IsPanelOpen(Panel);
                else
                    v74 = false;
                end;

                if not v74 then
                    return;
                end;

                if v71 then
                    u7 = v71;

                    if not v72 then
                        u10 = nil;
                        AmountInput.Text = "";
                    end;
                end;

                if v72 then
                    NotificationSystem:SendNotification(u6[v72] or "The bank is unavailable. Check your balance and try again.", 3);
                end;

                renderOverview();
                renderTransfer();
            end;
        end;
    end;
end;

local function bind(p75, p76) -- Line: 297
    -- upvalues: ShopButtonAnimation (copy)
    ShopButtonAnimation.Bind(p75, {
        Center = true,
        HoverBrightness = 0.22,
        OnActivate = p76
    });
end;

ShopButtonAnimation.Bind(Panel.CloseSlot.Close, {
    Center = true,
    HoverBrightness = 0.22,

    OnActivate = function() -- Line: 256, Name: closeBank
        -- upvalues: u12 (ref), AmountInput (copy), PanelManager (copy), Panel (copy)
        u12 = u12 + 1;

        if AmountInput:IsFocused() then
            AmountInput:ReleaseFocus();
        end;

        if PanelManager:IsPanelOpen(Panel) then
            PanelManager:CloseCurrentPanel();
        end;
    end
});
ShopButtonAnimation.Bind(Panel.BackSlot.Back, {
    Center = true,
    HoverBrightness = 0.22,

    OnActivate = function() -- Line: 302
        -- upvalues: showPage (copy)
        showPage(nil);
    end
});
ShopButtonAnimation.Bind(Deposit, {
    Center = true,
    HoverBrightness = 0.22,

    OnActivate = function() -- Line: 303
        -- upvalues: showPage (copy)
        showPage("Deposit");
    end
});
ShopButtonAnimation.Bind(Withdraw, {
    Center = true,
    HoverBrightness = 0.22,

    OnActivate = function() -- Line: 304
        -- upvalues: showPage (copy)
        showPage("Withdraw");
    end
});
ShopButtonAnimation.Bind(ConfirmDeposit, {
    Center = true,
    HoverBrightness = 0.22,
    OnActivate = submit
});
ShopButtonAnimation.Bind(ConfirmWithdraw, {
    Center = true,
    HoverBrightness = 0.22,
    OnActivate = submit
});
ShopButtonAnimation.Bind(Vip.GetVipSlot.GetVip, {
    Center = true,
    HoverBrightness = 0.22,

    OnActivate = function() -- Line: 307
        -- upvalues: u12 (ref), u11 (ref), PanelManager (copy), Panel (copy), Panel2 (copy)
        local v77;

        if u12 == u12 then
            v77 = u11 and PanelManager:IsPanelOpen(Panel);
        else
            v77 = false;
        end;

        if not v77 then
            return;
        end;

        Panel2:SetAttribute("FromBank", true);
        PanelManager:OpenPanel(Panel2);
    end
});
ReturnFromVIP.Event:Connect(function() -- Line: 312
    -- upvalues: PanelManager (copy), Panel2 (copy), u11 (ref), openBank (copy)
    if not PanelManager:IsPanelOpen(Panel2) then
        return;
    end;

    if u11 then
        openBank();

        return;
    end;

    PanelManager:CloseCurrentPanel();
end);
LocalPlayer:GetAttributeChangedSignal("VIPActive"):Connect(function() -- Line: 316
    -- upvalues: u16 (ref), u15 (ref)
    u16 = u16 + 1;
    u15 = 0;
end);

for _, v in u1 do
    ShopButtonAnimation.Bind(v, {
        Center = true,
        HoverBrightness = 0.22,

        OnActivate = function() -- Line: 321
            -- upvalues: v (copy), u10 (ref), Custom (copy), AmountInput (copy), renderTransfer (copy)
            local v78 = v;
            u10 = v78;

            if v78 ~= Custom and AmountInput:IsFocused() then
                AmountInput:ReleaseFocus();
            end;

            renderTransfer();

            if v78 == Custom then
                AmountInput:CaptureFocus();
            end;
        end
    });
end;

ShopButtonAnimation.Bind(Custom, {
    Center = true,
    HoverBrightness = 0.22,

    OnActivate = function() -- Line: 323
        -- upvalues: Custom (copy), u10 (ref), AmountInput (copy), renderTransfer (copy)
        local v79 = Custom;
        u10 = v79;

        if v79 ~= Custom and AmountInput:IsFocused() then
            AmountInput:ReleaseFocus();
        end;

        renderTransfer();

        if v79 == Custom then
            AmountInput:CaptureFocus();
        end;
    end
});
ShopButtonAnimation.Bind(All, {
    Center = true,
    HoverBrightness = 0.22,

    OnActivate = function() -- Line: 324
        -- upvalues: All (copy), u10 (ref), Custom (copy), AmountInput (copy), renderTransfer (copy)
        local v80 = All;
        u10 = v80;

        if v80 ~= Custom and AmountInput:IsFocused() then
            AmountInput:ReleaseFocus();
        end;

        renderTransfer();

        if v80 == Custom then
            AmountInput:CaptureFocus();
        end;
    end
});
AmountInput:GetPropertyChangedSignal("Text"):Connect(renderTransfer);
Panel:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 326
    -- upvalues: Panel (copy), AmountInput (copy)
    if not Panel.Visible and AmountInput:IsFocused() then
        AmountInput:ReleaseFocus();
    end;
end);
LocalPlayer:WaitForChild("leaderstats"):WaitForChild("Gems").Changed:Connect(function() -- Line: 331
    -- upvalues: u16 (ref), u15 (ref)
    u16 = u16 + 1;
    local v81 = os.clock() + 0.8;
    u15 = math.min(u15, v81);
end);
local u82 = 0;
RunService.Heartbeat:Connect(function(p83) -- Line: 337
    -- upvalues: u82 (ref), BankZoneCheck (copy), LocalPlayer (copy), InteractionBounds (copy), u11 (ref), openBank (copy), u12 (ref), AmountInput (copy), PanelManager (copy), Panel (copy), u7 (ref), u13 (ref), u14 (ref), u15 (ref), u16 (ref), BankRequest (copy), renderOverview (copy), renderTransfer (copy)
    u82 = u82 + p83;

    if u82 < 0.12 then
        return;
    end;

    u82 = 0;
    local v84 = BankZoneCheck(LocalPlayer.Character, InteractionBounds);

    if v84 == u11 then
        local v85 = u12;

        if u7 then
            local v86;

            if v85 == u12 then
                v86 = u11 and PanelManager:IsPanelOpen(Panel);
            else
                v86 = false;
            end;

            if v86 and not (u13 or u14) then
                local os_clock_ret = os.clock();

                if workspace:GetServerTimeNow() >= u7.NextDepositDay and u15 == (1 / 0) then
                    u15 = os_clock_ret;
                end;

                if os_clock_ret < u15 then
                    return;
                end;

                local v87 = u16;
                u15 = os_clock_ret + 0.8;
                local v88;

                if u14 then
                    v88 = nil;
                else
                    u14 = true;
                    local v89, v90;
                    v89, v88, v90 = pcall(BankRequest.InvokeServer, BankRequest, "Read", nil);
                    u14 = false;

                    if not v89 then
                        v88 = nil;
                    end;
                end;

                if v88 then
                    local v91;

                    if v85 == u12 then
                        v91 = u11 and PanelManager:IsPanelOpen(Panel);
                    else
                        v91 = false;
                    end;

                    if v91 then
                        if v88.IsVIP ~= (LocalPlayer:GetAttribute("VIPActive") == true) then
                            u15 = 0;

                            return;
                        end;

                        if u16 == v87 then
                            u15 = (1 / 0);
                        end;

                        u7 = v88;
                        renderOverview();
                        renderTransfer();
                    end;
                end;

                return;
            end;
        end;

        return;
    end;

    u11 = v84;

    if v84 then
        openBank();

        return;
    end;

    u12 = u12 + 1;

    if AmountInput:IsFocused() then
        AmountInput:ReleaseFocus();
    end;

    if PanelManager:IsPanelOpen(Panel) then
        PanelManager:CloseCurrentPanel();
    end;
end);