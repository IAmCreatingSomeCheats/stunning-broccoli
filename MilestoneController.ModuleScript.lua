-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local StarterPlayerScripts = game:GetService("StarterPlayer"):WaitForChild("StarterPlayerScripts");
local GuiService = game:GetService("GuiService");
local GroupService = game:GetService("GroupService");
local RunService = game:GetService("RunService");
local MarketplaceService = game:GetService("MarketplaceService");
local MilestoneConfig = require(ReplicatedStorage:WaitForChild("MilestoneConfig"));
local PanelManager = require(StarterPlayerScripts:WaitForChild("PanelManager"));
local NotificationSystem = require(StarterPlayerScripts:WaitForChild("NotificationSystem"));
local ShopButtonAnimation = require(StarterPlayerScripts:WaitForChild("ShopButtonAnimation"));
local MilestoneRequest = ReplicatedStorage:WaitForChild("MilestoneRequest");
local MilestoneChanged = ReplicatedStorage:WaitForChild("MilestoneChanged");
local v1 = {};
local u2 = false;
local u3 = {
    AlreadyBoosted = "2x Time is already active for this milestone.",
    AlreadyReady = "This milestone is already ready to claim.",
    PurchasePending = "Please finish the purchase prompt already open.",
    PurchaseUnavailable = "The time-speed purchase could not open. Please try again.",
    AlreadyClaimed = "You already claimed this milestone.",
    ConfirmationExpired = "Please select that reward again to confirm the switch.",
    NotSelected = "Select this milestone first.",
    NotReady = "Keep playing in this server to finish your milestone.",
    LikeAndRejoin = "Please like the game and rejoin.",
    JoinGroup = "Join Untitled Whales, then press Continue again.",
    GroupUnavailable = "Group membership couldn\'t be checked. Please press Continue again shortly.",
    GamepassUnavailable = "Your Gems gamepass couldn\'t be checked. Please try again shortly.",
    DataUnavailable = "Your data is loading. Please try again shortly.",
    GrantFailed = "The reward couldn\'t be granted. Please try again shortly.",
    RateLimited = "Please wait a moment before trying again."
};

local function notify(p4: string) -- Line: 43
    -- upvalues: NotificationSystem (copy)
    NotificationSystem:SendNotification(p4, 4);
end;

local function formatTime(p5: number) -- Line: 47
    local math_ceil_ret = math.ceil(p5);
    local math_max_ret = math.max(0, math_ceil_ret);

    return string.format("%02d:%02d", math.floor(math_max_ret / 60), math_max_ret % 60);
end;

function v1.Start() -- Line: 52
    -- upvalues: u2 (ref), Players (copy), MilestoneConfig (copy), ShopButtonAnimation (copy), PanelManager (copy), GuiService (copy), MilestoneRequest (copy), u3 (copy), NotificationSystem (copy), GroupService (copy), MilestoneChanged (copy), MarketplaceService (copy), RunService (copy)
    if u2 then
        return;
    end;

    u2 = true;
    local LocalPlayer = Players.LocalPlayer;
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
    local Milestones = PlayerGui:WaitForChild("Milestones");
    local SelectMilestone = Milestones:WaitForChild("SelectMilestone");
    local SwitchWarning = Milestones:WaitForChild("SwitchWarning");
    local LeaveWarning = Milestones:WaitForChild("LeaveWarning");
    local ProceedToReward = Milestones:WaitForChild("ProceedToReward");
    local Progress = Milestones:WaitForChild("Progress");
    local DoubleTime = Milestones:WaitForChild("DoubleTime");
    local u6 = {
        Picker = SelectMilestone,
        Warning = SwitchWarning,
        Requirements = ProceedToReward,
        Progress = Progress
    };
    local u7 = {};

    for _, v in { "Like", "Group", "Follow" } do
        u7[v] = u6.Requirements.Requirements[v .. "Slot"][v];
    end;

    local u8 = false;
    local u9 = 0;
    local u10 = nil;
    local u11 = false;
    local u12 = false;
    local u13 = 0;
    local u14 = 0;
    local u15 = nil;
    local u16 = nil;
    local u17 = false;
    local u18 = false;

    for _, v in {
        SelectMilestone,
        SwitchWarning,
        LeaveWarning,
        ProceedToReward
    } do
        v.Visible = false;
        v:WaitForChild("UIScale").Scale = 0;
    end;

    for _, v in MilestoneConfig.Order do
        local v19 = MilestoneConfig.Rewards[v].PlaySeconds / 60;
        u6.Picker.Cards[v].Bottom.Playtime.Label.Text = "Play for " .. v19 .. (v19 == 1 and " minute" or " minutes");
    end;

    for _, descendant in Milestones:GetDescendants() do
        if descendant:IsA("GuiButton") then
            ShopButtonAnimation.Bind(descendant);
        end;
    end;

    local function open(p20: userdata) -- Line: 96
        -- upvalues: PanelManager (ref)
        if not PanelManager:IsPanelOpen(p20) then
            PanelManager:OpenPanel(p20);
        end;
    end;

    local function elapsed(p21: table) -- Line: 100
        -- upvalues: MilestoneConfig (ref), u14 (ref)
        local v22 = MilestoneConfig.Rewards[p21.Selected];

        if not v22 then
            return 0;
        end;

        local PlaySeconds = v22.PlaySeconds;
        local v23 = p21.PlaySeconds + (os.clock() - u14) * p21.TimeMultiplier;

        return math.min(PlaySeconds, v23);
    end;

    local function render() -- Line: 105
        -- upvalues: u15 (ref), PlayerGui (copy), Progress (copy), GuiService (ref), PanelManager (ref), MilestoneConfig (ref), u6 (copy), u14 (ref), u11 (ref), u8 (ref), u7 (copy), u12 (ref), DoubleTime (copy)
        local v24 = u15;
        local v25 = PlayerGui:GetAttribute("JoinRewardPanelsReady") == true;

        if v24 == nil then
            v25 = false;
        elseif v25 then
            v25 = not GuiService.MenuIsOpen;
        end;

        Progress.Visible = v25;
        Progress.Active = Progress.Visible and not PanelManager.isOnePanelOpen;
        Progress.Selectable = Progress.Active;

        if not v24 then
            return;
        end;

        for _, v in MilestoneConfig.Order do
            local v26 = u6.Picker.Cards[v];
            local v27 = v24.Selected == v;
            local v28 = v24.Claimed[v] == true;
            local v29 = MilestoneConfig.Rewards[v];
            local v30;

            if v27 then
                local v31 = MilestoneConfig.Rewards[v24.Selected];
                local v32;

                if v31 then
                    local PlaySeconds = v31.PlaySeconds;
                    local v33 = v24.PlaySeconds + (os.clock() - u14) * v24.TimeMultiplier;
                    v32 = math.min(PlaySeconds, v33);
                else
                    v32 = 0;
                end;

                v30 = v29.PlaySeconds <= v32;
            else
                v30 = v27;
            end;

            local v34;

            if v28 then
                v34 = v28;
            elseif v27 then
                v34 = not v30;
            else
                v34 = v27;
            end;

            v26.SelectedOutline.Enabled = v27;
            v26.Outline.Enabled = not v27;
            v26.Outline.Color = v27 and Color3.fromRGB(174, 102, 0) or Color3.fromRGB(0, 76, 133);
            v26.InnerBorder.Color = v27 and Color3.fromRGB(255, 248, 165) or Color3.fromRGB(205, 255, 255);
            v26.Gradient.Color = v27 and ColorSequence.new(Color3.fromRGB(255, 235, 129), Color3.fromRGB(255, 252, 233)) or ColorSequence.new(Color3.fromRGB(175, 246, 255), Color3.fromRGB(226, 255, 255));
            local Label = v26.Bottom.ActionSlot.Action.Label;
            local v35;

            if v28 then
                v35 = "Claimed";
            elseif v30 then
                v35 = "✓ Claim";
            elseif v27 then
                local PlaySeconds = v29.PlaySeconds;
                local v36 = MilestoneConfig.Rewards[v24.Selected];
                local v37;

                if v36 then
                    local PlaySeconds2 = v36.PlaySeconds;
                    local v38 = v24.PlaySeconds + (os.clock() - u14) * v24.TimeMultiplier;
                    v37 = math.min(PlaySeconds2, v38);
                else
                    v37 = 0;
                end;

                local math_ceil_ret = math.ceil((PlaySeconds - v37) / v24.TimeMultiplier);
                local math_max_ret = math.max(0, math_ceil_ret);
                v35 = string.format("%02d:%02d", math.floor(math_max_ret / 60), math_max_ret % 60) or "Select";
            else
                v35 = "Select";
            end;

            Label.Text = v35;
            v26.Bottom.ActionSlot.Action.Active = not (v34 or u11) and not u8;
            v26.Bottom.ActionSlot.Action.Selectable = not v34;
            v26.Bottom.ActionSlot.Action.Outline.Color = v34 and Color3.fromRGB(67, 67, 67) or Color3.fromRGB(13, 62, 0);
            v26.Bottom.ActionSlot.Action.Inset.Color = v34 and Color3.fromRGB(221, 221, 221) or Color3.fromRGB(220, 255, 124);
            v26.Bottom.ActionSlot.Action.Gradient.Color = v34 and ColorSequence.new(Color3.fromRGB(178, 178, 178), Color3.fromRGB(109, 109, 109)) or ColorSequence.new(Color3.fromRGB(152, 255, 0), Color3.fromRGB(0, 218, 0));
        end;

        local v39 = MilestoneConfig.Rewards[v24.Selected];

        if v39 then
            local PlaySeconds = v39.PlaySeconds;
            local v40 = MilestoneConfig.Rewards[v24.Selected];
            local v41;

            if v40 then
                local PlaySeconds2 = v40.PlaySeconds;
                local v42 = v24.PlaySeconds + (os.clock() - u14) * v24.TimeMultiplier;
                v41 = math.min(PlaySeconds2, v42);
            else
                v41 = 0;
            end;

            local v43 = (PlaySeconds - v41) / v24.TimeMultiplier;
            local Caption = u6.Progress.Track.Caption;
            local v44 = v43 <= 0 and "CLAIM " .. string.upper(v39.Name);

            if not v44 then
                local Name = v39.Name;
                local math_ceil_ret = math.ceil(v43);
                local math_max_ret = math.max(0, math_ceil_ret);
                v44 = Name .. " • " .. string.format("%02d:%02d", math.floor(math_max_ret / 60), math_max_ret % 60);
            end;

            Caption.Text = v44;
            local Fill = u6.Progress.Track.Fill;
            local UDim2_fromScale = UDim2.fromScale;
            local v45 = MilestoneConfig.Rewards[v24.Selected];
            local v46;

            if v45 then
                local PlaySeconds2 = v45.PlaySeconds;
                local v47 = v24.PlaySeconds + (os.clock() - u14) * v24.TimeMultiplier;
                v46 = math.min(PlaySeconds2, v47);
            else
                v46 = 0;
            end;

            Fill.Size = UDim2_fromScale(v46 / v39.PlaySeconds, 1);
            u6.Progress.Thumbnail.Image = v39.Image;
        else
            u6.Progress.Track.Caption.Text = v24.Complete and "ALL MILESTONES CLAIMED ✓" or "SELECT A MILESTONE";
            u6.Progress.Track.Fill.Size = UDim2.fromScale(v24.Complete and 1 or 0, 1);
            u6.Progress.Thumbnail.Image = MilestoneConfig.Rewards.Gems.Image;
        end;

        local Label = u6.Picker.Cards.Luck.Art.Duration.Label;
        local v48 = v24.LuckExpiresAt - (v24.ServerTime + os.clock() - u14);
        Label.Text = v48 > 0 and "Active • " .. math.ceil(v48 / 3600) .. "h left" or "Lasts 24 hours";
        local Group = u7.Group;
        Group.Status.Visible = u12;
        Group.Gradient.Color = u12 and ColorSequence.new(Color3.fromRGB(205, 255, 223), Color3.fromRGB(128, 236, 175)) or ColorSequence.new(Color3.fromRGB(244, 253, 255), Color3.fromRGB(196, 242, 252));
        local Visible = Progress.Visible;

        if Visible then
            if v39 == nil then
                Visible = false;
            else
                Visible = not v24.TimeBoostOwned;

                if Visible then
                    local v49 = MilestoneConfig.Rewards[v24.Selected];
                    local v50;

                    if v49 then
                        local PlaySeconds = v49.PlaySeconds;
                        local v51 = v24.PlaySeconds + (os.clock() - u14) * v24.TimeMultiplier;
                        v50 = math.min(PlaySeconds, v51);
                    else
                        v50 = 0;
                    end;

                    Visible = v50 < v39.PlaySeconds;
                end;
            end;
        end;

        DoubleTime.Visible = Visible;
        DoubleTime.Active = Progress.Active and not (u11 or u8) and not v24.TimeBoostPending;
        DoubleTime.Selectable = DoubleTime.Active;
        u6.Requirements.Continue.Active = not u11 and not u8;
        u6.Warning.Proceed.Active = not u11 and not u8;
        u6.Warning.Cancel.Active = not u11 and not u8;
    end;

    local function request(u52: string, u53: string?, p54: boolean?) -- Line: 166
        -- upvalues: u11 (ref), u8 (ref), u13 (ref), render (copy), MilestoneConfig (ref), MilestoneRequest (ref), u9 (ref), u15 (ref), u14 (ref), u12 (ref), u3 (ref), NotificationSystem (ref)
        if p54 then
            if u11 or (u8 or os.clock() < u13) then
                return nil;
            end;
        else
            if u8 then
                return nil;
            end;

            u8 = true;
            render();

            while u11 do
                task.wait(0.05);
            end;

            if os.clock() < u13 then
                task.wait(u13 - os.clock());
            end;

            u8 = false;
        end;

        u11 = true;
        u13 = os.clock() + MilestoneConfig.ActionCooldown;
        render();
        local success, result = pcall(function() -- Line: 182
            -- upvalues: MilestoneRequest (ref), u52 (copy), u53 (copy)
            return MilestoneRequest:InvokeServer(u52, u53);
        end);
        u11 = false;
        u9 = os.clock() + MilestoneConfig.StateRefreshSeconds;

        if success and type(result) == "table" then
            if type(result.State) == "table" and (not u15 or result.State.Revision >= u15.Revision) then
                u15 = result.State;
                u14 = os.clock();
            end;

            if type(result.Group) == "boolean" then
                u12 = result.Group;
            end;

            if not (p54 or (result.Success == true or result.Reason == "ConfirmSwitch")) then
                NotificationSystem:SendNotification(u3[result.Reason] or "Milestones are temporarily unavailable. Please try again.", 4);
            end;
        else
            result = nil;

            if not p54 then
                NotificationSystem:SendNotification("Milestones couldn\'t load. Please try again shortly.", 4);
            end;
        end;

        render();

        return result;
    end;

    local function openRequirements(p55: string) -- Line: 202
        -- upvalues: u10 (ref), u12 (ref), u6 (copy), MilestoneConfig (ref), render (copy), ProceedToReward (copy), PanelManager (ref)
        u10 = p55;
        u12 = false;
        u6.Requirements.Reward.Thumbnail.Image = MilestoneConfig.Rewards[p55].Image;
        u6.Requirements.Reward.ItemName.Text = MilestoneConfig.Rewards[p55].Name;
        render();
        local v56 = ProceedToReward;

        if not PanelManager:IsPanelOpen(v56) then
            PanelManager:OpenPanel(v56);
        end;
    end;

    for _, v in MilestoneConfig.Order do
        u6.Picker.Cards[v].Bottom.ActionSlot.Action.Activated:Connect(function() -- Line: 212
            -- upvalues: u15 (ref), v (copy), u11 (ref), MilestoneConfig (ref), u14 (ref), u10 (ref), u12 (ref), u6 (copy), render (copy), ProceedToReward (copy), PanelManager (ref), request (copy), u16 (ref), SwitchWarning (copy), NotificationSystem (ref)
            local v57 = u15;

            if not v57 or (v57.Claimed[v] or u11) then
                return;
            end;

            if v57.Selected ~= v then
                local v58 = request("Select", v);

                if v58 and v58.Reason == "ConfirmSwitch" then
                    u16 = v;
                    local v59 = SwitchWarning;

                    if not PanelManager:IsPanelOpen(v59) then
                        PanelManager:OpenPanel(v59);

                        return;
                    end;
                elseif v58 and v58.Success then
                    NotificationSystem:SendNotification("Milestone selected! Stay in this server to finish its timer.", 4);
                end;

                return;
            end;

            local v60 = MilestoneConfig.Rewards[v57.Selected];
            local v61;

            if v60 then
                local PlaySeconds = v60.PlaySeconds;
                local v62 = v57.PlaySeconds + (os.clock() - u14) * v57.TimeMultiplier;
                v61 = math.min(PlaySeconds, v62);
            else
                v61 = 0;
            end;

            if MilestoneConfig.Rewards[v].PlaySeconds <= v61 then
                local v63 = v;
                u10 = v63;
                u12 = false;
                u6.Requirements.Reward.Thumbnail.Image = MilestoneConfig.Rewards[v63].Image;
                u6.Requirements.Reward.ItemName.Text = MilestoneConfig.Rewards[v63].Name;
                render();
                local v64 = ProceedToReward;

                if not PanelManager:IsPanelOpen(v64) then
                    PanelManager:OpenPanel(v64);
                end;
            end;
        end);
    end;

    LeaveWarning.Proceed.Activated:Connect(function() -- Line: 228
        -- upvalues: PanelManager (ref), LeaveWarning (copy)
        if PanelManager:IsPanelOpen(LeaveWarning) then
            PanelManager:CloseCurrentPanel();
        end;
    end);
    u6.Warning.Proceed.Activated:Connect(function() -- Line: 231
        -- upvalues: u16 (ref), request (copy), SelectMilestone (copy), PanelManager (ref), NotificationSystem (ref)
        if not u16 then
            return;
        end;

        local v65 = request("Switch", u16);

        if v65 then
            u16 = nil;
            local v66 = SelectMilestone;

            if not PanelManager:IsPanelOpen(v66) then
                PanelManager:OpenPanel(v66);
            end;

            if v65.Success then
                NotificationSystem:SendNotification("Milestone switched. Your new timer starts now.", 4);
            end;
        end;
    end);
    u6.Warning.Cancel.Activated:Connect(function() -- Line: 240
        -- upvalues: u16 (ref), SelectMilestone (copy), PanelManager (ref)
        u16 = nil;
        local v67 = SelectMilestone;

        if not PanelManager:IsPanelOpen(v67) then
            PanelManager:OpenPanel(v67);
        end;
    end);

    for _, v in { SelectMilestone, ProceedToReward } do
        v.Close.Activated:Connect(function() -- Line: 245
            -- upvalues: PanelManager (ref), v (copy)
            if PanelManager:IsPanelOpen(v) then
                PanelManager:CloseCurrentPanel();
            end;
        end);
    end;

    u6.Requirements.Continue.Activated:Connect(function() -- Line: 249
        -- upvalues: u10 (ref), request (copy), MilestoneConfig (ref), NotificationSystem (ref), SelectMilestone (copy), PanelManager (ref)
        if not u10 then
            return;
        end;

        local v68 = request("Claim", u10);

        if v68 and v68.Success then
            NotificationSystem:SendNotification(MilestoneConfig.Rewards[u10].Name .. " claimed!", 4);
            u10 = nil;
            local v69 = SelectMilestone;

            if not PanelManager:IsPanelOpen(v69) then
                PanelManager:OpenPanel(v69);
            end;
        end;
    end);
    u7.Group.Activated:Connect(function() -- Line: 258
        -- upvalues: u18 (ref), GroupService (ref), MilestoneConfig (ref), NotificationSystem (ref)
        if u18 then
            return;
        end;

        u18 = true;
        local success = pcall(GroupService.PromptJoinAsync, GroupService, MilestoneConfig.RequiredGroupId);
        u18 = false;
        NotificationSystem:SendNotification(success and "Press Continue to check membership and claim your reward." or "Join Untitled Whales on Roblox, then press Continue again.", 4);
    end);
    u7.Like.Activated:Connect(function() -- Line: 266
        -- upvalues: NotificationSystem (ref)
        NotificationSystem:SendNotification("Like the game on its Roblox page.", 4);
    end);
    u7.Follow.Activated:Connect(function() -- Line: 269
        -- upvalues: NotificationSystem (ref), GuiService (ref), MilestoneConfig (ref)
        NotificationSystem:SendNotification("Follow @pall510 on Roblox.", 4);
        pcall(GuiService.InspectPlayerFromUserId, GuiService, MilestoneConfig.RequiredFollowUserId);
    end);
    DoubleTime.Activated:Connect(function() -- Line: 273
        -- upvalues: u15 (ref), request (copy)
        local v70 = u15;

        if v70 and v70.Selected ~= "" then
            request("TimeBoost", v70.Selected);
        end;
    end);
    MilestoneChanged.OnClientEvent:Connect(function(p71) -- Line: 277
        -- upvalues: u15 (ref), u14 (ref), render (copy)
        if type(p71) ~= "table" or u15 and p71.Revision < u15.Revision then
            return;
        end;

        u15 = p71;
        u14 = os.clock();
        render();
    end);
    MarketplaceService.PromptProductPurchaseFinished:Connect(function(p72: number, p73: number) -- Line: 283
        -- upvalues: LocalPlayer (copy), MilestoneConfig (ref), u9 (ref)
        if p72 == LocalPlayer.UserId and p73 == MilestoneConfig.TimeBoostProductId then
            u9 = 0;
        end;
    end);
    Progress.Activated:Connect(function() -- Line: 286
        -- upvalues: Progress (copy), SelectMilestone (copy), PanelManager (ref)
        if Progress.Active then
            local v74 = SelectMilestone;

            if not PanelManager:IsPanelOpen(v74) then
                PanelManager:OpenPanel(v74);
            end;
        end;
    end);
    PanelManager.PanelStateChanged:Connect(render);
    GuiService.MenuOpened:Connect(function() -- Line: 290
        -- upvalues: render (copy), u15 (ref), MilestoneConfig (ref), u14 (ref), LeaveWarning (copy), PanelManager (ref)
        render();
        local v75 = u15;
        local v76;

        if v75 then
            v76 = MilestoneConfig.Rewards[v75.Selected];
        else
            v76 = v75;
        end;

        if not (v75 and (v76 and not v75.ProgressCompleted)) then
            return;
        end;

        local v77 = MilestoneConfig.Rewards[v75.Selected];
        local v78;

        if v77 then
            local PlaySeconds = v77.PlaySeconds;
            local v79 = v75.PlaySeconds + (os.clock() - u14) * v75.TimeMultiplier;
            v78 = math.min(PlaySeconds, v79);
        else
            v78 = 0;
        end;

        if v78 > 0 and v78 < v76.PlaySeconds then
            local v80 = LeaveWarning;

            if not PanelManager:IsPanelOpen(v80) then
                PanelManager:OpenPanel(v80);
            end;
        end;
    end);
    GuiService.MenuClosed:Connect(render);
    local u81 = 0;
    RunService.Heartbeat:Connect(function(p82: number) -- Line: 300
        -- upvalues: u81 (ref), render (copy), u15 (ref), u17 (ref), PlayerGui (copy), PanelManager (ref), GuiService (ref), SelectMilestone (copy)
        u81 = u81 + p82;

        if u81 < 0.25 then
            return;
        end;

        u81 = u81 % 0.25;
        render();
        local v83 = u15;

        if v83 and not (u17 or (PlayerGui:GetAttribute("JoinRewardPanelsReady") ~= true or (PanelManager.isOnePanelOpen or (GuiService.MenuIsOpen or PlayerGui:GetAttribute("UltraRollAnimating") == true)))) then
            u17 = true;

            if v83.Selected == "" and not v83.Complete then
                local v84 = SelectMilestone;

                if not PanelManager:IsPanelOpen(v84) then
                    PanelManager:OpenPanel(v84);
                end;
            end;

            PlayerGui:SetAttribute("JoinMilestonePanelReady", true);
        end;
    end);

    while Milestones.Parent do
        if u9 <= os.clock() and not u11 then
            request("State", nil, true);
        end;

        task.wait(0.5);
    end;
end;

return v1;