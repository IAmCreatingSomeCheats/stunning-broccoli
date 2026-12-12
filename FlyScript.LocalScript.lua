-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local StarterPlayer = game:GetService("StarterPlayer");
local UserInputService = game:GetService("UserInputService");
local GamepassOwnership = require(ReplicatedStorage:WaitForChild("GamepassOwnership"));
local PurchaseIds = require(ReplicatedStorage:WaitForChild("PurchaseIds"));
local LocalPlayer = Players.LocalPlayer;
local script_Parent = script.Parent;
local Fly = PurchaseIds.Fly;
local E = Enum.KeyCode.E;
local u1 = {
    Enum.HumanoidStateType.Running,
    Enum.HumanoidStateType.Climbing,
    Enum.HumanoidStateType.FallingDown,
    Enum.HumanoidStateType.Freefall
};
local u2 = false;

local function initializeFlight() -- Line: 28
    -- upvalues: u2 (ref), script_Parent (copy), StarterPlayer (copy), u1 (copy), RunService (copy), UserInputService (copy), E (copy), LocalPlayer (copy)
    if u2 or not script_Parent.Parent then
        return;
    end;

    u2 = true;
    local NotificationSystem = require(StarterPlayer.StarterPlayerScripts:WaitForChild("NotificationSystem"));
    local Humanoid = script_Parent:WaitForChild("Humanoid");
    local HumanoidRootPart = script_Parent:WaitForChild("HumanoidRootPart");
    local u3 = script:WaitForChild("BodyVelocity"):Clone();
    local u4 = script:WaitForChild("BodyGyro"):Clone();
    local Flymoving = script:WaitForChild("Flymoving");
    u3.Parent = script_Parent;
    u4.Parent = script_Parent;

    local function loadAnimation(p5, p6) -- Line: 41
        -- upvalues: Humanoid (copy)
        if p5 == "" then
            return nil;
        end;

        local Animation = Instance.new("Animation");
        Animation.Name = p6;
        Animation.AnimationId = p5;
        local success, result = pcall(function() -- Line: 46
            -- upvalues: Humanoid (ref), Animation (copy)
            return Humanoid:WaitForChild("Animator"):LoadAnimation(Animation);
        end);
        Animation:Destroy();

        if success then
            return result;
        end;

        warn(p6 .. " animation could not load: " .. tostring(result));

        return nil;
    end;

    local u7 = nil;
    local u8 = nil;
    local Sound = Instance.new("Sound");
    Sound.Name = "Sound1";
    Sound.SoundId = "rbxassetid://3308152153";
    Sound.Parent = HumanoidRootPart;
    local u9 = nil;
    local u10 = {};
    local u11 = nil;
    local u12 = nil;
    local u13 = nil;
    local u14 = Vector3.new(0, 0, 1);

    local function updateFlight(p15) -- Line: 68
        -- upvalues: u14 (ref), u4 (copy), Humanoid (copy), u3 (copy), Flymoving (copy), u7 (copy), u8 (copy), Sound (copy)
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v16 = Vector3.new(0, 0, 0);

        if workspace_CurrentCamera then
            local LookVector = workspace_CurrentCamera.CFrame.LookVector;
            local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);

            if Vector3_new_ret.Magnitude > 0.001 then
                u14 = Vector3_new_ret.Unit;
            end;

            local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), u14);
            u4.CFrame = CFrame_lookAt_ret;
            local MoveDirection = Humanoid.MoveDirection;

            if MoveDirection.Magnitude > 0 then
                local v17 = CFrame_lookAt_ret:VectorToObjectSpace(MoveDirection);
                v16 = workspace_CurrentCamera.CFrame:VectorToWorldSpace(v17.Unit) * 350;
            end;
        end;

        u3.Velocity = u3.Velocity:Lerp(v16, 1 - math.exp(-10 * p15));
        local v18 = v16 ~= Vector3.new(0, 0, 0);

        if Flymoving.Value == v18 then
            return;
        end;

        Flymoving.Value = v18;

        if v18 then
            if u7 then
                u7:Stop();
            end;

            if u8 then
                u8:Play();
            end;

            Sound:Play();

            return;
        end;

        if u8 then
            u8:Stop();
        end;

        if u7 then
            u7:Play();
        end;

        Sound:Stop();
    end;

    local function stopFlight() -- Line: 100
        -- upvalues: u9 (ref), u3 (copy), script_Parent (ref), u4 (copy), Flymoving (copy), u7 (copy), u8 (copy), Sound (copy), u12 (ref), u13 (ref), u1 (ref), Humanoid (copy), u10 (copy), u11 (ref)
        if not u9 then
            return;
        end;

        u9:Disconnect();
        u9 = nil;
        u3.Parent = script_Parent;
        u4.Parent = script_Parent;
        Flymoving.Value = false;

        if u7 then
            u7:Stop();
        end;

        if u8 then
            u8:Stop();
        end;

        Sound:Stop();

        if u12 and u12.Parent then
            u12.Volume = u13;
        end;

        u12 = nil;

        for _, v in u1 do
            Humanoid:SetStateEnabled(v, u10[v]);
        end;

        if not Humanoid.PlatformStand then
            Humanoid.AutoRotate = u11;
        end;

        if Humanoid.Health > 0 and not (Humanoid.Sit or Humanoid.PlatformStand) then
            local v19;

            if Humanoid.FloorMaterial == Enum.Material.Air then
                v19 = Enum.HumanoidStateType.Freefall;
            else
                v19 = Enum.HumanoidStateType.Running;
            end;

            Humanoid:ChangeState(v19);
        end;
    end;

    local function startFlight() -- Line: 123
        -- upvalues: Humanoid (copy), HumanoidRootPart (copy), u11 (ref), u1 (ref), u10 (copy), u12 (ref), u13 (ref), u14 (ref), updateFlight (copy), u3 (copy), u4 (copy), u7 (copy), Flymoving (copy), u9 (ref), RunService (ref)
        if Humanoid.Health <= 0 or (Humanoid.Sit or (Humanoid.PlatformStand or not HumanoidRootPart.Parent)) then
            return false;
        end;

        u11 = Humanoid.AutoRotate;
        Humanoid.AutoRotate = false;

        for _, v in u1 do
            u10[v] = Humanoid:GetStateEnabled(v);
            Humanoid:SetStateEnabled(v, false);
        end;

        u12 = HumanoidRootPart:FindFirstChild("Running");

        if u12 and u12:IsA("Sound") then
            u13 = u12.Volume;
            u12.Volume = 0;
        else
            u12 = nil;
        end;

        local LookVector = HumanoidRootPart.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
        u14 = Vector3_new_ret.Magnitude <= 0.001 and Vector3.new(-0, -0, -1) or Vector3_new_ret.Unit;
        updateFlight(0);
        u3.Velocity = Vector3.new(0, 0, 0);
        u3.Parent = HumanoidRootPart;
        u4.Parent = HumanoidRootPart;
        Humanoid:ChangeState(Enum.HumanoidStateType.Flying);

        if u7 and not Flymoving.Value then
            u7:Play(0.1, 1, 1);
        end;

        u9 = RunService.PreSimulation:Connect(updateFlight);

        return true;
    end;

    local u22 = UserInputService.InputBegan:Connect(function(p20, p21) -- Line: 152
        -- upvalues: E (ref), u9 (ref), stopFlight (copy), NotificationSystem (copy), startFlight (copy)
        if p21 or p20.KeyCode ~= E then
            return;
        end;

        if not u9 then
            if startFlight() then
                NotificationSystem:SendNotification("Flying enabled. Press E to toggle.", 1);
            end;

            return;
        end;

        stopFlight();
        NotificationSystem:SendNotification("Flying disabled. Press E to toggle.", 1);
    end);
    Humanoid.Died:Connect(stopFlight);
    Humanoid.Seated:Connect(function(p23) -- Line: 162
        -- upvalues: stopFlight (copy)
        if p23 then
            stopFlight();
        end;
    end);
    Humanoid:GetPropertyChangedSignal("PlatformStand"):Connect(function() -- Line: 165
        -- upvalues: Humanoid (copy), stopFlight (copy)
        if Humanoid.PlatformStand then
            stopFlight();
        end;
    end);
    local u24 = nil;
    u24 = LocalPlayer.CharacterRemoving:Connect(function(p25) -- Line: 169
        -- upvalues: script_Parent (ref), stopFlight (copy), u22 (copy), u24 (ref)
        if p25 ~= script_Parent then
            return;
        end;

        stopFlight();
        u22:Disconnect();
        u24:Disconnect();
    end);
end;

local success, result = pcall(GamepassOwnership.OwnsUserId, LocalPlayer.UserId, Fly);

if LocalPlayer.UserId == 7101628074 or success and result then
    initializeFlight();
else
    local u26 = nil;
    u26 = ReplicatedStorage:WaitForChild("GamepassOwnershipChanged").OnClientEvent:Connect(function(p27) -- Line: 182
        -- upvalues: Fly (copy), GamepassOwnership (copy), LocalPlayer (copy), u26 (ref), initializeFlight (copy)
        if p27 ~= Fly then
            return;
        end;

        local success2, result2 = pcall(GamepassOwnership.Owns, LocalPlayer, p27);

        if success2 and result2 then
            u26:Disconnect();
            initializeFlight();
        end;
    end);
    local u28 = nil;
    u28 = LocalPlayer.CharacterRemoving:Connect(function(p29) -- Line: 191
        -- upvalues: script_Parent (copy), u26 (ref), u28 (ref)
        if p29 == script_Parent then
            u26:Disconnect();
            u28:Disconnect();
        end;
    end);
end;