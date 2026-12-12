-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TextChatService = game:GetService("TextChatService");
local ChatTagConfig = require(ReplicatedStorage:WaitForChild("ChatTagConfig"));

if not ChatTagConfig.Enabled then
    return;
end;

function TextChatService.OnIncomingMessage(p1: userdata) -- Line: 12
    -- upvalues: Players (copy), ChatTagConfig (copy)
    local TextSource = p1.TextSource;

    if not TextSource then
        return nil;
    end;

    local PlayerByUserId = Players:GetPlayerByUserId(TextSource.UserId);

    if not PlayerByUserId then
        return nil;
    end;

    local Attribute = PlayerByUserId:GetAttribute(ChatTagConfig.AttributeName);

    if typeof(Attribute) ~= "string" or Attribute == "" then
        return nil;
    end;

    local TextChatMessageProperties = Instance.new("TextChatMessageProperties");
    TextChatMessageProperties.PrefixText = Attribute .. " " .. p1.PrefixText;

    return TextChatMessageProperties;
end;