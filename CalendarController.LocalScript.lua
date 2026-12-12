-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local GuiService = game:GetService("GuiService");
local UserInputService = game:GetService("UserInputService");
local StarterPlayerScripts = game:GetService("StarterPlayer").StarterPlayerScripts;
local LocalPlayer = Players.LocalPlayer;
local AdventCalendarRequest = ReplicatedStorage:WaitForChild("AdventCalendarRequest");
local ShopButtonAnimation = require(StarterPlayerScripts:WaitForChild("ShopButtonAnimation"));
local PanelManager = require(StarterPlayerScripts:WaitForChild("PanelManager"));
local AdventShop = require(StarterPlayerScripts:WaitForChild("AdventShop"));
local script_Parent = script.Parent;
local Calendar = script_Parent.Calendar;
local u1 = {};
local u2 = nil;
local u3 = nil;
local u4 = 0;
local u5 = false;
local u6 = false;
local u7 = false;
local u8 = 0;

local function localOffsetMinutes() -- Line: 25
    local DateTime_now_ret = DateTime.now();
    local v9 = DateTime_now_ret:ToLocalTime();
    local v10 = (DateTime.fromUniversalTime(v9.Year, v9.Month, v9.Day, v9.Hour, v9.Minute, v9.Second).UnixTimestamp - DateTime_now_ret.UnixTimestamp) / 60;

    return math.round(v10);
end;

local function setNotice(p11) -- Line: 34
    -- upvalues: u8 (ref), Calendar (copy)
    u8 = u8 + 1;
    local u12 = u8;
    Calendar.Notice.Text = p11;
    Calendar.Notice.Visible = p11 ~= "";

    if p11 ~= "" then
        task.delay(4, function() -- Line: 40
            -- upvalues: u8 (ref), u12 (copy), Calendar (ref)
            if u8 == u12 then
                Calendar.Notice.Visible = false;
            end;
        end);
    end;
end;

local function syncClaimableReward(p13) -- Line: 48
    -- upvalues: u3 (ref), script_Parent (copy)
    local v14 = u3 and u3.currentDay or 0;

    if v14 <= 0 or (u3.claimed[tostring(v14)] or p13 >= u3.todayEndsAt) then
        v14 = nil;
    end;

    if script_Parent:GetAttribute("ClaimableRewardDay") ~= v14 then
        script_Parent:SetAttribute("ClaimableRewardDay", v14);
    end;

    return v14;
end;

local function renderTimer(p15, p16) -- Line: 57
    -- upvalues: u3 (ref), Calendar (copy), AdventShop (copy)
    if not u3 then
        Calendar.Status.Text = "DECEMBER 1–24";
        Calendar.Timer.Text = "Loading calendar…";

        return;
    end;

    if p16 then
        Calendar.Status.Text = string.format("OPEN NOW: DAY %d", p16);
        Calendar.Timer.Text = "Closes in " .. AdventShop.FormatTime(u3.todayEndsAt - p15);

        return;
    end;

    if u3.nextDay > 0 then
        Calendar.Status.Text = string.format("NEXT UP: DAY %d", u3.nextDay);
        Calendar.Timer.Text = "Opens in " .. AdventShop.FormatTime(u3.nextAt - p15);

        return;
    end;

    Calendar.Status.Text = "CALENDAR COMPLETE";
    Calendar.Timer.Text = "Vault claims closed";
end;

local function setDoorOpen(p17, p18) -- Line: 76
    p17.RewardWell.Visible = p18;
    p17.OpenWing.Visible = p18;
    p17.ClosedDoor.Visible = not p18;
end;

local function animateDoor(p19) -- Line: 82
    -- upvalues: TweenService (copy)
    p19.RewardWell.Visible = true;
    local ClosedDoor = p19.ClosedDoor;
    local OpenWing = p19.OpenWing;

    if not ClosedDoor.Visible then
        p19.RewardWell.Visible = true;
        p19.OpenWing.Visible = true;
        p19.ClosedDoor.Visible = false;

        return;
    end;

    local Size = ClosedDoor.Size;
    local Size2 = OpenWing.Size;
    local Position = OpenWing.Position;
    ClosedDoor.FaceScale.Scale = 1;
    ClosedDoor.AnchorPoint = Vector2.zero;
    ClosedDoor.Position = UDim2.fromScale(0, 0);
    local v20 = TweenService:Create(ClosedDoor, TweenInfo.new(0.19, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Size = UDim2.fromScale(0.045, 1)
    });
    v20.Completed:Once(function() -- Line: 99
        -- upvalues: ClosedDoor (copy), Size (copy), OpenWing (copy), TweenService (ref), Position (copy), Size2 (copy)
        ClosedDoor.Visible = false;
        ClosedDoor.Size = Size;
        OpenWing.Size = UDim2.fromScale(0.055, 0.99);
        OpenWing.Position = UDim2.fromScale(0.075, 0.003);
        OpenWing.Visible = true;
        TweenService:Create(OpenWing, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Position = Position,
            Size = Size2
        }):Play();
    end);
    v20:Play();
end;

local function updateSlots(p21, p22) -- Line: 113
    -- upvalues: u3 (ref), u1 (copy), PanelManager (copy), Calendar (copy), animateDoor (copy), AdventShop (copy), LocalPlayer (copy)
    local v23 = p22 or u3.nextDay;
    local v24 = 0;

    for i, v in u1 do
        local v25 = u3.claimed[tostring(i)] == true;

        if v25 then
            local bit32_lshift_ret = bit32.lshift(1, i - 1);
            v24 = bit32.bor(v24, bit32_lshift_ret);
        end;

        if i == p21 and (v25 and PanelManager:IsPanelOpen(Calendar)) then
            animateDoor(v);
        else
            v.RewardWell.Visible = v25;
            v.OpenWing.Visible = v25;
            v.ClosedDoor.Visible = not v25;
        end;

        local v26;

        if u3.currentDay == 0 then
            v26 = u3.nextDay == 0;
        else
            v26 = false;
        end;

        local v27;

        if i == p22 then
            v27 = true;
        elseif v25 then
            v27 = AdventShop.Get(i) ~= nil;
        else
            v27 = v25;
        end;

        local v28 = not v25;

        if v28 then
            if not v26 then
                if u3.currentDay > 0 then
                    v26 = i < u3.currentDay;
                else
                    v26 = false;
                end;
            end;
        else
            v26 = v28;
        end;

        v.Missed.Visible = v26;
        local v29;

        if i == v23 then
            v29 = not v25;
        else
            v29 = false;
        end;

        v.ClosedDoor.NextHighlight.Visible = v29;
        v.Hit.Interactable = v27;
        v.Hit.Selectable = v27;
    end;

    LocalPlayer:SetAttribute("AdventCalendarClaimedDoors", v24);
end;

local function updateState(p30, p31) -- Line: 135
    -- upvalues: u3 (ref), AdventShop (copy), syncClaimableReward (copy), updateSlots (copy), renderTimer (copy)
    if typeof(p30) ~= "table" or (typeof(p30.claimed) ~= "table" or typeof(p30.serverNow) ~= "number") then
        return false;
    end;

    u3 = p30;
    AdventShop.Update(p30.expiresAt);
    local ServerTimeNow = workspace:GetServerTimeNow();
    local v32 = syncClaimableReward(ServerTimeNow);
    updateSlots(p31, v32);
    renderTimer(ServerTimeNow, v32);

    return true;
end;

local function refreshState() -- Line: 148
    -- upvalues: u6 (ref), u5 (ref), AdventCalendarRequest (copy), updateState (copy), u4 (ref)
    if u6 or u5 then
        return;
    end;

    u6 = true;
    local InvokeServer = AdventCalendarRequest.InvokeServer;
    local DateTime_now_ret = DateTime.now();
    local v33 = DateTime_now_ret:ToLocalTime();
    local v34 = (DateTime.fromUniversalTime(v33.Year, v33.Month, v33.Day, v33.Hour, v33.Minute, v33.Second).UnixTimestamp - DateTime_now_ret.UnixTimestamp) / 60;
    local math_round_ret = math.round(v34);
    local success, result = pcall(InvokeServer, AdventCalendarRequest, "State", math_round_ret);
    u6 = false;

    if success and updateState(result) then
        u4 = time() + 2;

        return;
    end;

    u4 = time() + 5;
end;

local function calendarIsVisible() -- Line: 162
    -- upvalues: script_Parent (copy), Calendar (copy), PanelManager (copy)
    local v35 = script_Parent.Enabled and Calendar.Visible and PanelManager:IsPanelOpen(Calendar);

    return v35;
end;

local function confirmTutorialVisit() -- Line: 166
    -- upvalues: u7 (ref), LocalPlayer (copy), script_Parent (copy), Calendar (copy), PanelManager (copy), AdventCalendarRequest (copy)
    if not u7 and LocalPlayer:GetAttribute("TutorialAwaitingAdvent") == true then
        local v36 = script_Parent.Enabled and Calendar.Visible and PanelManager:IsPanelOpen(Calendar);

        if v36 then
            u7 = true;
            task.defer(function() -- Line: 172
                -- upvalues: AdventCalendarRequest (ref), u7 (ref)
                pcall(AdventCalendarRequest.InvokeServer, AdventCalendarRequest, "TutorialVisit");
                u7 = false;
            end);
        end;
    end;
end;

local function updateDim() -- Line: 178
    -- upvalues: script_Parent (copy), Calendar (copy), PanelManager (copy), confirmTutorialVisit (copy)
    local v37 = script_Parent.Enabled and Calendar.Visible and PanelManager:IsPanelOpen(Calendar);
    script_Parent.Dim.Visible = v37;
    script_Parent.Dim.Modal = v37;

    if v37 then
        confirmTutorialVisit();
    end;
end;

PanelManager:BindOpenFunctionToPanel(Calendar, function() -- Line: 189
    -- upvalues: u2 (ref), GuiService (copy), UserInputService (copy), Calendar (copy), refreshState (copy)
    u2 = GuiService.SelectedObject;

    if UserInputService.GamepadEnabled then
        GuiService.SelectedObject = Calendar.Close;
    end;

    task.defer(refreshState);
end);
Calendar:GetPropertyChangedSignal("Visible"):Connect(updateDim);
script_Parent:GetPropertyChangedSignal("Enabled"):Connect(updateDim);
LocalPlayer:GetAttributeChangedSignal("TutorialAwaitingAdvent"):Connect(confirmTutorialVisit);
PanelManager.CurrentPanelChanged:Connect(function(p38, p39) -- Line: 199
    -- upvalues: Calendar (copy), script_Parent (copy), PanelManager (copy), confirmTutorialVisit (copy), GuiService (copy), u2 (ref), u8 (ref)
    if p38 == Calendar or p39 == Calendar then
        local v40 = script_Parent.Enabled and Calendar.Visible and PanelManager:IsPanelOpen(Calendar);
        script_Parent.Dim.Visible = v40;
        script_Parent.Dim.Modal = v40;

        if v40 then
            confirmTutorialVisit();
        end;
    end;

    if p39 == Calendar then
        local SelectedObject = GuiService.SelectedObject;

        if SelectedObject and SelectedObject:IsDescendantOf(Calendar) then
            local v41;

            if p38 == nil and (u2 and u2.Parent) then
                v41 = u2;
            else
                v41 = nil;
            end;

            GuiService.SelectedObject = v41;
        end;

        u2 = nil;
        u8 = u8 + 1;
        Calendar.Notice.Text = "";
        Calendar.Notice.Visible = false;
    end;
end);
local u42 = {
    Loading = "The calendar is still loading. Try again shortly.",
    Outside = "Step into the calendar area to open a vault.",
    NeedTimeZone = "Your time zone is still loading. Try again shortly.",
    InvalidTimeZone = "Could not read your device’s time zone.",
    WrongDay = "That vault is no longer available today.",
    AlreadyClaimed = "You already opened that vault.",
    RateLimited = "Try again in a moment."
};

local function activateDoor(u43) -- Line: 221
    -- upvalues: u3 (ref), u6 (ref), u5 (ref), PanelManager (copy), Calendar (copy), AdventShop (copy), syncClaimableReward (copy), AdventCalendarRequest (copy), u8 (ref), updateState (copy), u42 (copy)
    if not u3 or (u6 or (u5 or not PanelManager:IsPanelOpen(Calendar))) then
        return;
    end;

    if u3.claimed[tostring(u43)] then
        AdventShop.Open(u43);

        return;
    end;

    if syncClaimableReward(workspace:GetServerTimeNow()) ~= u43 then
        return;
    end;

    u5 = true;
    local success, result = pcall(AdventCalendarRequest.InvokeServer, AdventCalendarRequest, "Claim", u43);
    u5 = false;

    if success and typeof(result) == "table" then
        local v44 = result.ok == true;
        updateState(result, v44 and u43 and u43 or nil);

        if v44 then
            if AdventShop.Get(u43) and PanelManager:IsPanelOpen(Calendar) then
                task.delay(0.46, function() -- Line: 242
                    -- upvalues: PanelManager (ref), Calendar (ref), AdventShop (ref), u43 (copy)
                    if PanelManager:IsPanelOpen(Calendar) then
                        AdventShop.Open(u43);
                    end;
                end);
            end;
        else
            local v45 = u42[result.reason] or "Could not open this vault. Try again.";
            u8 = u8 + 1;
            local u46 = u8;
            Calendar.Notice.Text = v45;
            Calendar.Notice.Visible = v45 ~= "";

            if v45 ~= "" then
                task.delay(4, function() -- Line: 40
                    -- upvalues: u8 (ref), u46 (copy), Calendar (ref)
                    if u8 == u46 then
                        Calendar.Notice.Visible = false;
                    end;
                end);

                return;
            end;
        end;

        return;
    end;

    u8 = u8 + 1;
    local u47 = u8;
    Calendar.Notice.Text = "Could not reach the calendar. Try again.";
    Calendar.Notice.Visible = true;
    task.delay(4, function() -- Line: 40
        -- upvalues: u8 (ref), u47 (copy), Calendar (ref)
        if u8 == u47 then
            Calendar.Notice.Visible = false;
        end;
    end);
end;

local function closeCalendar() -- Line: 185
    -- upvalues: PanelManager (copy), Calendar (copy)
    if PanelManager:IsPanelOpen(Calendar) then
        PanelManager:CloseCurrentPanel();
    end;
end;

for i = 1, 24 do
    local u48 = Calendar.Doors[string.format("Day%02d", i)];
    u1[i] = u48;
    u48.Hit.Interactable = false;
    ShopButtonAnimation.Bind(u48.Hit, {
        Center = true,

        OnActivate = function() -- Line: 254, Name: OnActivate
            -- upvalues: activateDoor (copy), i (copy)
            activateDoor(i);
        end
    });
    local ClosedDoor = u48.ClosedDoor;

    local function reflectButtonMotion() -- Line: 260
        -- upvalues: ClosedDoor (copy), u5 (ref), u3 (ref), i (copy), u48 (copy)
        if not ClosedDoor.Visible or (u5 or u3 and u3.claimed[tostring(i)]) then
            return;
        end;

        local Scale = u48.Hit.ButtonScale.Scale;
        ClosedDoor.AnchorPoint = Vector2.new(0.5, 0.5);
        ClosedDoor.Position = UDim2.fromScale(0.5, 0.5);
        ClosedDoor.FaceScale.Scale = Scale;
    end;

    u48.Hit.ButtonScale:GetPropertyChangedSignal("Scale"):Connect(reflectButtonMotion);
    local _ = i;
end;

ShopButtonAnimation.Bind(Calendar.Close, {
    Center = true,
    OnActivate = closeCalendar
});
Calendar.Close.ButtonScale:GetPropertyChangedSignal("Scale"):Connect(function() -- Line: 273
    -- upvalues: Calendar (copy)
    Calendar.CloseVisual.Motion.Scale = Calendar.Close.ButtonScale.Scale;
end);
AdventShop.Changed:Connect(function() -- Line: 285, Name: refreshOfferButtons
    -- upvalues: u3 (ref), u1 (copy), AdventShop (copy)
    if not u3 then
        return;
    end;

    for i, v in u1 do
        if u3.claimed[tostring(i)] then
            local v49 = AdventShop.Get(i) ~= nil;
            v.Hit.Interactable = v49;
            v.Hit.Selectable = v49;
        end;
    end;
end);
LocalPlayer:GetAttributeChangedSignal("AdventCalendarInZone"):Connect(function() -- Line: 277, Name: updateZone
    -- upvalues: LocalPlayer (copy), PanelManager (copy), Calendar (copy)
    if LocalPlayer:GetAttribute("AdventCalendarInZone") == true then
        if not PanelManager:IsPanelOpen(Calendar) then
            PanelManager:OpenPanel(Calendar);
        end;
    elseif PanelManager:IsPanelOpen(Calendar) then
        PanelManager:CloseCurrentPanel();
    end;
end);
task.defer(refreshState);

if LocalPlayer:GetAttribute("AdventCalendarInZone") == true then
    if not PanelManager:IsPanelOpen(Calendar) then
        PanelManager:OpenPanel(Calendar);
    end;
elseif PanelManager:IsPanelOpen(Calendar) then
    PanelManager:CloseCurrentPanel();
end;

while script_Parent.Parent do
    task.wait(1);
    local ServerTimeNow = workspace:GetServerTimeNow();
    local v50 = syncClaimableReward(ServerTimeNow);

    if Calendar.Visible then
        renderTimer(ServerTimeNow, v50);
    end;

    local v51 = u3 and (u3.nextAt or 0) or 0;
    local v52 = u3 and (u3.todayEndsAt or 0) or 0;
    local v53;

    if v52 > 0 and v52 <= ServerTimeNow then
        v53 = true;
    elseif v51 > 0 then
        v53 = v51 <= ServerTimeNow;
    else
        v53 = false;
    end;

    if u4 <= time() and (not u3 or v53) then
        refreshState();
    end;

    confirmTutorialVisit();
end;