-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local UserInputService = game:GetService("UserInputService");
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local u3 = (function(p1) -- Line: 10, Name: waitForGui
    -- upvalues: LocalPlayer (copy), PlayerGui (copy)
    while LocalPlayer.Parent and (PlayerGui.Parent == LocalPlayer and script.Parent) do
        local v2 = PlayerGui:WaitForChild(p1, 5);

        if v2 then
            return v2;
        end;
    end;

    return nil;
end)("AFKMode");

if not u3 then
    return;
end;

local reconnectTime = u3:WaitForChild("Frame"):WaitForChild("reconnectTime");
local AFKReconnect = ReplicatedStorage:WaitForChild("AFKReconnect");
local os_clock_ret = os.clock();
local u4 = nil;
local u5 = false;
local u6 = 0;
u3.Enabled = false;
u3.ResetOnSpawn = false;

local function registerActivity() -- Line: 37
    -- upvalues: os_clock_ret (ref), u4 (ref), u5 (ref), u3 (copy), AFKReconnect (copy)
    os_clock_ret = os.clock();

    if u4 then
        u4 = nil;
        u5 = false;
        u3.Enabled = false;
        AFKReconnect:FireServer("Cancel");
    end;
end;

UserInputService.InputBegan:Connect(registerActivity);
UserInputService.InputEnded:Connect(registerActivity);
UserInputService.WindowFocused:Connect(function() -- Line: 49
    -- upvalues: os_clock_ret (ref), u4 (ref), u5 (ref), u3 (copy), AFKReconnect (copy)
    os_clock_ret = os.clock();

    if u4 then
        u4 = nil;
        u5 = false;
        u3.Enabled = false;
        AFKReconnect:FireServer("Cancel");
    end;
end);
UserInputService.InputChanged:Connect(function(p7) -- Line: 53
    -- upvalues: os_clock_ret (ref), u4 (ref), u5 (ref), u3 (copy), AFKReconnect (copy)
    if (p7.KeyCode == Enum.KeyCode.Thumbstick1 or p7.KeyCode == Enum.KeyCode.Thumbstick2) and p7.Position.Magnitude < 0.15 then
        return;
    end;

    os_clock_ret = os.clock();

    if u4 then
        u4 = nil;
        u5 = false;
        u3.Enabled = false;
        AFKReconnect:FireServer("Cancel");
    end;
end);
AFKReconnect.OnClientEvent:Connect(function(p8) -- Line: 63
    -- upvalues: u4 (ref), u5 (ref), u6 (ref)
    if p8 == "Retry" and u4 then
        u5 = false;
        u6 = os.clock() + 10;
    end;
end);

while u3.Parent do
    local os_clock_ret2 = os.clock();

    if #UserInputService:GetKeysPressed() > 0 then
        os_clock_ret = os.clock();

        if u4 then
            u4 = nil;
            u5 = false;
            u3.Enabled = false;
            AFKReconnect:FireServer("Cancel");
        end;
    end;

    if not u4 and os_clock_ret2 - os_clock_ret >= 30 then
        u4 = os_clock_ret2 + 900;
        u5 = false;
        u6 = 0;
        reconnectTime.Text = "Reconnecting in 15:00";
        u3.Enabled = true;
        AFKReconnect:FireServer("Start");
    end;

    if u4 then
        local math_ceil_ret = math.ceil(u4 - os_clock_ret2);
        local math_max_ret = math.max(0, math_ceil_ret);
        reconnectTime.Text = "Reconnecting in " .. string.format("%02d:%02d", math.floor(math_max_ret / 60), math_max_ret % 60);

        if math_max_ret == 0 and (not u5 and u6 <= os_clock_ret2) then
            u5 = true;
            AFKReconnect:FireServer("Reconnect");
        end;
    end;

    task.wait(0.1);
end;