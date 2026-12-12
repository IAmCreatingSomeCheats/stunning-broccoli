-- Decompiled with Potassium's decompiler.

local LocalPlayer = game:GetService("Players").LocalPlayer;

if LocalPlayer.UserId == 11182992407 or LocalPlayer.UserId == 7101628074 then
    local PlayerGui = LocalPlayer.PlayerGui;
    local StarterGui = game:GetService("StarterGui");
    local TextChatService = game:GetService("TextChatService");
    local Players = game:GetService("Players");
    local TextChatCommand = Instance.new("TextChatCommand");
    TextChatCommand.Name = "HelpCommand";
    TextChatCommand.PrimaryAlias = "!toggleUI";
    TextChatCommand.Parent = TextChatService;
    local u1 = {};
    TextChatCommand.Triggered:Connect(function(p2, p3) -- Line: 15
        -- upvalues: Players (copy), PlayerGui (copy), u1 (copy), StarterGui (copy)
        local PlayerByUserId = Players:GetPlayerByUserId(p2.UserId);

        if not PlayerByUserId then
            return;
        end;

        print(PlayerByUserId.Name .. " used !toggleUI");

        for _, child in pairs(PlayerGui:GetChildren()) do
            if child:IsA("ScreenGui") then
                if u1[child] then
                    child.Enabled = u1[child];
                    u1[child] = not u1[child];
                else
                    u1[child] = child.Enabled;
                    child.Enabled = false;
                end;
            end;
        end;

        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, not StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Backpack));
    end);
end;