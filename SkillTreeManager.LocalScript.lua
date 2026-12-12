-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local MarketplaceService = game:GetService("MarketplaceService");
local Players = game:GetService("Players");
local PolicyService = game:GetService("PolicyService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local StarterPlayer = game:GetService("StarterPlayer");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local StarterPlayerScripts = StarterPlayer:WaitForChild("StarterPlayerScripts");
local ShopButtonAnimation = require(StarterPlayerScripts:WaitForChild("ShopButtonAnimation"));
local NotificationSystem = require(StarterPlayerScripts:WaitForChild("NotificationSystem"));
local PanelManager = require(StarterPlayerScripts:WaitForChild("PanelManager"));
local FormatNumber = require(ReplicatedStorage:WaitForChild("FormatNumber"));
local PurchaseIds = require(ReplicatedStorage:WaitForChild("PurchaseIds"));
local SkillPrices = require(ReplicatedStorage:WaitForChild("SkillPrices"));
local Icon = require(ReplicatedStorage:WaitForChild("Icon"));
local GetSkillTreeData = ReplicatedStorage:WaitForChild("GetSkillTreeData");
local UpgradeSkill = ReplicatedStorage:WaitForChild("UpgradeSkill");
local ResetSkillTree = ReplicatedStorage:WaitForChild("ResetSkillTree");
local OnSkillPointReceived = ReplicatedStorage:WaitForChild("OnSkillPointReceived");
local OnSkillUpgraded = ReplicatedStorage:WaitForChild("OnSkillUpgraded");
local SkillUpgradeAvailabilityChanged = ReplicatedStorage:WaitForChild("SkillUpgradeAvailabilityChanged");
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local SkillTreeButton = PlayerGui:WaitForChild("SpinUI"):WaitForChild("RollButton"):WaitForChild("SkillTreeButton");
local TextLabel = PlayerGui:WaitForChild("GemCounter"):WaitForChild("SkillPointCounter"):WaitForChild("TextLabel");
local leaderstats = LocalPlayer:WaitForChild("leaderstats");
local SkillPoints = leaderstats:WaitForChild("SkillPoints");
local Gems = leaderstats:WaitForChild("Gems");
local script_Parent = script.Parent;
local Frame = script_Parent:WaitForChild("Frame");
local ResetModal = script_Parent:WaitForChild("ResetModal");
local Header = Frame.Header;
local Picker = Frame.Content.Picker;
local Details = Frame.Content.Details;
local SkillHeader = Details.SkillHeader;
local Benefit = Details.Benefit;
local Costs = Details.Costs;
local Dialog = ResetModal.Dialog;
local Notice = Dialog.Content.Notice;
local TextButton = Details.Robux.TextButton;
local TextButton2 = Details.Upgrade.TextButton;
local Label = TextButton2.Label;
local Text = Label.Text;
local utf8_char_ret = utf8.char(57346);
local u1 = {
    RollSpeed = {
        effect = "Roll %g%% faster",
        speed = true,
        productId = PurchaseIds["Upgrade Roll Speed"]
    },
    RollLuck = {
        effect = "+%g%% base roll luck",
        productId = PurchaseIds["Upgrade Roll Luck"]
    },
    GemIncome = {
        effect = "+%g%% base Gems",
        productId = PurchaseIds["Upgrade Gem Income"]
    },
    IncomeSpeed = {
        effect = "Earn Gems %g%% faster",
        speed = true,
        productId = PurchaseIds["Upgrade Income Speed"]
    }
};
local u2 = {};
local u3 = false;
local u4 = nil;
local u5 = "RollSpeed";
local u6 = {};
local u7 = false;
local u8 = 0;
local u9 = false;
local u10 = nil;
local u11 = false;

for i in u1 do
    u2[i] = Picker.Cards[i].TextButton.ImportantBadge;
end;

local AttentionPulse = SkillTreeButton.TextButton.AttentionPulse;
local TweenInfo_new_ret = TweenInfo.new(1.25, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true);
local u12 = {};
local u13 = false;
local u14 = {};
local u15 = nil;

for _, descendant in script_Parent:GetDescendants() do
    local v16 = descendant;
    local v17 = {};

    for _, v in { "Position", "Size", "AspectRatio" } do
        local Attribute = v16:GetAttribute("Compact" .. v);

        if Attribute ~= nil then
            v17[v] = {
                Landscape = v16[v],
                Compact = Attribute
            };
        end;
    end;

    if next(v17) then
        u12[v16] = v17;
    end;
end;

local u18 = nil;

local function updateLayout() -- Line: 92
    -- upvalues: script_Parent (copy), u18 (ref), u12 (copy)
    local AbsoluteSize = script_Parent.AbsoluteSize;

    if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
        return;
    end;

    local v19 = AbsoluteSize.Y < 420;

    if v19 == u18 then
        return;
    end;

    u18 = v19;

    for i, v in u12 do
        local v20 = i;

        for i2, v2 in v do
            local v21;

            if v19 then
                v21 = v2.Compact;
            else
                v21 = v2.Landscape;
            end;

            v20[i2] = v21;
        end;
    end;
end;

script_Parent:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateLayout);
updateLayout();

local function updateAttentionPulse() -- Line: 107
    -- upvalues: u14 (copy), PanelManager (copy), u15 (ref), AttentionPulse (copy), TweenService (copy), TweenInfo_new_ret (copy)
    local v22;

    if next(u14) == nil then
        v22 = false;
    else
        v22 = not PanelManager.isOnePanelOpen;
    end;

    if not v22 or u15 then
        if not v22 and u15 then
            u15:Cancel();
            u15 = nil;
            AttentionPulse.BackgroundTransparency = 1;
            AttentionPulse.Visible = false;
        end;

        return;
    end;

    AttentionPulse.Visible = true;
    u15 = TweenService:Create(AttentionPulse, TweenInfo_new_ret, {
        BackgroundTransparency = 0.69
    });
    u15:Play();
end;

local function updateAvailability(p23, p24) -- Line: 121
    -- upvalues: u2 (copy), u14 (copy), NotificationSystem (copy), updateAttentionPulse (copy)
    local v25 = 0;

    for i, v in u2 do
        local v26 = p23[i];
        v.Visible = v26 ~= nil;

        if v26 then
            v25 = v25 + 1;
        end;

        if u14[i] ~= v26 then
            u14[i] = nil;
        end;
    end;

    if p24 and next(p24) then
        for i, v in p24 do
            u14[i] = v;
        end;

        NotificationSystem:SendNotification(v25 == 1 and "You can afford a new skill upgrade!" or "You can afford new skill upgrades!", 3);
    end;

    updateAttentionPulse();
end;

SkillUpgradeAvailabilityChanged.OnClientEvent:Connect(function(p27, p28) -- Line: 141
    -- upvalues: u13 (ref), updateAvailability (copy)
    u13 = true;
    updateAvailability(p27, p28);
end);
PanelManager.PanelStateChanged:Connect(updateAttentionPulse);

local function skillPointsText(p29) -- Line: 147
    -- upvalues: FormatNumber (copy)
    return FormatNumber(p29) .. (p29 == 1 and " Skill Point" or " Skill Points");
end;

local function gemsText(p30) -- Line: 151
    -- upvalues: FormatNumber (copy)
    return FormatNumber(p30) .. (p30 == 1 and " Gem" or " Gems");
end;

local function updateBalances() -- Line: 155
    -- upvalues: Header (copy), SkillPoints (copy), FormatNumber (copy), Gems (copy), TextLabel (copy)
    local Value = SkillPoints.Value;
    Header.SkillPoints.Amount.Text = FormatNumber(Value) .. (Value == 1 and " Skill Point" or " Skill Points");
    local Value2 = Gems.Value;
    Header.Gems.Amount.Text = FormatNumber(Value2) .. (Value2 == 1 and " Gem" or " Gems");
    TextLabel.Text = tostring(SkillPoints.Value);
end;

SkillPoints:GetPropertyChangedSignal("Value"):Connect(updateBalances);
Gems:GetPropertyChangedSignal("Value"):Connect(updateBalances);
local Value = SkillPoints.Value;
Header.SkillPoints.Amount.Text = FormatNumber(Value) .. (Value == 1 and " Skill Point" or " Skill Points");
local Value2 = Gems.Value;
Header.Gems.Amount.Text = FormatNumber(Value2) .. (Value2 == 1 and " Gem" or " Gems");
TextLabel.Text = tostring(SkillPoints.Value);

local function renderRobux() -- Line: 164
    -- upvalues: u4 (ref), u5 (ref), u6 (copy), SkillPrices (copy), Details (copy), TextButton (copy), u3 (ref), ResetModal (copy), utf8_char_ret (copy)
    local v31 = u4 and u4[u5];
    local v32 = u6[u5];

    if v31 then
        v31 = SkillPrices[u5][v31.currentlevel + 1] ~= nil;
    end;

    local v33;

    if v31 == true then
        local v34;

        if v32 then
            v34 = v32.restricted;
        else
            v34 = v32;
        end;

        v33 = not v34;
    else
        v33 = false;
    end;

    Details.Robux.Visible = v33;
    local v35 = not (u3 or ResetModal.Visible);

    if v35 then
        if v32 == nil then
            v35 = false;
        else
            v35 = v32.amount ~= nil;
        end;
    end;

    TextButton.Interactable = v35;

    if v32 and v32.amount then
        TextButton.Label.Text = ("Use %s %s"):format(v32.amount, utf8_char_ret);

        return;
    end;

    if v32 and not v32.loading then
        TextButton.Label.Text = "Robux unavailable";

        return;
    end;

    TextButton.Label.Text = "Loading price…";
end;

local function requestPrice(u36) -- Line: 179
    -- upvalues: u6 (copy), PolicyService (copy), LocalPlayer (copy), MarketplaceService (copy), u1 (copy), u5 (ref), renderRobux (copy)
    local v37 = u6[u36];

    if v37 and (v37.loading or os.clock() < v37.retryAt) then
        return;
    end;

    local u38 = {
        loading = true
    };
    u6[u36] = u38;
    task.defer(function() -- Line: 185
        -- upvalues: u36 (copy), PolicyService (ref), LocalPlayer (ref), u38 (ref), MarketplaceService (ref), u1 (ref), u5 (ref), renderRobux (ref)
        local v39;

        if u36 == "RollLuck" then
            local success, result = pcall(PolicyService.GetPolicyInfoForPlayerAsync, PolicyService, LocalPlayer);

            if success then
                if type(result) == "table" then
                    v39 = result.ArePaidRandomItemsRestricted == false;
                else
                    v39 = false;
                end;
            else
                v39 = success;
            end;

            if success then
                if type(result) == "table" then
                    success = result.ArePaidRandomItemsRestricted == true;
                else
                    success = false;
                end;
            end;

            u38.restricted = success;
        else
            v39 = true;
        end;

        if v39 then
            local success, result = pcall(MarketplaceService.GetProductInfoAsync, MarketplaceService, u1[u36].productId, Enum.InfoType.Product);

            if success then
                if type(result) == "table" then
                    success = result.PriceInRobux;
                else
                    success = false;
                end;
            end;

            if type(success) == "number" and (success > 0 and success < (1 / 0)) then
                u38.amount = success;
            end;
        end;

        u38.loading = false;
        u38.retryAt = os.clock() + ((u38.amount or u38.restricted) and 120 or 5);

        if u5 == u36 then
            renderRobux();
        end;
    end);
end;

local function canFinishTutorial() -- Line: 207
    -- upvalues: LocalPlayer (copy)
    local v40;

    if LocalPlayer:GetAttribute("TutorialCompleted") == false then
        v40 = LocalPlayer:GetAttribute("TutorialSkillsMaxed") == true;
    else
        v40 = false;
    end;

    return v40;
end;

local function render() -- Line: 211
    -- upvalues: Picker (copy), u5 (ref), u4 (ref), SkillPrices (copy), SkillHeader (copy), Benefit (copy), u1 (copy), Details (copy), Costs (copy), LocalPlayer (copy), Label (copy), Text (copy), TextButton2 (copy), u3 (ref), ResetModal (copy), Notice (copy), u8 (ref), FormatNumber (copy), u7 (ref), Dialog (copy), u9 (ref), requestPrice (copy), renderRobux (copy)
    local TextButton3 = Picker.Cards[u5].TextButton;
    local v41 = u4 and u4[u5];
    local v42 = #SkillPrices[u5];
    local v43;

    if v41 then
        v43 = math.clamp(v41.currentlevel, 0, v42);
    else
        v43 = v41;
    end;

    local v44;

    if v43 then
        v44 = SkillPrices[u5][v43 + 1];
    else
        v44 = v43;
    end;

    SkillHeader.Icon.Image = TextButton3.Icon.Image;
    SkillHeader.NameLabel.Text = TextButton3.NameLabel.Text;
    SkillHeader.Level.Text = not v43 and "" or ("Level %d of %d"):format(v43, v42);

    for i = 1, v42 do
        local v45;

        if v43 == nil then
            v45 = false;
        else
            v45 = i <= v43;
        end;

        SkillHeader.Progress["Level" .. i].Filled.Visible = v45;
        local _ = i;
    end;

    Benefit.Visible = v43 ~= nil;

    if v43 then
        local math_min_ret = math.min(v43 + 1, v42);
        local v46 = u1[u5];
        local Boost = SkillPrices.GetBoost(math_min_ret);
        local v47;

        if v46.speed then
            v47 = math.round((1 / (1 - Boost / 2) - 1) * 1000) / 10;
        else
            v47 = math.round(Boost * 100);
        end;

        Benefit.LevelBadge.Level.Text = not v44 and "Max Level" or "Level " .. math_min_ret;
        Benefit.Effect.Text = v46.effect:format(v47);
    end;

    Details.CostTitle.Visible = v44 ~= nil;
    Costs.Visible = v44 ~= nil;
    local v48;

    if LocalPlayer:GetAttribute("TutorialCompleted") == false then
        v48 = LocalPlayer:GetAttribute("TutorialSkillsMaxed") == true;
    else
        v48 = false;
    end;

    local v49 = v44 ~= nil and true or v48;
    Details.Upgrade.Visible = v49;
    local v50;

    if v48 then
        v50 = Label:GetAttribute("TutorialMaxedText");
    else
        v50 = Text;
    end;

    Label.Text = v50;
    local v51 = not u3;

    if v51 then
        local v52 = not ResetModal.Visible;

        if not v52 then
            v49 = v52;
        end;
    else
        v49 = v51;
    end;

    TextButton2.Interactable = v49;
    Picker.ResetSkills.TextButton.Interactable = not (u3 or ResetModal.Visible) and v41 ~= nil;
    local v53 = u8;
    Notice.Refund.Amount.Text = (FormatNumber(v53) .. (v53 == 1 and " Skill Point" or " Skill Points")) .. " back";
    Notice.Reset.TextButton.Interactable = not u3 and v41 ~= nil;
    Notice.Cancel.TextButton.Interactable = not u7;
    Dialog.Header.Close.TextButton.Interactable = not u7;
    Details.Status.Visible = v44 == nil;
    Details.Status.Text = v43 and "Fully upgraded!" or (u3 and "Loading skills…" or "Skills unavailable.\nReopen to try again.");

    if v44 then
        local v54;

        if v44.Gems > 0 then
            v54 = v43 + 1 <= v41.levelsUnlockedWithGems;
        else
            v54 = false;
        end;

        local SkillPoints2 = v44.SkillPoints;
        Costs.Points.Amount.Text = FormatNumber(SkillPoints2) .. (SkillPoints2 == 1 and " Skill Point" or " Skill Points");
        local Gems2 = v44.Gems;
        Costs.Gems.Amount.Text = FormatNumber(Gems2) .. (Gems2 == 1 and " Gem" or " Gems");
        Costs.GemsPaid.Visible = v54;
        local v55;

        if v44.Gems > 0 then
            v55 = not v54;
        else
            v55 = false;
        end;

        Costs.Gems.Visible = v55;
        Costs.Plus.Visible = Costs.Gems.Visible;

        if u9 then
            requestPrice(u5);
        end;
    end;

    renderRobux();
end;

local function selectSkill(p56) -- Line: 265
    -- upvalues: Picker (copy), u5 (ref), render (copy)
    local TextButton3 = Picker.Cards[u5].TextButton;
    TextButton3.SelectionRim.Enabled = false;
    TextButton3.Outline.Enabled = true;
    TextButton3.SelectedBadge.Visible = false;
    u5 = p56;
    local TextButton4 = Picker.Cards[p56].TextButton;
    TextButton4.Outline.Enabled = false;
    TextButton4.SelectionRim.Enabled = true;
    TextButton4.SelectedBadge.Visible = true;
    render();
end;

local function setResetVisible(p57) -- Line: 279
    -- upvalues: ResetModal (copy), Frame (copy), render (copy), UserInputService (copy), u9 (ref), GuiService (copy), Notice (copy), Picker (copy)
    if ResetModal.Visible == p57 then
        return;
    end;

    ResetModal.Visible = p57;
    Frame.Interactable = not p57;
    render();

    if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad and u9 then
        local v58;

        if p57 then
            v58 = Notice.Cancel.TextButton;
        else
            v58 = Picker.ResetSkills.TextButton;
        end;

        GuiService.SelectedObject = v58;
    end;
end;

local function readSkillTree() -- Line: 289
    -- upvalues: u11 (ref), GetSkillTreeData (copy), u8 (ref), u4 (ref), u13 (ref), u2 (copy), u14 (copy), updateAttentionPulse (copy)
    while true do
        u11 = false;
        local v59, _, v60, v61, v62 = pcall(GetSkillTreeData.InvokeServer, GetSkillTreeData);

        if v59 and (type(v60) == "number" and type(v61) == "table") then
            u8 = v60;
            u4 = v61;

            if not u13 and type(v62) == "table" then
                local v63 = 0;

                for i, v in u2 do
                    local v64 = v62[i];
                    v.Visible = v64 ~= nil;

                    if v64 then
                        v63 = v63 + 1;
                    end;

                    if u14[i] ~= v64 then
                        u14[i] = nil;
                    end;
                end;

                updateAttentionPulse();
            end;
        else
            u4 = nil;
        end;

        if not u11 then
            return;
        end;
    end;
end;

local function refresh() -- Line: 305
    -- upvalues: u11 (ref), u3 (ref), render (copy), readSkillTree (copy)
    u11 = true;

    if u3 then
        return;
    end;

    u3 = true;
    render();
    task.defer(function() -- Line: 310
        -- upvalues: readSkillTree (ref), u3 (ref), render (ref)
        readSkillTree();
        u3 = false;
        render();
    end);
end;

local function requestAction(p65, p66, ...) -- Line: 317
    -- upvalues: u3 (ref), u9 (ref), u4 (ref), u7 (ref), ResetSkillTree (copy), render (copy), u11 (ref), readSkillTree (copy), ResetModal (copy), Frame (copy), UserInputService (copy), GuiService (copy), Picker (copy), NotificationSystem (copy)
    if u3 or not (u9 and u4) then
        return;
    end;

    u3 = true;
    u7 = p65 == ResetSkillTree;
    render();
    local v67, v68, v69 = pcall(p65.InvokeServer, p65, ...);

    if v67 and (v68 and p66) then
        u11 = true;
    end;

    if u11 then
        readSkillTree();
    end;

    u7 = false;
    u3 = false;

    if v67 and v68 then
        if p65 == ResetSkillTree and ResetModal.Visible ~= false then
            ResetModal.Visible = false;
            Frame.Interactable = true;
            render();

            if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad and u9 then
                GuiService.SelectedObject = Picker.ResetSkills.TextButton;
            end;
        end;

        if p66 then
            NotificationSystem:SendNotification(p66, 3);
        end;
    else
        NotificationSystem:SendNotification((not v67 or type(v69) ~= "string") and "Please try again." or v69, 3);
    end;

    render();
end;

local function bindButton(p70, p71) -- Line: 338
    -- upvalues: ShopButtonAnimation (copy)
    ShopButtonAnimation.BindBright(p70.TextButton, p71);
end;

for i in u1 do
    ShopButtonAnimation.BindBright(Picker.Cards[i].TextButton, function() -- Line: 343
        -- upvalues: u9 (ref), ResetModal (copy), i (copy), Picker (copy), u5 (ref), render (copy), Frame (copy)
        if u9 and not ResetModal.Visible then
            local v72 = i;
            local TextButton3 = Picker.Cards[u5].TextButton;
            TextButton3.SelectionRim.Enabled = false;
            TextButton3.Outline.Enabled = true;
            TextButton3.SelectedBadge.Visible = false;
            u5 = v72;
            local TextButton4 = Picker.Cards[v72].TextButton;
            TextButton4.Outline.Enabled = false;
            TextButton4.SelectionRim.Enabled = true;
            TextButton4.SelectedBadge.Visible = true;
            render();
            Frame:SetAttribute("SkillSelectionCount", (Frame:GetAttribute("SkillSelectionCount") or 0) + 1);
        end;
    end);
end;

ShopButtonAnimation.BindBright(Header.Close.TextButton, function() -- Line: 350
    -- upvalues: u9 (ref), ResetModal (copy), PanelManager (copy)
    if u9 and not ResetModal.Visible then
        PanelManager:CloseCurrentPanel();
    end;
end);
ShopButtonAnimation.BindBright(Picker.ResetSkills.TextButton, function() -- Line: 353
    -- upvalues: u9 (ref), u3 (ref), u4 (ref), ResetModal (copy), Frame (copy), render (copy), UserInputService (copy), GuiService (copy), Notice (copy)
    if u9 and (not u3 and u4) then
        if ResetModal.Visible == true then
            return;
        end;

        ResetModal.Visible = true;
        Frame.Interactable = false;
        render();

        if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad and u9 then
            GuiService.SelectedObject = Notice.Cancel.TextButton;
        end;
    end;
end);

local function dismissReset() -- Line: 356
    -- upvalues: u7 (ref), ResetModal (copy), Frame (copy), render (copy), UserInputService (copy), u9 (ref), GuiService (copy), Picker (copy)
    if not u7 then
        if ResetModal.Visible == false then
            return;
        end;

        ResetModal.Visible = false;
        Frame.Interactable = true;
        render();

        if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad and u9 then
            GuiService.SelectedObject = Picker.ResetSkills.TextButton;
        end;
    end;
end;

ShopButtonAnimation.BindBright(Dialog.Header.Close.TextButton, dismissReset);
ShopButtonAnimation.BindBright(Notice.Cancel.TextButton, dismissReset);
ShopButtonAnimation.BindBright(Notice.Reset.TextButton, function() -- Line: 361
    -- upvalues: ResetModal (copy), requestAction (copy), ResetSkillTree (copy)
    if ResetModal.Visible then
        requestAction(ResetSkillTree, "Skills reset!");
    end;
end);
ShopButtonAnimation.BindBright(Details.Upgrade.TextButton, function() -- Line: 364
    -- upvalues: Details (copy), ResetModal (copy), requestAction (copy), UpgradeSkill (copy), LocalPlayer (copy), u5 (ref)
    if Details.Upgrade.Visible and not ResetModal.Visible then
        local v73;

        if LocalPlayer:GetAttribute("TutorialCompleted") == false then
            v73 = LocalPlayer:GetAttribute("TutorialSkillsMaxed") == true;
        else
            v73 = false;
        end;

        requestAction(UpgradeSkill, not v73 and "Upgraded!" or nil, u5);
    end;
end);
ShopButtonAnimation.BindBright(Details.Robux.TextButton, function() -- Line: 369
    -- upvalues: u6 (copy), u5 (ref), Details (copy), ResetModal (copy), requestAction (copy), UpgradeSkill (copy)
    local v74 = u6[u5];

    if Details.Robux.Visible and (v74 and (v74.amount and not ResetModal.Visible)) then
        requestAction(UpgradeSkill, nil, u5, "robux");
    end;
end);
OnSkillPointReceived.OnClientEvent:Connect(function(p75) -- Line: 376
    -- upvalues: NotificationSystem (copy)
    if p75 ~= 0 then
        NotificationSystem:SendSkillPoints(p75);
    end;
end);
OnSkillUpgraded.OnClientEvent:Connect(function() -- Line: 379
    -- upvalues: u9 (ref), u11 (ref), u3 (ref), render (copy), readSkillTree (copy)
    if u9 then
        u11 = true;

        if u3 then
            return;
        end;

        u3 = true;
        render();
        task.defer(function() -- Line: 310
            -- upvalues: readSkillTree (ref), u3 (ref), render (ref)
            readSkillTree();
            u3 = false;
            render();
        end);
    end;
end);
LocalPlayer:GetAttributeChangedSignal("TutorialCompleted"):Connect(render);
LocalPlayer:GetAttributeChangedSignal("TutorialSkillsMaxed"):Connect(render);
local v76 = u5;
local TextButton3 = Picker.Cards[u5].TextButton;
TextButton3.SelectionRim.Enabled = false;
TextButton3.Outline.Enabled = true;
TextButton3.SelectedBadge.Visible = false;
u5 = v76;
local TextButton4 = Picker.Cards[v76].TextButton;
TextButton4.Outline.Enabled = false;
TextButton4.SelectionRim.Enabled = true;
TextButton4.SelectedBadge.Visible = true;
render();
Frame.UIScale.Scale = 0;
PanelManager:BindOpenFunctionToPanel(Frame, function() -- Line: 387
    -- upvalues: u9 (ref), u10 (ref), Icon (copy), u11 (ref), u3 (ref), render (copy), readSkillTree (copy)
    u9 = true;
    u10 = Icon.topbarEnabled;
    Icon.setTopbarEnabled(false);
    u11 = true;

    if u3 then
        return;
    end;

    u3 = true;
    render();
    task.defer(function() -- Line: 310
        -- upvalues: readSkillTree (ref), u3 (ref), render (ref)
        readSkillTree();
        u3 = false;
        render();
    end);
end);
PanelManager:OnPanelClose(function() -- Line: 393
    -- upvalues: u9 (ref), ResetModal (copy), Frame (copy), render (copy), UserInputService (copy), GuiService (copy), Picker (copy), Icon (copy), u10 (ref)
    if not u9 then
        return;
    end;

    u9 = false;

    if ResetModal.Visible ~= false then
        ResetModal.Visible = false;
        Frame.Interactable = true;
        render();

        if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad and u9 then
            GuiService.SelectedObject = Picker.ResetSkills.TextButton;
        end;
    end;

    Icon.setTopbarEnabled(u10);
end);
ShopButtonAnimation.BindBright(SkillTreeButton.TextButton, function() -- Line: 399
    -- upvalues: u14 (copy), updateAttentionPulse (copy), PanelManager (copy), Frame (copy), UserInputService (copy), GuiService (copy), Picker (copy), u5 (ref)
    table.clear(u14);
    updateAttentionPulse();
    PanelManager:OpenPanel(Frame);

    if PanelManager:IsPanelOpen(Frame) and UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
        GuiService.SelectedObject = Picker.Cards[u5].TextButton;
    end;
end);