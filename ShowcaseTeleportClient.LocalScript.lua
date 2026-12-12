-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local LocalPlayer = Players.LocalPlayer;
local Showcase = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Sidebar"):WaitForChild("Frame"):WaitForChild("UGCShopSlot"):WaitForChild("ShowcaseSlot"):WaitForChild("Showcase");
local ShowcaseTeleport = ReplicatedStorage:WaitForChild("ShowcaseTeleport");
require(script.Parent:WaitForChild("ShopButtonAnimation")).Bind(Showcase, {
    Center = true,
    HoverBrightness = 0.19
});
local u1 = false;

local function faceShowcase(p2: userdata, p3) -- Line: 20
    -- upvalues: RunService (copy), LocalPlayer (copy)
    local HumanoidRootPart = p2:FindFirstChild("HumanoidRootPart");
    local v4 = p2:FindFirstChildOfClass("Humanoid");

    if not (HumanoidRootPart and (HumanoidRootPart:IsA("BasePart") and v4)) then
        return;
    end;

    local v5 = os.clock() + 1.2;

    while true do
        RunService.RenderStepped:Wait();

        if LocalPlayer.Character ~= p2 then
            break;
        end;

        if (HumanoidRootPart.Position - p3.Position).Magnitude <= 5 or v5 <= os.clock() then
            if (HumanoidRootPart.Position - p3.Position).Magnitude > 5 then
                return;
            end;

            local workspace_CurrentCamera = workspace.CurrentCamera;

            if not (workspace_CurrentCamera and (v4.Health > 0 and workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable)) then
                return;
            end;

            local v6 = HumanoidRootPart.Position + Vector3.new(0, 1.5, 0);
            local v7 = v6 - p3.LookVector * 14 + Vector3.new(0, 4, 0);
            workspace_CurrentCamera.CameraSubject = v4;
            workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
            workspace_CurrentCamera.CFrame = CFrame.lookAt(v7, v6);
            workspace_CurrentCamera.Focus = CFrame.new(v6);

            return;
        end;
    end;
end;

Showcase.Activated:Connect(function() -- Line: 41
    -- upvalues: u1 (ref), ShowcaseTeleport (copy), faceShowcase (copy)
    if u1 then
        return;
    end;

    u1 = true;
    local v8, v9, v10 = pcall(function() -- Line: 44
        -- upvalues: ShowcaseTeleport (ref)
        return ShowcaseTeleport:InvokeServer();
    end);

    if v8 and (typeof(v9) == "Instance" and (v9:IsA("Model") and typeof(v10) == "CFrame")) then
        faceShowcase(v9, v10);
    end;

    u1 = false;
end);