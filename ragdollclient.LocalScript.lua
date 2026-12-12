-- Decompiled with Potassium's decompiler.

repeat
    task.wait(0.1);
until script.Parent.Parent.Parent:IsA("Player");

repeat
    task.wait(0.1);
until script.Parent.Parent.Parent.Character:FindFirstChild("Humanoid");

local Character = game.Players.LocalPlayer.Character;
local Humanoid = Character:WaitForChild("Humanoid");
local variables = script.Parent:WaitForChild("variables");
local ragdoll = variables:WaitForChild("ragdoll");
local ragdollonclient = variables:WaitForChild("ragdollonclient");
local events = script.Parent:WaitForChild("events");
local variableserver = events:WaitForChild("variableserver");
events:WaitForChild("resetclient");
local functions = script.Parent:WaitForChild("functions");
local remoteragdoll = functions:WaitForChild("remoteragdoll");
local remoteragdollvelocity = functions:WaitForChild("remoteragdollvelocity");

function killRagdoll(p1)
    if string.match(p1.Name, "\'s Ragdoll") then
        local Humanoid2 = p1:WaitForChild("Humanoid");
        Humanoid2.Health = 1;
        Humanoid2.Health = 0;
    end;
end;

for _, child in pairs(workspace:GetChildren()) do
    killRagdoll(child);
end;

workspace.ChildAdded:Connect(function(p2) -- Line: 32
    killRagdoll(p2);
end);

function remoteragdoll.OnClientInvoke(p3, p4) -- Line: 36
    -- upvalues: Humanoid (copy), Character (copy), ragdollonclient (copy)
    if p3 then
        Humanoid.PlatformStand = true;
        Humanoid.AutoRotate = false;

        for _, v in pairs(Humanoid:GetPlayingAnimationTracks()) do
            if v.Name ~= "DummyAnim" and v.Animation.AnimationId ~= "rbxassetid://0" then
                v:Stop(0);
            end;
        end;

        if p4 then
            Character.HumanoidRootPart.Velocity = p4;
        end;

        ragdollonclient.Value = true;

        return;
    end;

    Humanoid.PlatformStand = false;
    Humanoid:ChangeState(Enum.HumanoidStateType.GettingUp);
    Humanoid.AutoRotate = true;
    ragdollonclient.Value = false;

    for _, child in pairs(Character:GetChildren()) do
        if child:IsA("BasePart") then
            child.Velocity = Vector3.new(0, 0, 0);
            child.RotVelocity = Vector3.new(0, 0, 0);
        end;
    end;
end;

function remoteragdollvelocity.OnClientInvoke(p5) -- Line: 65
    -- upvalues: Character (copy)
    Character.HumanoidRootPart.Velocity = p5;
end;

game:GetService("ContextActionService"):BindAction("RagdollToggle", function(p6, p7) -- Line: 69
    -- upvalues: ragdoll (copy), variableserver (copy)
    if p7 == Enum.UserInputState.Begin then
        ragdoll.Value = not ragdoll.Value;
        variableserver:FireServer("ragdoll", ragdoll.Value);

        if ragdoll.Value == true then
        end;
    end;
end, true, Enum.KeyCode.R);
game:GetService("ContextActionService"):SetTitle("RagdollToggle", "Ragdoll");
game:GetService("ContextActionService"):SetPosition("RagdollToggle", UDim2.new(1, -110, 0, 15));
script.Parent.events.variableserver.OnClientEvent:Connect(function() -- Line: 84
    -- upvalues: variableserver (copy), ragdoll (copy)
    variableserver:FireServer("ragdoll", ragdoll.Value);
end);