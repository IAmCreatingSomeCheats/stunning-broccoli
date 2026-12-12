-- Decompiled with Potassium's decompiler.

local ContextActionService = game:GetService("ContextActionService");
local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local StarterPlayer = game:GetService("StarterPlayer");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local LocalPlayer = Players.LocalPlayer;
local WinterDelivery = ReplicatedStorage:WaitForChild("WinterDelivery");
local SledInput = WinterDelivery:WaitForChild("SledInput");
local SledConfig = require(WinterDelivery.SledConfig);

if not SledConfig.Enabled then
    return;
end;

local u1 = nil;
local u2 = 0;
local u3 = 1 / math.max(1, SledConfig.InputPacketsPerSecond - 3);
local WinterSledControls = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("WinterSledControls", 10);
local u4;

if WinterSledControls then
    u4 = WinterSledControls:FindFirstChild("FlightButtons");
else
    u4 = WinterSledControls;
end;

local u5;

if WinterSledControls then
    u5 = WinterSledControls:FindFirstChild("Keys");
else
    u5 = WinterSledControls;
end;

local StarterPlayerScripts = StarterPlayer.StarterPlayerScripts;
local PanelManager = StarterPlayerScripts:FindFirstChild("PanelManager");
local ShopButtonAnimation = StarterPlayerScripts:FindFirstChild("ShopButtonAnimation");

if PanelManager then
    PanelManager = require(PanelManager);
end;

if ShopButtonAnimation then
    ShopButtonAnimation = require(ShopButtonAnimation);
end;

local Value = Enum.ContextActionPriority.High.Value;
local WinterDelivery2 = workspace:WaitForChild("WinterDelivery");
local SledStations = WinterDelivery2:WaitForChild("SledStations");
local ActiveSleds = WinterDelivery2:WaitForChild("ActiveSleds");
local u6 = {};
local Vector2_zero = Vector2.zero;
local Vector2_zero2 = Vector2.zero;

local function refreshMount(p7, p8) -- Line: 48
    -- upvalues: u1 (ref)
    local v9;

    if u1 == nil or u1.Health <= 0 then
        v9 = false;
    else
        v9 = not u1.Sit;

        if v9 then
            if u1:GetState() == Enum.HumanoidStateType.Seated then
                v9 = false;
            else
                v9 = p8:GetAttribute("WinterSledSeatOccupied") ~= true;
            end;
        end;
    end;

    if p7.Enabled ~= v9 then
        p7.Enabled = v9;
    end;
end;

local function refreshMounts() -- Line: 54
    -- upvalues: u6 (copy), u1 (ref)
    for i, v in u6 do
        local Seat = v.Seat;
        local v10;

        if u1 == nil or u1.Health <= 0 then
            v10 = false;
        else
            v10 = not u1.Sit;

            if v10 then
                if u1:GetState() == Enum.HumanoidStateType.Seated then
                    v10 = false;
                else
                    v10 = Seat:GetAttribute("WinterSledSeatOccupied") ~= true;
                end;
            end;
        end;

        if i.Enabled ~= v10 then
            i.Enabled = v10;
        end;
    end;
end;

local function watchMount(u11) -- Line: 58
    -- upvalues: u6 (copy), u1 (ref)
    if not (u11:IsA("ProximityPrompt") and (u11.Name == "SleighMount" and not u6[u11])) then
        return;
    end;

    local Parent = u11.Parent;

    if not (Parent and (Parent:IsA("Seat") or Parent:IsA("VehicleSeat"))) then
        return;
    end;

    local function refresh() -- Line: 62
        -- upvalues: u11 (copy), Parent (copy), u1 (ref)
        local v12 = u11;
        local v13 = Parent;
        local v14;

        if u1 == nil or u1.Health <= 0 then
            v14 = false;
        else
            v14 = not u1.Sit;

            if v14 then
                if u1:GetState() == Enum.HumanoidStateType.Seated then
                    v14 = false;
                else
                    v14 = v13:GetAttribute("WinterSledSeatOccupied") ~= true;
                end;
            end;
        end;

        if v12.Enabled ~= v14 then
            v12.Enabled = v14;
        end;
    end;

    u6[u11] = {
        Seat = Parent,
        Occupied = Parent:GetAttributeChangedSignal("WinterSledSeatOccupied"):Connect(refresh),
        Enabled = u11:GetPropertyChangedSignal("Enabled"):Connect(refresh)
    };
    local v15;

    if u1 == nil or u1.Health <= 0 then
        v15 = false;
    else
        v15 = not u1.Sit;

        if v15 then
            if u1:GetState() == Enum.HumanoidStateType.Seated then
                v15 = false;
            else
                v15 = Parent:GetAttribute("WinterSledSeatOccupied") ~= true;
            end;
        end;
    end;

    if u11.Enabled ~= v15 then
        u11.Enabled = v15;
    end;
end;

ActiveSleds.DescendantAdded:Connect(watchMount);
ActiveSleds.DescendantRemoving:Connect(function(p16) -- Line: 72
    -- upvalues: u6 (copy)
    local v17 = u6[p16];

    if v17 then
        v17.Occupied:Disconnect();
        v17.Enabled:Disconnect();
        u6[p16] = nil;
    end;
end);
local u18 = 0;
local u19 = false;
local u20 = false;
local u21 = false;
local u22 = false;
local u23 = false;
local u24 = {};
local u25 = 0;
local u26 = 0;
local u27 = {};
local u28 = false;

for _, descendant in ActiveSleds:GetDescendants() do
    watchMount(descendant);
end;

local function floatLabel(p29) -- Line: 82
    -- upvalues: TweenService (copy)
    if p29:IsA("BillboardGui") and p29.Name == "SleighStationLabel" then
        TweenService:Create(p29, TweenInfo.new(1.75, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
            StudsOffsetWorldSpace = p29.StudsOffsetWorldSpace + Vector3.new(0, 0.26, 0)
        }):Play();
    end;
end;

SledStations.DescendantAdded:Connect(floatLabel);

for _, descendant in SledStations:GetDescendants() do
    floatLabel(descendant);
end;

local function stopVertical() -- Line: 93
    -- upvalues: u20 (ref), u21 (ref), u22 (ref), u23 (ref), u24 (copy)
    u20 = false;
    u21 = false;
    u22 = false;
    u23 = false;
    table.clear(u24);
end;

local function clearGamepad() -- Line: 99
    -- upvalues: Vector2_zero (ref), u25 (ref), u26 (ref), Vector2_zero2 (ref), u18 (ref)
    Vector2_zero = Vector2.zero;
    u25 = 0;
    u26 = 0;
    Vector2_zero2 = Vector2.zero;
    u18 = 0;
end;

local function bindButton(p30, u31) -- Line: 105
    -- upvalues: ShopButtonAnimation (copy), u19 (ref), WinterSledControls (copy), u4 (copy), u24 (copy), u22 (ref), u23 (ref)
    if ShopButtonAnimation then
        ShopButtonAnimation.BindBright(p30);
    end;

    p30.InputBegan:Connect(function(p32) -- Line: 109
        -- upvalues: u19 (ref), WinterSledControls (ref), u4 (ref), u24 (ref), u31 (copy), u22 (ref), u23 (ref)
        if u19 and (WinterSledControls.Enabled and (u4.Visible and (p32.UserInputType == Enum.UserInputType.Touch or p32.UserInputType == Enum.UserInputType.MouseButton1))) then
            u24[p32] = u31;

            if u31 > 0 then
                u22 = true;

                return;
            end;

            u23 = true;
        end;
    end);
end;

if u4 then
    local Button = u4.AscendSlot.Button;

    if ShopButtonAnimation then
        ShopButtonAnimation.BindBright(Button);
    end;

    local u33 = 1;
    Button.InputBegan:Connect(function(p34) -- Line: 109
        -- upvalues: u19 (ref), WinterSledControls (copy), u4 (copy), u24 (copy), u33 (copy), u22 (ref), u23 (ref)
        if u19 and (WinterSledControls.Enabled and (u4.Visible and (p34.UserInputType == Enum.UserInputType.Touch or p34.UserInputType == Enum.UserInputType.MouseButton1))) then
            u24[p34] = u33;

            if u33 > 0 then
                u22 = true;

                return;
            end;

            u23 = true;
        end;
    end);
    local Button2 = u4.DescendSlot.Button;

    if ShopButtonAnimation then
        ShopButtonAnimation.BindBright(Button2);
    end;

    local u35 = -1;
    Button2.InputBegan:Connect(function(p36) -- Line: 109
        -- upvalues: u19 (ref), WinterSledControls (copy), u4 (copy), u24 (copy), u35 (copy), u22 (ref), u23 (ref)
        if u19 and (WinterSledControls.Enabled and (u4.Visible and (p36.UserInputType == Enum.UserInputType.Touch or p36.UserInputType == Enum.UserInputType.MouseButton1))) then
            u24[p36] = u35;

            if u35 > 0 then
                u22 = true;

                return;
            end;

            u23 = true;
        end;
    end);
end;

UserInputService.InputEnded:Connect(function(p37) -- Line: 122
    -- upvalues: u24 (copy)
    u24[p37] = nil;
end);
UserInputService.WindowFocusReleased:Connect(function() -- Line: 125
    -- upvalues: u20 (ref), u21 (ref), u22 (ref), u23 (ref), u24 (copy), Vector2_zero (ref), u25 (ref), u26 (ref), Vector2_zero2 (ref), u18 (ref)
    u20 = false;
    u21 = false;
    u22 = false;
    u23 = false;
    table.clear(u24);
    Vector2_zero = Vector2.zero;
    u25 = 0;
    u26 = 0;
    Vector2_zero2 = Vector2.zero;
    u18 = 0;
end);

local function gamepadDrive(p38, p39, p40) -- Line: 130
    -- upvalues: Vector2_zero (ref), SledConfig (copy), Vector2_zero2 (ref), u25 (ref), u26 (ref), u18 (ref)
    local v41 = p39 == Enum.UserInputState.Begin and true or p39 == Enum.UserInputState.Change;

    if p40.KeyCode == Enum.KeyCode.Thumbstick1 then
        local v42;

        if v41 then
            v42 = Vector2.new(p40.Position.X, p40.Position.Y);
        else
            v42 = Vector2.zero;
        end;

        Vector2_zero = v42;

        if Vector2_zero.Magnitude > SledConfig.GamepadDeadzone then
            Vector2_zero2 = Vector2_zero;
        end;
    else
        local v43 = not v41 and 0 or p40.Position.Z;
        local v44 = p39 == Enum.UserInputState.Begin and v43 == 0 and 1 or v43;

        if p40.KeyCode == Enum.KeyCode.ButtonR2 then
            u25 = v44;
        else
            u26 = v44;
        end;

        local v45 = u25 - u26;

        if math.abs(v45) > SledConfig.GamepadDeadzone then
            u18 = v45;
        end;
    end;

    return Enum.ContextActionResult.Sink;
end;

local function gamepadAxis(p46) -- Line: 145
    -- upvalues: SledConfig (copy)
    local GamepadDeadzone = SledConfig.GamepadDeadzone;
    local math_sign_ret = math.sign(p46);
    local v47 = (math.abs(p46) - GamepadDeadzone) / (1 - GamepadDeadzone);

    return math_sign_ret * math.clamp(v47, 0, 1);
end;

local function updateGamepad(p48) -- Line: 150
    -- upvalues: u28 (ref), Vector2_zero (ref), u25 (ref), u26 (ref), Vector2_zero2 (ref), u18 (ref), ContextActionService (copy), gamepadDrive (copy), Value (copy)
    if p48 == u28 then
        return false;
    end;

    u28 = p48;
    Vector2_zero = Vector2.zero;
    u25 = 0;
    u26 = 0;
    Vector2_zero2 = Vector2.zero;
    u18 = 0;

    if p48 then
        ContextActionService:BindActionAtPriority("WinterSledGamepadDrive", gamepadDrive, false, Value, Enum.KeyCode.Thumbstick1, Enum.KeyCode.ButtonR2, Enum.KeyCode.ButtonL2);
    else
        ContextActionService:UnbindAction("WinterSledGamepadDrive");
    end;

    return true;
end;

local function handleVertical(p49, p50) -- Line: 163
    -- upvalues: u20 (ref), u22 (ref), u21 (ref), u23 (ref)
    local v51 = p50 == Enum.UserInputState.Begin;

    if p49 == "WinterSledAscend" then
        u20 = v51;

        if v51 then
            u22 = true;
        end;
    else
        u21 = v51;

        if v51 then
            u23 = true;
        end;
    end;

    return Enum.ContextActionResult.Sink;
end;

local function renderFlightControls() -- Line: 175
    -- upvalues: WinterSledControls (copy), UserInputService (copy), u19 (ref), u28 (ref), u4 (copy), u5 (copy)
    if not WinterSledControls then
        return;
    end;

    local PreferredInput = UserInputService.PreferredInput;
    local v52 = PreferredInput == Enum.PreferredInput.Gamepad;
    local v53 = u19;

    if not v53 then
        if v52 then
            v53 = u28;
        else
            v53 = v52;
        end;
    end;

    WinterSledControls.Enabled = v53;

    if u4 then
        u4.Visible = u19 and PreferredInput == Enum.PreferredInput.Touch;
    end;

    if u5 then
        u5.Visible = v52 and u28 or u19 and PreferredInput == Enum.PreferredInput.KeyboardAndMouse;
        u5.Keyboard.Visible = u19 and not v52;
        local GamepadFlight = u5:FindFirstChild("GamepadFlight");
        local v54;

        if v52 then
            v54 = not (u19 and GamepadFlight);
        else
            v54 = v52;
        end;

        u5.Gamepad.Visible = v54;

        if GamepadFlight then
            if v52 then
                v52 = u19;
            end;

            GamepadFlight.Visible = v52;
        end;
    end;
end;

local function updateFlightControls(p55) -- Line: 194
    -- upvalues: u19 (ref), u20 (ref), u21 (ref), u22 (ref), u23 (ref), u24 (copy), ContextActionService (copy), handleVertical (copy), Value (copy), renderFlightControls (copy)
    if p55 == u19 then
        return;
    end;

    u19 = p55;
    u20 = false;
    u21 = false;
    u22 = false;
    u23 = false;
    table.clear(u24);

    if p55 then
        ContextActionService:BindActionAtPriority("WinterSledAscend", handleVertical, false, Value, Enum.KeyCode.E, Enum.KeyCode.ButtonR1);
        ContextActionService:BindActionAtPriority("WinterSledDescend", handleVertical, false, Value, Enum.KeyCode.Q, Enum.KeyCode.ButtonL1);
    else
        ContextActionService:UnbindAction("WinterSledAscend");
        ContextActionService:UnbindAction("WinterSledDescend");
    end;

    renderFlightControls();
end;

UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function() -- Line: 210
    -- upvalues: UserInputService (copy), u24 (copy), renderFlightControls (copy)
    if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
        table.clear(u24);
    end;

    renderFlightControls();
end);
UserInputService.GamepadDisconnected:Connect(function() -- Line: 214
    -- upvalues: u20 (ref), u21 (ref), u22 (ref), u23 (ref), u24 (copy), Vector2_zero (ref), u25 (ref), u26 (ref), Vector2_zero2 (ref), u18 (ref)
    u20 = false;
    u21 = false;
    u22 = false;
    u23 = false;
    table.clear(u24);
    Vector2_zero = Vector2.zero;
    u25 = 0;
    u26 = 0;
    Vector2_zero2 = Vector2.zero;
    u18 = 0;
end);

local function unbindCharacter() -- Line: 219
    -- upvalues: u27 (copy), u1 (ref), u6 (copy)
    for _, v in u27 do
        v:Disconnect();
    end;

    table.clear(u27);
    u1 = nil;

    for i, v in u6 do
        local Seat = v.Seat;
        local v56;

        if u1 == nil or u1.Health <= 0 then
            v56 = false;
        else
            v56 = not u1.Sit;

            if v56 then
                if u1:GetState() == Enum.HumanoidStateType.Seated then
                    v56 = false;
                else
                    v56 = Seat:GetAttribute("WinterSledSeatOccupied") ~= true;
                end;
            end;
        end;

        if i.Enabled ~= v56 then
            i.Enabled = v56;
        end;
    end;
end;

local function bindCharacter(p57) -- Line: 226
    -- upvalues: LocalPlayer (copy), u27 (copy), u1 (ref), u6 (copy), refreshMounts (copy), u2 (ref), u3 (copy)
    local Humanoid = p57:WaitForChild("Humanoid", 10);

    if p57 == LocalPlayer.Character and Humanoid then
        for _, v in u27 do
            v:Disconnect();
        end;

        table.clear(u27);
        u1 = nil;

        for i, v in u6 do
            local Seat = v.Seat;
            local v58;

            if u1 == nil or u1.Health <= 0 then
                v58 = false;
            else
                v58 = not u1.Sit;

                if v58 then
                    if u1:GetState() == Enum.HumanoidStateType.Seated then
                        v58 = false;
                    else
                        v58 = Seat:GetAttribute("WinterSledSeatOccupied") ~= true;
                    end;
                end;
            end;

            if i.Enabled ~= v58 then
                i.Enabled = v58;
            end;
        end;

        u1 = Humanoid;
        local PropertyChangedSignal = u1:GetPropertyChangedSignal("Sit");
        table.insert(u27, PropertyChangedSignal:Connect(refreshMounts));
        table.insert(u27, u1.StateChanged:Connect(function(p59, p60) -- Line: 232
            -- upvalues: u6 (ref), u1 (ref)
            if p59 == Enum.HumanoidStateType.Seated or p60 == Enum.HumanoidStateType.Seated then
                for i, v in u6 do
                    local Seat = v.Seat;
                    local v61;

                    if u1 == nil or u1.Health <= 0 then
                        v61 = false;
                    else
                        v61 = not u1.Sit;

                        if v61 then
                            if u1:GetState() == Enum.HumanoidStateType.Seated then
                                v61 = false;
                            else
                                v61 = Seat:GetAttribute("WinterSledSeatOccupied") ~= true;
                            end;
                        end;
                    end;

                    if i.Enabled ~= v61 then
                        i.Enabled = v61;
                    end;
                end;
            end;
        end));
        table.insert(u27, u1.Died:Connect(refreshMounts));

        for i, v in u6 do
            local Seat = v.Seat;
            local v62;

            if u1 == nil or u1.Health <= 0 then
                v62 = false;
            else
                v62 = not u1.Sit;

                if v62 then
                    if u1:GetState() == Enum.HumanoidStateType.Seated then
                        v62 = false;
                    else
                        v62 = Seat:GetAttribute("WinterSledSeatOccupied") ~= true;
                    end;
                end;
            end;

            if i.Enabled ~= v62 then
                i.Enabled = v62;
            end;
        end;

        u2 = u3;
    end;
end;

LocalPlayer.CharacterAdded:Connect(bindCharacter);
LocalPlayer.CharacterRemoving:Connect(unbindCharacter);

if LocalPlayer.Character then
    bindCharacter(LocalPlayer.Character);
end;

RunService.Heartbeat:Connect(function(p63) -- Line: 247
    -- upvalues: u1 (ref), PanelManager (copy), UserInputService (copy), GuiService (copy), updateGamepad (copy), updateFlightControls (copy), renderFlightControls (copy), u2 (ref), u3 (copy), u20 (ref), u22 (ref), u21 (ref), u23 (ref), u24 (copy), Vector2_zero (ref), SledConfig (copy), Vector2_zero2 (ref), u25 (ref), u26 (ref), u18 (ref), SledInput (copy)
    local v64 = u1 and u1.SeatPart;
    local v65;

    if u1 == nil then
        v65 = false;
    else
        v65 = u1.Sit;

        if v65 then
            if v64 == nil then
                v65 = false;
            else
                v65 = v64:IsA("VehicleSeat") and v64:GetAttribute("WinterSledDriveEnabled") == true;
            end;
        end;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v66 = PanelManager and PanelManager.isOnePanelOpen or ((UserInputService:GetFocusedTextBox() ~= nil or workspace_CurrentCamera and workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable) and true or GuiService.MenuIsOpen);
    local v67 = UserInputService.PreferredInput == Enum.PreferredInput.Gamepad;
    local v68;

    if v65 then
        v68 = not v66;
    else
        v68 = v65;
    end;

    local v69 = updateGamepad(v68);
    local v70;

    if v65 then
        if v64:GetAttribute("WinterSledPremium") == true then
            v70 = not v66;
        else
            v70 = false;
        end;
    else
        v70 = v65;
    end;

    updateFlightControls(v70);

    if v69 then
        renderFlightControls();
    end;

    if not v65 then
        return;
    end;

    u2 = u2 + p63;

    if u3 <= u2 then
        u2 = u2 % u3;
        local v71 = u20 or u22;
        local v72 = u21 or u23;

        for _, v in u24 do
            if v > 0 then
                v71 = true;
            else
                v72 = true;
            end;
        end;

        u22 = false;
        u23 = false;
        local v73;

        if Vector2_zero.Magnitude > SledConfig.GamepadDeadzone then
            v73 = Vector2_zero;
        else
            v73 = Vector2_zero2;
        end;

        local v74 = u25 - u26;

        if math.abs(v74) <= SledConfig.GamepadDeadzone then
            v74 = u18;
        end;

        Vector2_zero2 = Vector2.zero;
        u18 = 0;

        if v66 then
            SledInput:FireServer(0, 0, 0);

            return;
        end;

        local ThrottleFloat = v64.ThrottleFloat;
        local SteerFloat = v64.SteerFloat;

        if math.abs(v74) <= SledConfig.GamepadDeadzone then
            v74 = v73.Y;
        end;

        local GamepadDeadzone = SledConfig.GamepadDeadzone;
        local math_sign_ret = math.sign(v74);
        local v75 = (math.abs(v74) - GamepadDeadzone) / (1 - GamepadDeadzone);
        local v76 = math_sign_ret * math.clamp(v75, 0, 1);
        local X = v73.X;
        local GamepadDeadzone2 = SledConfig.GamepadDeadzone;
        local math_sign_ret2 = math.sign(X);
        local v77 = (math.abs(X) - GamepadDeadzone2) / (1 - GamepadDeadzone2);
        local v78 = math_sign_ret2 * math.clamp(v77, 0, 1);

        if not (v67 or (v76 ~= 0 or v78 ~= 0)) then
            v78 = SteerFloat;
            v76 = ThrottleFloat;
        end;

        SledInput:FireServer(v76, v78, (v71 and 1 or 0) - (v72 and 1 or 0));
    end;
end);