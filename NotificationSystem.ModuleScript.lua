-- Decompiled with Potassium's decompiler.

local v1 = {};
local LocalPlayer = game:GetService("Players").LocalPlayer;
local TweenService = game:GetService("TweenService");
local PlayerGui = LocalPlayer.PlayerGui;
local notificationFrame = PlayerGui:WaitForChild("Shop"):WaitForChild("notificationFrame");
local notification = notificationFrame:WaitForChild("notification");
local GemNotifications = PlayerGui:WaitForChild("GemCounter"):WaitForChild("GemNotifications");
local Sample = GemNotifications:WaitForChild("Sample");
local SkillPointNotifications = PlayerGui:WaitForChild("GemCounter"):WaitForChild("SkillPointNotifications");
local Sample2 = SkillPointNotifications:WaitForChild("Sample");

function v1.SendNotification(p2: table, u3: string, u4: number) -- Line: 12
    -- upvalues: notification (copy), notificationFrame (copy)
    task.spawn(function() -- Line: 13
        -- upvalues: u3 (copy), u4 (copy), notification (ref), notificationFrame (ref)
        print(u3, u4);
        local v5 = notification:Clone();
        v5:WaitForChild("notification").Text = u3;
        v5.Visible = true;
        v5.Parent = notificationFrame;
        task.wait(u4);
        v5.Visible = false;
        v5:Destroy();
    end);
end;

local function FormatNumber(p6) -- Line: 25
    local v7 = tostring(p6);
    local v8 = v7:match("%.(%d+)");

    if v8 and #v8 > 2 then
        return string.format("%.2f", p6);
    end;

    return v7;
end;

local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.In);

function v1.SendGems(p9: table, u10: number) -- Line: 38
    -- upvalues: Sample (copy), TweenService (copy), TweenInfo_new_ret (copy), GemNotifications (copy), TweenInfo_new_ret2 (copy)
    task.spawn(function() -- Line: 39
        -- upvalues: Sample (ref), TweenService (ref), TweenInfo_new_ret (ref), u10 (copy), GemNotifications (ref), TweenInfo_new_ret2 (ref)
        local u11 = Sample:Clone();
        local UIScale = u11:WaitForChild("UIScale");
        local v12 = TweenService:Create(UIScale, TweenInfo_new_ret, {
            Scale = 1
        });
        UIScale.Scale = 0;

        if u10 >= 0 then
            local v13 = u10;
            local v14 = tostring(v13);
            local v15 = v14:match("%.(%d+)");

            if v15 and #v15 > 2 then
                v14 = string.format("%.2f", v13);
            end;

            u11.Text = "+" .. v14;
        else
            local v16 = u10;
            local v17 = tostring(v16);
            local v18 = v17:match("%.(%d+)");

            if v18 and #v18 > 2 then
                v17 = string.format("%.2f", v16);
            end;

            u11.Text = v17;
        end;

        local math_random_ret = math.random(1, 3);

        if math_random_ret == 1 then
            u11.TextXAlignment = Enum.TextXAlignment.Left;
        elseif math_random_ret == 2 then
            u11.TextXAlignment = Enum.TextXAlignment.Center;
        else
            u11.TextXAlignment = Enum.TextXAlignment.Right;
        end;

        u11.Visible = true;
        u11.Parent = GemNotifications;
        v12:Play();
        task.wait(3.5);
        local v19 = TweenService:Create(u11, TweenInfo_new_ret2, {
            TextTransparency = 1
        });
        local v20 = TweenService:Create(u11:WaitForChild("UIStroke"), TweenInfo_new_ret2, {
            Transparency = 1
        });
        v20.Completed:Connect(function() -- Line: 65
            -- upvalues: u11 (copy)
            u11.Visible = false;
            u11:Destroy();
        end);
        v19:Play();
        v20:Play();
    end);
end;

function v1.SendSkillPoints(p21: table, u22: number) -- Line: 74
    -- upvalues: Sample2 (copy), TweenService (copy), TweenInfo_new_ret (copy), SkillPointNotifications (copy), TweenInfo_new_ret2 (copy)
    task.spawn(function() -- Line: 75
        -- upvalues: Sample2 (ref), TweenService (ref), TweenInfo_new_ret (ref), u22 (copy), SkillPointNotifications (ref), TweenInfo_new_ret2 (ref)
        local u23 = Sample2:Clone();
        local UIScale = u23:WaitForChild("UIScale");
        local v24 = TweenService:Create(UIScale, TweenInfo_new_ret, {
            Scale = 1
        });
        UIScale.Scale = 0;

        if u22 >= 0 then
            u23.Text = "+" .. u22;
        else
            u23.Text = u22;
        end;

        local math_random_ret = math.random(1, 3);

        if math_random_ret == 1 then
            u23.TextXAlignment = Enum.TextXAlignment.Left;
        elseif math_random_ret == 2 then
            u23.TextXAlignment = Enum.TextXAlignment.Center;
        else
            u23.TextXAlignment = Enum.TextXAlignment.Right;
        end;

        u23.Visible = true;
        u23.Parent = SkillPointNotifications;
        v24:Play();
        task.wait(3.5);
        local v25 = TweenService:Create(u23, TweenInfo_new_ret2, {
            TextTransparency = 1
        });
        local v26 = TweenService:Create(u23:WaitForChild("UIStroke"), TweenInfo_new_ret2, {
            Transparency = 1
        });
        v26.Completed:Connect(function() -- Line: 101
            -- upvalues: u23 (copy)
            u23.Visible = false;
            u23:Destroy();
        end);
        v25:Play();
        v26:Play();
    end);
end;

return v1;