-- Decompiled with Potassium's decompiler.

local Constants = require(script.Parent.Parent:WaitForChild("Shared"):WaitForChild("Constants"));
local TEXT = Constants.TEXT;
local success, result = pcall(require, script.Parent:FindFirstChild("Localization"));

local function localize(p1: any, p2: table?) -- Line: 9
    -- upvalues: success (copy), result (copy), Constants (copy)
    if success and type(result) == "table" then
        return result.get(p1, p2);
    end;

    return Constants.fillText(p1.source, p2);
end;

local v3 = {};
local Color3_fromRGB_ret = Color3.fromRGB(30, 40, 80);
local Color3_fromRGB_ret2 = Color3.fromRGB(50, 100, 255);
local Color3_fromRGB_ret3 = Color3.fromRGB(60, 60, 70);
local Color3_fromRGB_ret4 = Color3.fromRGB(120, 120, 130);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 255, 255);
local Color3_fromRGB_ret6 = Color3.fromRGB(180, 180, 190);
local Color3_fromRGB_ret7 = Color3.fromRGB(140, 140, 155);
local u4 = {
    Unavailable = {
        transparency = 0,
        active = false,
        text = TEXT.UNAVAILABLE,
        backgroundColor = Color3_fromRGB_ret3,
        textColor = Color3_fromRGB_ret4
    },
    WatchAd = {
        transparency = 0,
        active = true,
        text = TEXT.WATCH_AD,
        backgroundColor = Color3_fromRGB_ret2,
        textColor = Color3_fromRGB_ret5
    },
    Claimed = {
        transparency = 0,
        active = false,
        text = TEXT.CLAIMED,
        backgroundColor = Color3_fromRGB_ret,
        textColor = Color3_fromRGB_ret6
    },
    Cooldown = {
        transparency = 0,
        active = false,
        text = TEXT.NEXT_REWARD_TIMER,
        parameters = {
            time = "--:--"
        },
        backgroundColor = Color3_fromRGB_ret,
        textColor = Color3_fromRGB_ret7
    }
};

local function isTextObject(p5: userdata) -- Line: 61
    return p5:IsA("TextLabel") or (p5:IsA("TextButton") or p5:IsA("TextBox"));
end;

function v3.apply(p6: userdata?, p7: string) -- Line: 66
    -- upvalues: u4 (copy), success (copy), result (copy), Constants (copy)
    if not (p6 and p6:IsA("GuiObject")) then
        return;
    end;

    local v8 = u4[p7];

    if not v8 then
        warn("[SingleAdRewardHUD/ButtonStates] Unknown state:", p7);

        return;
    end;

    local v9 = p6:FindFirstChildOfClass("TextLabel");

    if v9 then
        local text = v8.text;
        local parameters = v8.parameters;
        local v10;

        if success and type(result) == "table" then
            v10 = result.get(text, parameters);
        else
            v10 = Constants.fillText(text.source, parameters);
        end;

        v9.Text = v10;
        v9.TextColor3 = v8.textColor;

        if p6:IsA("TextLabel") or (p6:IsA("TextButton") or p6:IsA("TextBox")) then
            p6.Text = "";
        end;
    elseif p6:IsA("TextLabel") or (p6:IsA("TextButton") or p6:IsA("TextBox")) then
        local text = v8.text;
        local parameters = v8.parameters;
        local v11;

        if success and type(result) == "table" then
            v11 = result.get(text, parameters);
        else
            v11 = Constants.fillText(text.source, parameters);
        end;

        p6.Text = v11;
        p6.TextColor3 = v8.textColor;
    end;

    p6.BackgroundColor3 = v8.backgroundColor;
    p6.BackgroundTransparency = v8.transparency;
    p6.Active = v8.active;

    if p6:IsA("GuiButton") then
        p6.AutoButtonColor = v8.active;
    end;
end;

return v3;