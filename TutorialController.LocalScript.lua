-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local StarterPlayer = game:GetService("StarterPlayer");
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local StarterPlayerScripts = StarterPlayer:WaitForChild("StarterPlayerScripts");
local PanelManager = require(StarterPlayerScripts:WaitForChild("PanelManager"));
local TutorialOverlay = PlayerGui:WaitForChild("TutorialOverlay");
local u1 = require(TutorialOverlay:WaitForChild("View")).new(TutorialOverlay);
local Message = TutorialOverlay:WaitForChild("Message");
local AdventCalendar = PlayerGui:WaitForChild("AdventCalendar");
local shopFrame = PlayerGui:WaitForChild("Shop"):WaitForChild("shopFrame");
local topbar = shopFrame:WaitForChild("topbar");
local UGCShop = PlayerGui:WaitForChild("Sidebar"):WaitForChild("Frame"):WaitForChild("UGCShopSlot"):WaitForChild("UGCShop");
local gemshopbutton = topbar:WaitForChild("gemshopbutton");
local close = topbar:WaitForChild("close");
local SpinUI = PlayerGui:WaitForChild("SpinUI");
local RollButton = SpinUI:WaitForChild("RollButton");
local TextButton = RollButton:WaitForChild("TextButton");
local TextButton2 = RollButton:WaitForChild("SkillTreeButton"):WaitForChild("TextButton");
local v2 = PlayerGui:WaitForChild("Skill Tree");
local Frame = v2:WaitForChild("Frame");
local Close = Frame:WaitForChild("Header"):WaitForChild("Close");
local Content = Frame:WaitForChild("Content");
local ResetModal = v2:WaitForChild("ResetModal");
local Cards = Content:WaitForChild("Picker"):WaitForChild("Cards");
local Upgrade = Content:WaitForChild("Details"):WaitForChild("Upgrade");
local BoardAdsModal = PlayerGui:WaitForChild("BoardAdsModal");
local AFKMode = PlayerGui:WaitForChild("AFKMode");
local u3 = {};

for _, v in { "RollSpeed", "RollLuck", "GemIncome", "IncomeSpeed" } do
    table.insert(u3, Cards:WaitForChild(v));
end;

local table_clone_ret = table.clone(u3);
table.insert(table_clone_ret, Upgrade);
local u4 = 1;
local u5 = false;
local u6 = false;
local u7 = false;
local u8 = false;
local u9 = 0;
local u10 = {};
local u11 = {};
local u12 = nil;

local function show(p13, p14, p15) -- Line: 55
    -- upvalues: u1 (copy), Message (copy)
    u1:Show(Message:GetAttribute("Step" .. p13), p14, p15);
end;

local function showAdventGuide(p16, p17, p18) -- Line: 59
    -- upvalues: u12 (ref), LocalPlayer (copy), TutorialOverlay (copy), u1 (copy)
    if p17 and not u12 then
        u12 = require(script.Parent:WaitForChild("AdventTutorialGuide")).new(LocalPlayer, TutorialOverlay:WaitForChild("AdventArrow"));
    end;

    if u12 then
        u12:SetVisible(p17);
    end;

    if p16 then
        u1:Show(p16, nil, p18);

        return;
    end;

    u1:Hide();
end;

local function forgetClosingPanel(p19) -- Line: 74
    -- upvalues: u11 (copy)
    local v20 = u11[p19];

    if v20 then
        v20:Disconnect();
        u11[p19] = nil;
    end;
end;

local function finish() -- Line: 82
    -- upvalues: u6 (ref), u12 (ref), u10 (copy)
    u6 = true;

    if u12 then
        u12:Destroy();
        u12 = nil;
    end;

    for _, v in u10 do
        v:Disconnect();
    end;

    table.clear(u10);
end;

local function refresh() -- Line: 92
    -- upvalues: LocalPlayer (copy), u6 (ref), u12 (ref), u10 (copy), u5 (ref), u7 (ref), u1 (copy), Message (copy), refresh (copy), PlayerGui (copy), PanelManager (copy), GuiService (copy), BoardAdsModal (copy), AFKMode (copy), u11 (copy), ResetModal (copy), AdventCalendar (copy), showAdventGuide (copy), Frame (copy), u4 (ref), Close (copy), shopFrame (copy), SpinUI (copy), u9 (ref), close (copy), gemshopbutton (copy), UGCShop (copy), TextButton (copy), Upgrade (copy), table_clone_ret (copy), u3 (copy), TextButton2 (copy)
    local Attribute = LocalPlayer:GetAttribute("TutorialCompleted");

    if Attribute == true and not u6 then
        u6 = true;

        if u12 then
            u12:Destroy();
            u12 = nil;
        end;

        for _, v in u10 do
            v:Disconnect();
        end;

        table.clear(u10);

        if u5 then
            u7 = true;
            u1:Show(Message:GetAttribute("Completed"));
            task.delay(2.8, function() -- Line: 99
                -- upvalues: u7 (ref), u1 (ref), refresh (ref)
                u7 = false;
                u1:Hide();
                refresh();
            end);
        end;
    end;

    if u7 or (Attribute == nil or (PlayerGui:GetAttribute("JoinRewardPanelsReady") ~= true or (PlayerGui:GetAttribute("JoinMilestonePanelReady") ~= true or PlayerGui:GetAttribute("JoinGroupPromptReady") ~= true))) then
        return;
    end;

    local isOnePanelOpen = PanelManager.isOnePanelOpen;
    local v21 = GuiService.MenuIsOpen or BoardAdsModal.Enabled or (AFKMode.Enabled or ((PlayerGui:GetAttribute("UltraRollAnimating") == true or next(u11) ~= nil) and true or ResetModal.Visible));
    local v22 = not v21 and LocalPlayer:GetAttribute("AdventCalendarInZone") ~= true;
    local v23;

    if v22 then
        v23 = not isOnePanelOpen;
    else
        v23 = v22;
    end;

    if u6 then
        if v23 then
            v23 = AdventCalendar:GetAttribute("ClaimableRewardDay") ~= nil;
        end;

        local v24;

        if v23 then
            v24 = Message:GetAttribute("AdventReminder");
        else
            v24 = nil;
        end;

        showAdventGuide(v24, v23, Message);

        return;
    end;

    if not u5 then
        if isOnePanelOpen or v21 then
            return;
        end;

        u5 = true;
    end;

    local v25 = PanelManager:IsPanelOpen(Frame);

    if LocalPlayer:GetAttribute("TutorialAwaitingAdvent") == true then
        u4 = 8;
    end;

    if u4 == 8 then
        local v26;

        if v23 then
            v26 = Message;
        elseif v22 and (v25 and Frame.Visible) then
            v26 = Close;
        else
            v26 = nil;
        end;

        local v27;

        if v26 then
            v27 = Message:GetAttribute("Step8");
        else
            v27 = nil;
        end;

        showAdventGuide(v27, v23, v26);

        return;
    end;

    local v28 = PanelManager:IsPanelOpen(shopFrame);
    local v29 = SpinUI:GetAttribute("PresentedFreeRolls") or 0;
    local v30 = Frame:GetAttribute("SkillSelectionCount") or 0;

    if u4 == 1 and v28 then
        u4 = 2;
    end;

    if u4 == 2 and (v28 and shopFrame:GetAttribute("GemShopMode") == true) then
        u4 = 3;
    end;

    if u4 == 3 and not (isOnePanelOpen or v21) then
        u4 = 4;
    end;

    if u4 == 4 and v29 > 0 then
        u4 = 5;
        u9 = v30;
    end;

    if u4 == 5 and v25 then
        u4 = 6;
    end;

    if u4 == 6 and (v25 and u9 < v30) then
        u4 = 7;
    end;

    if v21 then
        u1:Hide();

        return;
    end;

    if u4 <= 3 then
        if v28 and shopFrame.Visible then
            if u4 == 3 then
                u1:Show(Message:GetAttribute("Step" .. 3), nil, close);

                return;
            end;

            local v31 = { gemshopbutton };
            u1:Show(Message:GetAttribute("Step" .. 2), v31, nil);

            return;
        end;

        if isOnePanelOpen then
            u1:Hide();

            return;
        end;

        local v32 = { UGCShop };
        u1:Show(Message:GetAttribute("Step" .. 1), v32, nil);

        return;
    end;

    if u4 == 4 then
        if isOnePanelOpen or SpinUI:GetAttribute("FreeRollInProgress") == true then
            u1:Hide();

            return;
        end;

        local v33 = { TextButton };
        u1:Show(Message:GetAttribute("Step" .. 4), v33, nil);

        return;
    end;

    if not (v25 and Frame.Visible) then
        if isOnePanelOpen then
            u1:Hide();

            return;
        end;

        local v34 = { TextButton2 };
        u1:Show(Message:GetAttribute("Step" .. 5), v34, nil);

        return;
    end;

    if u4 ~= 7 or not Upgrade.Visible then
        u1:Show(Message:GetAttribute("Step" .. 6), u3, nil);

        return;
    end;

    u1:Show(Message:GetAttribute("Step" .. 7), table_clone_ret, Upgrade);
end;

local function queueRefresh() -- Line: 199
    -- upvalues: u8 (ref), refresh (copy)
    if u8 then
        return;
    end;

    u8 = true;
    task.defer(function() -- Line: 202
        -- upvalues: u8 (ref), refresh (ref)
        u8 = false;
        refresh();
    end);
end;

local function observe(p35, p36) -- Line: 208
    -- upvalues: queueRefresh (copy)
    return p35:Connect(p36 or queueRefresh);
end;

PanelManager.CurrentPanelChanged:Connect(function(p37, u38) -- Line: 212
    -- upvalues: u11 (copy), u8 (ref), refresh (copy)
    local v39 = p37 and u11[p37];

    if v39 then
        v39:Disconnect();
        u11[p37] = nil;
    end;

    if u38 and (u38.Visible and not u11[u38]) then
        u11[u38] = u38:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 215
            -- upvalues: u38 (copy), u11 (ref), u8 (ref), refresh (ref)
            if not u38.Visible then
                local v40 = u38;
                local v41 = u11[v40];

                if v41 then
                    v41:Disconnect();
                    u11[v40] = nil;
                end;

                if u8 then
                    return;
                end;

                u8 = true;
                task.defer(function() -- Line: 202
                    -- upvalues: u8 (ref), refresh (ref)
                    u8 = false;
                    refresh();
                end);
            end;
        end);
    end;

    if u8 then
        return;
    end;

    u8 = true;
    task.defer(function() -- Line: 202
        -- upvalues: u8 (ref), refresh (ref)
        u8 = false;
        refresh();
    end);
end or queueRefresh);

if LocalPlayer:GetAttribute("TutorialCompleted") ~= true then
    local function observeTutorial(p42) -- Line: 226
        -- upvalues: u10 (copy), observe (copy)
        table.insert(u10, observe(p42));
    end;

    local AttributeChangedSignal = LocalPlayer:GetAttributeChangedSignal("TutorialCompleted");
    table.insert(u10, observe(AttributeChangedSignal));
    local AttributeChangedSignal2 = LocalPlayer:GetAttributeChangedSignal("TutorialAwaitingAdvent");
    table.insert(u10, observe(AttributeChangedSignal2));
    local AttributeChangedSignal3 = shopFrame:GetAttributeChangedSignal("GemShopMode");
    table.insert(u10, observe(AttributeChangedSignal3));
    local PropertyChangedSignal = shopFrame:GetPropertyChangedSignal("Visible");
    table.insert(u10, observe(PropertyChangedSignal));
    local AttributeChangedSignal4 = SpinUI:GetAttributeChangedSignal("FreeRollInProgress");
    table.insert(u10, observe(AttributeChangedSignal4));
    local AttributeChangedSignal5 = SpinUI:GetAttributeChangedSignal("PresentedFreeRolls");
    table.insert(u10, observe(AttributeChangedSignal5));
    local AttributeChangedSignal6 = Frame:GetAttributeChangedSignal("SkillSelectionCount");
    table.insert(u10, observe(AttributeChangedSignal6));
    local PropertyChangedSignal2 = Frame:GetPropertyChangedSignal("Visible");
    table.insert(u10, observe(PropertyChangedSignal2));
    local PropertyChangedSignal3 = Upgrade:GetPropertyChangedSignal("Visible");
    table.insert(u10, observe(PropertyChangedSignal3));
end;

local AttributeChangedSignal, v43 = AdventCalendar:GetAttributeChangedSignal("ClaimableRewardDay");
AttributeChangedSignal:Connect(v43 or queueRefresh);
local AttributeChangedSignal2, v44 = LocalPlayer:GetAttributeChangedSignal("AdventCalendarInZone");
AttributeChangedSignal2:Connect(v44 or queueRefresh);
local AttributeChangedSignal3, v45 = PlayerGui:GetAttributeChangedSignal("JoinRewardPanelsReady");
AttributeChangedSignal3:Connect(v45 or queueRefresh);
local AttributeChangedSignal4, v46 = PlayerGui:GetAttributeChangedSignal("JoinMilestonePanelReady");
AttributeChangedSignal4:Connect(v46 or queueRefresh);
local AttributeChangedSignal5, v47 = PlayerGui:GetAttributeChangedSignal("JoinGroupPromptReady");
AttributeChangedSignal5:Connect(v47 or queueRefresh);
local AttributeChangedSignal6, v48 = PlayerGui:GetAttributeChangedSignal("UltraRollAnimating");
AttributeChangedSignal6:Connect(v48 or queueRefresh);
local PropertyChangedSignal, v49 = ResetModal:GetPropertyChangedSignal("Visible");
PropertyChangedSignal:Connect(v49 or queueRefresh);
local PropertyChangedSignal2, v50 = BoardAdsModal:GetPropertyChangedSignal("Enabled");
PropertyChangedSignal2:Connect(v50 or queueRefresh);
local PropertyChangedSignal3, v51 = AFKMode:GetPropertyChangedSignal("Enabled");
PropertyChangedSignal3:Connect(v51 or queueRefresh);
GuiService.MenuOpened:Connect(queueRefresh);
GuiService.MenuClosed:Connect(queueRefresh);

if not u8 then
    u8 = true;
    task.defer(function() -- Line: 202
        -- upvalues: u8 (ref), refresh (copy)
        u8 = false;
        refresh();
    end);
end;