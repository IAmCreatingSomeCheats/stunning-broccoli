-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TextChatService = game:GetService("TextChatService");
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
task.wait(5);
local TextChannels = TextChatService:FindFirstChild("TextChannels");

if TextChannels then
    TextChannels = TextChannels:FindFirstChild("RBXGeneral");
end;

if TextChannels then
    TextChannels:DisplaySystemMessage("Welcome, press R to ragdoll!👋");
end;

task.wait(5);
local GroupService = game:GetService("GroupService");
local success, result = pcall(function() -- Line: 15
    -- upvalues: LocalPlayer (copy)
    return LocalPlayer:IsInGroupAsync(934682899);
end);

if success and not result then
    pcall(function() -- Line: 20
        -- upvalues: GroupService (copy)
        return GroupService:PromptJoinAsync(934682899);
    end);
end;

PlayerGui:SetAttribute("JoinGroupPromptReady", true);