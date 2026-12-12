-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local TweenInfo_new_ret = TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.In);
local TweenInfo_new_ret3 = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local PlayerGui = game:GetService("Players").LocalPlayer.PlayerGui;
local Whoosh = game:GetService("SoundService"):WaitForChild("Whoosh");
local GemCounter = PlayerGui:WaitForChild("GemCounter"):WaitForChild("GemCounter");
local SkillPointCounter = PlayerGui.GemCounter:WaitForChild("SkillPointCounter");
local GemNotifications = PlayerGui.GemCounter:WaitForChild("GemNotifications");
local SkillPointNotifications = PlayerGui.GemCounter:WaitForChild("SkillPointNotifications");
local Frame = PlayerGui:WaitForChild("Sidebar"):WaitForChild("Frame");
local SpinUI = PlayerGui:WaitForChild("SpinUI");
local SideBar = SpinUI:WaitForChild("SideBar");
local RollButton = SpinUI:WaitForChild("RollButton");
local Milestones = PlayerGui:WaitForChild("Milestones");
local Progress = Milestones:WaitForChild("Progress");
local DoubleTime = Milestones:WaitForChild("DoubleTime");
local u1 = {};

for _, v in pairs({
    GemCounter,
    SkillPointCounter,
    GemNotifications,
    SkillPointNotifications,
    Frame,
    SideBar
}) do
    v:SetAttribute("OriginalXScalePosition", v.Position.X.Scale);
end;

for _, v in pairs({ RollButton, Progress, DoubleTime }) do
    v:SetAttribute("OriginalYScalePosition", v.Position.Y.Scale);
end;

local u2 = 0;
local u3 = nil;
local u4 = 0;
local u5 = {};
local u6 = {};
local u7 = {};
local u8 = {};
local u9 = {};
local u10 = {};
local u11 = {};
local u12 = {};
local BindableEvent = Instance.new("BindableEvent");
local BindableEvent2 = Instance.new("BindableEvent");
local u13 = nil;
u1.PanelStateChanged = BindableEvent.Event;
u1.CurrentPanelChanged = BindableEvent2.Event;
u1.isOnePanelOpen = false;

local function setPanelState(p14) -- Line: 47
    -- upvalues: u1 (copy), BindableEvent (copy), u13 (ref), u3 (ref), BindableEvent2 (copy)
    if u1.isOnePanelOpen ~= p14 then
        u1.isOnePanelOpen = p14;
        BindableEvent:Fire(p14);
    end;

    if u13 ~= u3 then
        local v15 = u13;
        u13 = u3;
        BindableEvent2:Fire(u13, v15);
    end;
end;

local function tweenHudPosition(u16, p17) -- Line: 59
    -- upvalues: u10 (copy), TweenService (copy), TweenInfo_new_ret3 (copy)
    local v18 = u10[u16];

    if v18 then
        u10[u16] = nil;
        v18:Cancel();
    end;

    local u19 = TweenService:Create(u16, TweenInfo_new_ret3, {
        Position = p17
    });
    u10[u16] = u19;
    u19.Completed:Once(function() -- Line: 67
        -- upvalues: u10 (ref), u16 (copy), u19 (copy)
        if u10[u16] == u19 then
            u10[u16] = nil;
        end;
    end);
    u19:Play();
end;

local function hideHud() -- Line: 75
    -- upvalues: GemCounter (copy), SkillPointCounter (copy), GemNotifications (copy), SkillPointNotifications (copy), Frame (copy), tweenHudPosition (copy), SideBar (copy), RollButton (copy), Progress (copy), DoubleTime (copy)
    for _, v in pairs({
        GemCounter,
        SkillPointCounter,
        GemNotifications,
        SkillPointNotifications,
        Frame
    }) do
        tweenHudPosition(v, UDim2.fromScale(-0.2, v.Position.Y.Scale));
    end;

    tweenHudPosition(SideBar, UDim2.fromScale(1.3, SideBar.Position.Y.Scale));
    tweenHudPosition(RollButton, UDim2.fromScale(RollButton.Position.X.Scale, 1.3));

    for _, v in { Progress, DoubleTime } do
        tweenHudPosition(v, UDim2.new(v.Position.X.Scale, v.Position.X.Offset, -0.3, 0));
    end;
end;

local function restoreHud() -- Line: 86
    -- upvalues: u2 (ref), GemCounter (copy), SkillPointCounter (copy), GemNotifications (copy), SkillPointNotifications (copy), Frame (copy), SideBar (copy), tweenHudPosition (copy), RollButton (copy), Progress (copy), DoubleTime (copy)
    if u2 > 0 then
        return;
    end;

    for _, v in pairs({
        GemCounter,
        SkillPointCounter,
        GemNotifications,
        SkillPointNotifications,
        Frame,
        SideBar
    }) do
        tweenHudPosition(v, UDim2.fromScale(v:GetAttribute("OriginalXScalePosition"), v.Position.Y.Scale));
    end;

    tweenHudPosition(RollButton, UDim2.fromScale(RollButton.Position.X.Scale, RollButton:GetAttribute("OriginalYScalePosition")));

    for _, v in { Progress, DoubleTime } do
        tweenHudPosition(v, UDim2.new(v.Position.X.Scale, v.Position.X.Offset, v:GetAttribute("OriginalYScalePosition"), 0));
    end;
end;

local function cancelPanelTween(p20) -- Line: 98
    -- upvalues: u9 (copy)
    local v21 = u9[p20];

    if v21 then
        u9[p20] = nil;
        v21:Cancel();
    end;
end;

local function isExternalPanelVisible(p22, p23) -- Line: 106
    -- upvalues: PlayerGui (copy)
    local Screen = p23.Screen;
    local v24 = Screen.Enabled and (p22.Visible and p22:IsDescendantOf(Screen)) and Screen:IsDescendantOf(PlayerGui);

    return v24;
end;

local function requestExternalClose(p25, p26) -- Line: 112
    -- upvalues: u3 (ref), u7 (copy), PlayerGui (copy)
    local v27 = u3;
    local v28 = u7[v27];

    if v28 then
        local Screen = v28.Screen;
        local v29 = Screen.Enabled and (v27.Visible and v27:IsDescendantOf(Screen)) and Screen:IsDescendantOf(PlayerGui);

        if v29 then
            v28.NextPanel = p25;
            v28.NoTween = p26;

            if not v28.RequestClose() then
                v28.NextPanel = nil;
            end;

            return true;
        end;
    end;

    return false;
end;

local function closePanel(u30, p31) -- Line: 125
    -- upvalues: u9 (copy), u8 (copy), u7 (copy), u6 (copy), u11 (copy), u12 (copy), TweenInfo_new_ret2 (copy), TweenService (copy), u3 (ref), Whoosh (copy)
    local v32 = u9[u30];

    if v32 then
        u9[u30] = nil;
        v32:Cancel();
    end;

    for _, v in pairs(u8) do
        v(p31);
    end;

    local v33 = u7[u30];

    if not v33 then
        if u6[u30] then
            u11[u30] = true;
            local success, result = pcall(u6[u30]);
            u11[u30] = nil;
            u12[u30] = os.clock() + TweenInfo_new_ret2.Time;

            if not success then
                error(result, 0);

                return;
            end;
        else
            local u34 = TweenService:Create(u30:WaitForChild("UIScale"), TweenInfo_new_ret2, {
                Scale = 0
            });
            u9[u30] = u34;
            u34.Completed:Once(function(p35) -- Line: 146
                -- upvalues: u9 (ref), u30 (copy), u34 (copy), u3 (ref)
                if u9[u30] ~= u34 then
                    return;
                end;

                u9[u30] = nil;

                if p35 == Enum.PlaybackState.Completed and u3 ~= u30 then
                    u30.Visible = false;
                end;
            end);
            u34:Play();
            Whoosh:Play();
        end;

        return;
    end;

    v33.NextPanel = nil;
    v33.NoTween = nil;
end;

function u1.BindOpenFunctionToPanel(p36, p37, p38) -- Line: 158
    -- upvalues: u5 (copy)
    u5[p37] = p38;
end;

function u1.BindCloseFunctionToPanel(p39, p40, p41) -- Line: 162
    -- upvalues: u6 (copy)
    u6[p40] = p41;
end;

function u1.OnPanelClose(p42, p43) -- Line: 166
    -- upvalues: u8 (copy)
    table.insert(u8, p43);
end;

function u1.IsPanelOpen(p44, p45) -- Line: 170
    -- upvalues: u1 (copy), u3 (ref)
    return u1.isOnePanelOpen and u3 == p45;
end;

function u1.CloseCurrentPanel(p46) -- Line: 174
    -- upvalues: u3 (ref), u7 (copy), PlayerGui (copy), u4 (ref), u1 (copy), BindableEvent (copy), u13 (ref), BindableEvent2 (copy), restoreHud (copy), closePanel (copy)
    local v47 = u3;
    local v48 = u3;
    local v49 = u7[v48];
    local v50;

    if v49 then
        local Screen = v49.Screen;
        local v51 = Screen.Enabled and (v48.Visible and v48:IsDescendantOf(Screen)) and Screen:IsDescendantOf(PlayerGui);

        if v51 then
            v49.NextPanel = nil;
            v49.NoTween = nil;

            if v49.RequestClose() then
                v50 = true;
            else
                v49.NextPanel = nil;
                v50 = true;
            end;
        else
            v50 = false;
        end;
    else
        v50 = false;
    end;

    if v50 then
        return v47;
    end;

    u4 = u4 + 1;
    u3 = nil;

    if u1.isOnePanelOpen ~= false then
        u1.isOnePanelOpen = false;
        BindableEvent:Fire(false);
    end;

    if u13 ~= u3 then
        local v52 = u13;
        u13 = u3;
        BindableEvent2:Fire(u13, v52);
    end;

    if v47 then
        restoreHud();
        closePanel(v47, false);
    end;

    return v47;
end;

function u1.OpenPanel(p53: table, u54: userdata, p55: boolean) -- Line: 187
    -- upvalues: u7 (copy), PlayerGui (copy), u2 (ref), u3 (ref), u1 (copy), u4 (ref), BindableEvent (copy), u13 (ref), BindableEvent2 (copy), hideHud (copy), closePanel (copy), TweenInfo_new_ret2 (copy), u11 (copy), u12 (copy), u9 (copy), u5 (copy), TweenService (copy), TweenInfo_new_ret (copy), Whoosh (copy)
    local v56 = u7[u54];

    if v56 then
        local Screen = v56.Screen;
        local v57 = Screen.Enabled and (u54.Visible and u54:IsDescendantOf(Screen)) and Screen:IsDescendantOf(PlayerGui);

        if not v57 then
            return;
        end;
    elseif u2 > 0 then
        return;
    end;

    if u3 == u54 then
        u1:CloseCurrentPanel();

        return;
    end;

    local v58 = u3;
    local v59 = u7[v58];
    local v60;

    if v59 then
        local Screen = v59.Screen;
        local v61 = Screen.Enabled and (v58.Visible and v58:IsDescendantOf(Screen)) and Screen:IsDescendantOf(PlayerGui);

        if v61 then
            v59.NextPanel = u54;
            v59.NoTween = p55;

            if v59.RequestClose() then
                v60 = true;
            else
                v59.NextPanel = nil;
                v60 = true;
            end;
        else
            v60 = false;
        end;
    else
        v60 = false;
    end;

    if v60 then
        return;
    end;

    u4 = u4 + 1;
    local v62 = u4;
    local v63 = u3;
    local isOnePanelOpen = u1.isOnePanelOpen;
    u3 = u54;

    if u1.isOnePanelOpen ~= true then
        u1.isOnePanelOpen = true;
        BindableEvent:Fire(true);
    end;

    if u13 ~= u3 then
        local v64 = u13;
        u13 = u3;
        BindableEvent2:Fire(u13, v64);
    end;

    if not isOnePanelOpen then
        hideHud();
    end;

    if v63 then
        local v65 = u7[v63] ~= nil;
        closePanel(v63, true);

        if v62 ~= u4 then
            return;
        end;

        if not v65 then
            task.wait(TweenInfo_new_ret2.Time);

            if v62 ~= u4 then
                return;
            end;
        end;
    end;

    while u11[u54] do
        task.wait();

        if v62 ~= u4 then
            return;
        end;
    end;

    local v66 = u12[u54];

    if v66 and os.clock() < v66 then
        task.wait(v66 - os.clock());

        if v62 ~= u4 then
            return;
        end;
    end;

    u12[u54] = nil;
    local v67 = u9[u54];

    if v67 then
        u9[u54] = nil;
        v67:Cancel();
    end;

    if u5[u54] then
        u5[u54]();

        if v62 ~= u4 then
            return;
        end;
    end;

    if not (p55 or v56) then
        local u68 = TweenService:Create(u54:WaitForChild("UIScale"), TweenInfo_new_ret, {
            Scale = 1
        });
        u9[u54] = u68;
        u54.Visible = true;
        u68.Completed:Once(function() -- Line: 240
            -- upvalues: u9 (ref), u54 (copy), u68 (copy)
            if u9[u54] == u68 then
                u9[u54] = nil;
            end;
        end);
        u68:Play();
        Whoosh:Play();
    end;
end;

function u1.BindExternalPanel(p69: table, u70: userdata, u71: userdata, p72: function) -- Line: 249
    -- upvalues: u7 (copy), PlayerGui (copy), u3 (ref), u1 (copy), u2 (ref)
    if u7[u70] then
        return;
    end;

    local u73 = {
        Screen = u71,
        RequestClose = p72
    };
    u7[u70] = u73;

    local function update() -- Line: 254
        -- upvalues: u70 (copy), u73 (copy), PlayerGui (ref), u3 (ref), u1 (ref), u2 (ref)
        local v74 = u70;
        local Screen = u73.Screen;
        local v75 = Screen.Enabled and (v74.Visible and v74:IsDescendantOf(Screen)) and Screen:IsDescendantOf(PlayerGui);

        if v75 then
            if u3 == u70 then
                return;
            end;

            u1:OpenPanel(u70, true);

            if u2 > 0 and u3 == u70 then
                u1:CloseCurrentPanel();
            end;
        elseif u3 == u70 then
            local NextPanel = u73.NextPanel;
            u73.NextPanel = nil;

            if u2 == 0 and (NextPanel and NextPanel:IsDescendantOf(PlayerGui)) then
                u1:OpenPanel(NextPanel, u73.NoTween);

                return;
            end;

            u1:CloseCurrentPanel();
        end;
    end;

    local u76 = u70:GetPropertyChangedSignal("Visible"):Connect(update);
    local u77 = u71:GetPropertyChangedSignal("Enabled"):Connect(update);
    local u78 = nil;
    u78 = u70.AncestryChanged:Connect(function() -- Line: 275
        -- upvalues: u70 (copy), u71 (copy), PlayerGui (ref), u76 (copy), u77 (copy), u78 (ref), update (copy), u7 (ref)
        if u70:IsDescendantOf(u71) and u71:IsDescendantOf(PlayerGui) then
            return;
        end;

        u76:Disconnect();
        u77:Disconnect();
        u78:Disconnect();
        update();
        u7[u70] = nil;
    end);
    update();
end;

function u1.SuspendHud(p79) -- Line: 288
    -- upvalues: u2 (ref), u4 (ref), u3 (ref), u7 (copy), u1 (copy), BindableEvent (copy), u13 (ref), BindableEvent2 (copy), closePanel (copy), hideHud (copy), restoreHud (copy)
    u2 = u2 + 1;

    if u2 == 1 then
        u4 = u4 + 1;
        local u80 = u3;

        if u7[u80] then
            task.defer(function() -- Line: 294
                -- upvalues: u2 (ref), u3 (ref), u80 (copy), u1 (ref)
                if u2 > 0 and u3 == u80 then
                    u1:CloseCurrentPanel();
                end;
            end);
        else
            u3 = nil;

            if u1.isOnePanelOpen ~= false then
                u1.isOnePanelOpen = false;
                BindableEvent:Fire(false);
            end;

            if u13 ~= u3 then
                local v81 = u13;
                u13 = u3;
                BindableEvent2:Fire(u13, v81);
            end;

            if u80 then
                task.defer(function() -- Line: 302
                    -- upvalues: closePanel (ref), u80 (copy)
                    closePanel(u80, true);
                end);
            end;
        end;

        hideHud();
    end;

    local u82 = false;

    return function() -- Line: 307
        -- upvalues: u82 (ref), u2 (ref), u1 (ref), restoreHud (ref)
        if u82 then
            return;
        end;

        u82 = true;
        u2 = math.max(0, u2 - 1);

        if u2 == 0 and not u1.isOnePanelOpen then
            restoreHud();
        end;
    end;
end;

return u1;