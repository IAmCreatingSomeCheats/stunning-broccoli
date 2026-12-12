-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local v1 = {};
local u2 = { "Ultra", "Golden", "Astra" };

function v1.Bind(u3: userdata, p4: any, u5: function, p6: userdata?) -- Line: 9
    -- upvalues: u2 (copy), TweenService (copy), RunService (copy)
    local TextButton = u3:WaitForChild("TextButton");
    local Themes = TextButton:WaitForChild("Themes");
    local u7 = {};
    local u8 = {};

    for _, v in u2 do
        local v9 = Themes:WaitForChild(v);
        table.insert(u7, v9);
        local v10 = TextButton:WaitForChild(v .. "Outline");
        table.insert(u8, v10);
    end;

    local Attribute = u3:GetAttribute("CycleSeconds");
    local Attribute2 = u3:GetAttribute("TransitionSeconds");
    local u11 = type(Attribute) ~= "number" and 5 or math.max(1, Attribute);
    local u12 = type(Attribute2) ~= "number" and 0.6 or math.max(0.1, Attribute2);
    local u13 = 1;
    local u14 = 0;
    local u15 = nil;
    local u16 = false;
    local u17 = false;
    local u18 = false;
    local u19 = true;
    local u20 = {};
    local u21 = {};

    local function connect(p22: userdata, p23: any) -- Line: 28
        -- upvalues: u20 (copy)
        table.insert(u20, p22:Connect(p23));
    end;

    local function nextIndex() -- Line: 32
        -- upvalues: u13 (ref), u2 (ref)
        return u13 % #u2 + 1;
    end;

    function u21.GetCurrentKind() -- Line: 36
        -- upvalues: u2 (ref), u15 (ref), u13 (ref)
        local v24;

        if u15 and u15 >= 0.5 then
            v24 = u13 % #u2 + 1;
        else
            v24 = u13;
        end;

        return u2[v24];
    end;

    local function render() -- Line: 40
        -- upvalues: u13 (ref), u2 (ref), u15 (ref), TweenService (ref), u7 (copy), u8 (copy), u3 (copy), u21 (copy)
        local v25 = u13 % #u2 + 1;
        local v26 = not u15 and 0 or TweenService:GetValue(u15, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);

        for i, v in u7 do
            local v27;

            if i == u13 then
                v27 = 1 - v26;
            else
                v27 = i ~= v25 and 0 or v26;
            end;

            v.Visible = v27 > 0;
            v.GroupTransparency = 1 - v27;
            u8[i].Transparency = 1 - v27;
        end;

        u3:SetAttribute("DisplayedRoll", u21.GetCurrentKind());
    end;

    local function isVisible() -- Line: 52
        -- upvalues: u3 (copy)
        local v28 = u3;

        while v28 do
            if v28:IsA("GuiObject") and not v28.Visible then
                return false;
            end;

            if v28:IsA("ScreenGui") and not v28.Enabled then
                return false;
            end;

            v28 = v28.Parent;
        end;

        return true;
    end;

    local function step(p29: number) -- Line: 62
        -- upvalues: u19 (ref), isVisible (copy), u14 (ref), u15 (ref), u12 (ref), u13 (ref), u2 (ref), render (copy), u16 (ref), u17 (ref), u18 (ref), u11 (ref)
        if not u19 then
            return;
        end;

        if not isVisible() then
            u14 = 0;

            return;
        end;

        if not u15 then
            if not (u16 or (u17 or u18)) then
                u14 = u14 + p29;

                if u11 <= u14 then
                    u15 = 0;
                end;
            end;

            return;
        end;

        u15 = math.min(1, u15 + p29 / u12);

        if u15 >= 1 then
            u13 = u13 % #u2 + 1;
            u15 = nil;
            u14 = 0;
        end;

        render();
    end;

    function u21.Activate() -- Line: 78
        -- upvalues: u19 (ref), u21 (copy), u15 (ref), u13 (ref), u2 (ref), u14 (ref), render (copy), u5 (copy)
        if not u19 then
            return;
        end;

        local CurrentKind = u21.GetCurrentKind();

        if u15 and u15 >= 0.5 then
            u13 = u13 % #u2 + 1;
        end;

        u15 = nil;
        u14 = 0;
        render();
        u5(CurrentKind);
    end;

    function u21.Destroy() -- Line: 88
        -- upvalues: u19 (ref), u20 (copy)
        if not u19 then
            return;
        end;

        u19 = false;

        for _, v in u20 do
            v:Disconnect();
        end;

        table.clear(u20);
    end;

    table.insert(u20, u3.MouseEnter:Connect(function() -- Line: 95
        -- upvalues: u16 (ref), u14 (ref)
        u16 = true;
        u14 = 0;
    end));
    table.insert(u20, u3.MouseLeave:Connect(function() -- Line: 96
        -- upvalues: u16 (ref), u18 (ref)
        u16 = false;
        u18 = false;
    end));
    table.insert(u20, TextButton.SelectionGained:Connect(function() -- Line: 97
        -- upvalues: u17 (ref), u14 (ref)
        u17 = true;
        u14 = 0;
    end));
    table.insert(u20, TextButton.SelectionLost:Connect(function() -- Line: 98
        -- upvalues: u17 (ref), u18 (ref)
        u17 = false;
        u18 = false;
    end));
    table.insert(u20, TextButton.InputBegan:Connect(function(p30: userdata) -- Line: 99
        -- upvalues: u18 (ref)
        if p30.UserInputType == Enum.UserInputType.MouseButton1 or p30.UserInputType == Enum.UserInputType.Touch then
            u18 = true;
        end;
    end));
    table.insert(u20, TextButton.InputEnded:Connect(function(p31: userdata) -- Line: 104
        -- upvalues: u18 (ref), u14 (ref)
        if p31.UserInputType == Enum.UserInputType.MouseButton1 or p31.UserInputType == Enum.UserInputType.Touch then
            u18 = false;
            u14 = 0;
        end;
    end));
    table.insert(u20, u3.Destroying:Connect(u21.Destroy));
    table.insert(u20, (p6 or RunService.Heartbeat):Connect(step));
    p4(u3, u21.Activate);
    render();

    return u21;
end;

return v1;