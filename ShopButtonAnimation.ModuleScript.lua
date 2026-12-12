-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = setmetatable({}, {
    __mode = "k"
});
local TweenInfo_new_ret = TweenInfo.new(0.13, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local Vector2_new_ret = Vector2.new(0.5, 0.5);
local Color3_new_ret = Color3.new(1, 1, 1);

local function brighten(p3, p4) -- Line: 8
    -- upvalues: Color3_new_ret (copy)
    local v5 = {};

    for _, v in p3.Keypoints do
        table.insert(v5, ColorSequenceKeypoint.new(v.Time, v.Value:Lerp(Color3_new_ret, p4)));
    end;

    return ColorSequence.new(v5);
end;

function u1.SetPalette(p6, p7, p8) -- Line: 16
    -- upvalues: u2 (copy)
    local v9 = u2[p6];

    if v9 then
        v9.SetPalette(p7, p8);

        return;
    end;

    p6.BackgroundColor3 = p7;
    local v10 = p6:FindFirstChildOfClass("UIGradient");

    if v10 and p8 then
        v10.Color = p8;
    end;
end;

function u1.Bind(u11, p12) -- Line: 27
    -- upvalues: u2 (copy), Vector2_new_ret (copy), Color3_new_ret (copy), brighten (copy), TweenInfo_new_ret (copy)
    local v13 = u2[u11];

    if v13 then
        return v13.Cleanup;
    end;

    local u14 = p12 or {};
    local u15 = u14.TweenService or game:GetService("TweenService");
    local v16 = u14.InputService or game:GetService("UserInputService");
    local ButtonScale = u11:FindFirstChild("ButtonScale");
    assert(ButtonScale, "Animated shop button requires ButtonScale");
    local Scale = ButtonScale.Scale;
    local u17 = u11:FindFirstChildOfClass("UIGradient");
    local BackgroundColor3 = u11.BackgroundColor3;
    u17 = u17;
    local u18;

    if u17 then
        u18 = u17.Color;
    else
        u18 = u17;
    end;

    local u19 = u14.HoverBrightness or 0;
    local u20 = u14.Center or u19 > 0;
    local u21 = false;
    local u22 = false;
    local u23 = false;
    local u24 = true;
    local u25 = nil;
    local u26 = {};
    local Position = u11.Position;
    local u27 = Position;
    local u28 = u14.Center and u11.AnchorPoint ~= Vector2_new_ret;

    local function connect(p29, p30) -- Line: 51
        -- upvalues: u26 (copy)
        table.insert(u26, p29:Connect(p30));
    end;

    local function isInteractive() -- Line: 55
        -- upvalues: u11 (copy), u20 (copy)
        return u11.Active and (not u20 or u11.Interactable and u11.Visible);
    end;

    local function positionAroundCenter() -- Line: 59
        -- upvalues: u11 (copy), u27 (ref), Position (ref), ButtonScale (copy), Scale (copy), Vector2_new_ret (ref)
        if u11.Position ~= u27 then
            Position = u11.Position;
        end;

        local v31 = Position;
        local Parent = u11.Parent;

        if Parent and (Parent:IsA("GuiObject") and (ButtonScale.Scale > 0 and ButtonScale.Scale ~= Scale)) then
            local AbsoluteSize = Parent.AbsoluteSize;

            if AbsoluteSize.X > 0 and AbsoluteSize.Y > 0 then
                local v32 = (Vector2_new_ret - u11.AnchorPoint) * u11.AbsoluteSize * (Scale / ButtonScale.Scale - 1);
                v31 = v31 + UDim2.fromScale(v32.X / AbsoluteSize.X, v32.Y / AbsoluteSize.Y);
            end;
        end;

        u27 = v31;

        if u11.Position ~= v31 then
            u11.Position = v31;
        end;
    end;

    local function renderPalette(p33) -- Line: 77
        -- upvalues: u19 (copy), u11 (copy), BackgroundColor3 (ref), Color3_new_ret (ref), u17 (copy), u18 (ref), brighten (ref)
        local v34 = p33 and u19 or 0;
        u11.BackgroundColor3 = BackgroundColor3:Lerp(Color3_new_ret, v34);

        if u17 and u18 then
            u17.Color = v34 > 0 and brighten(u18, v34) or u18;
        end;
    end;

    local function update() -- Line: 85
        -- upvalues: u24 (ref), u11 (copy), u20 (copy), u21 (ref), u22 (ref), u23 (ref), u19 (copy), BackgroundColor3 (ref), Color3_new_ret (ref), u17 (copy), u18 (ref), brighten (ref), u25 (ref), u15 (copy), ButtonScale (copy), TweenInfo_new_ret (ref), Scale (copy)
        if not u24 then
            return;
        end;

        if not (u11.Active and (not u20 or u11.Interactable and u11.Visible)) then
            u21 = false;
            u22 = false;
            u23 = false;
        end;

        local v35 = u21 or u22;

        if u19 > 0 then
            local v36 = v35 and u19 or 0;
            u11.BackgroundColor3 = BackgroundColor3:Lerp(Color3_new_ret, v36);

            if u17 and u18 then
                u17.Color = v36 > 0 and brighten(u18, v36) or u18;
            end;
        end;

        if u25 then
            u25:Cancel();
        end;

        u25 = u15:Create(ButtonScale, TweenInfo_new_ret, {
            Scale = Scale * (u23 and 0.95 or (v35 and 1.025 or 1))
        });
        u25:Play();
    end;

    local function isPress(p37) -- Line: 101
        return (p37.UserInputType == Enum.UserInputType.MouseButton1 or p37.UserInputType == Enum.UserInputType.Touch) and true or p37.KeyCode == Enum.KeyCode.ButtonA;
    end;

    local function reset() -- Line: 107
        -- upvalues: u21 (ref), u22 (ref), u23 (ref), update (copy)
        u21 = false;
        u22 = false;
        u23 = false;
        update();
    end;

    local function cleanup() -- Line: 114
        -- upvalues: u24 (ref), u25 (ref), u26 (copy), u2 (ref), u11 (copy), ButtonScale (copy), Scale (copy), u28 (copy), positionAroundCenter (copy), u19 (copy), BackgroundColor3 (ref), Color3_new_ret (ref), u17 (copy), u18 (ref)
        if not u24 then
            return;
        end;

        u24 = false;

        if u25 then
            u25:Cancel();
        end;

        for _, v in u26 do
            v:Disconnect();
        end;

        u2[u11] = nil;
        ButtonScale.Scale = Scale;

        if u28 then
            positionAroundCenter();
        end;

        if u19 > 0 then
            u11.BackgroundColor3 = BackgroundColor3:Lerp(Color3_new_ret, 0);

            if u17 and u18 then
                u17.Color = u18;
            end;
        end;
    end;

    u2[u11] = {
        Cleanup = cleanup,

        SetPalette = function(p38, p39) -- Line: 127, Name: SetPalette
            -- upvalues: BackgroundColor3 (ref), u18 (ref), u11 (copy), u20 (copy), u21 (ref), u22 (ref), u19 (copy), Color3_new_ret (ref), u17 (copy), brighten (ref)
            BackgroundColor3 = p38;
            u18 = p39;
            local v40 = u11.Active and (not u20 or u11.Interactable and u11.Visible) and (u21 or u22) and u19 or 0;
            u11.BackgroundColor3 = BackgroundColor3:Lerp(Color3_new_ret, v40);

            if u17 and u18 then
                u17.Color = v40 > 0 and brighten(u18, v40) or u18;
            end;
        end
    };

    if u28 then
        local PropertyChangedSignal = ButtonScale:GetPropertyChangedSignal("Scale");
        table.insert(u26, PropertyChangedSignal:Connect(positionAroundCenter));
        local PropertyChangedSignal2 = u11:GetPropertyChangedSignal("AbsoluteSize");
        table.insert(u26, PropertyChangedSignal2:Connect(positionAroundCenter));
        local PropertyChangedSignal3 = u11:GetPropertyChangedSignal("Position");
        table.insert(u26, PropertyChangedSignal3:Connect(positionAroundCenter));
    end;

    local function enter(p41) -- Line: 140
        -- upvalues: u11 (copy), u20 (copy), u21 (ref), u22 (ref), u14 (ref), update (copy)
        if not (u11.Active and (not u20 or u11.Interactable and u11.Visible)) then
            return;
        end;

        if not (u21 or (u22 or not u14.OnHover)) then
            u14.OnHover();
        end;

        if p41 then
            u22 = true;
        else
            u21 = true;
        end;

        update();
    end;

    table.insert(u26, u11.MouseEnter:Connect(function() -- Line: 146
        -- upvalues: u11 (copy), u20 (copy), u21 (ref), u22 (ref), u14 (ref), update (copy)
        if not (u11.Active and (not u20 or u11.Interactable and u11.Visible)) then
            return;
        end;

        if not (u21 or (u22 or not u14.OnHover)) then
            u14.OnHover();
        end;

        u21 = true;
        update();
    end));
    table.insert(u26, u11.MouseLeave:Connect(function() -- Line: 147
        -- upvalues: u21 (ref), u23 (ref), update (copy)
        u21 = false;
        u23 = false;
        update();
    end));
    table.insert(u26, u11.SelectionGained:Connect(function() -- Line: 152
        -- upvalues: u11 (copy), u20 (copy), u21 (ref), u22 (ref), u14 (ref), update (copy)
        if not (u11.Active and (not u20 or u11.Interactable and u11.Visible)) then
            return;
        end;

        if not (u21 or (u22 or not u14.OnHover)) then
            u14.OnHover();
        end;

        u22 = true;
        update();
    end));
    table.insert(u26, u11.SelectionLost:Connect(function() -- Line: 153
        -- upvalues: u22 (ref), u23 (ref), update (copy)
        u22 = false;
        u23 = false;
        update();
    end));
    table.insert(u26, u11.InputBegan:Connect(function(p42) -- Line: 158
        -- upvalues: u11 (copy), u20 (copy), u23 (ref), update (copy)
        if u11.Active and (not u20 or u11.Interactable and u11.Visible) and (p42.UserInputType == Enum.UserInputType.MouseButton1 or p42.UserInputType == Enum.UserInputType.Touch or p42.KeyCode == Enum.KeyCode.ButtonA) then
            u23 = true;
            update();
        end;
    end));
    table.insert(u26, u11.InputEnded:Connect(function(p43) -- Line: 164
        -- upvalues: u23 (ref), update (copy)
        if (p43.UserInputType == Enum.UserInputType.MouseButton1 or p43.UserInputType == Enum.UserInputType.Touch) and true or p43.KeyCode == Enum.KeyCode.ButtonA then
            u23 = false;
            update();
        end;
    end));

    if u14.OnActivate then
        table.insert(u26, u11.Activated:Connect(function() -- Line: 171
            -- upvalues: u11 (copy), u20 (copy), u14 (ref)
            if u11.Active and (not u20 or u11.Interactable and u11.Visible) then
                u14.OnActivate();
            end;
        end));
    end;

    local PropertyChangedSignal = u11:GetPropertyChangedSignal("Active");
    table.insert(u26, PropertyChangedSignal:Connect(update));

    if u14.Center or u19 > 0 then
        local PropertyChangedSignal2 = u11:GetPropertyChangedSignal("Interactable");
        table.insert(u26, PropertyChangedSignal2:Connect(update));
        local PropertyChangedSignal3 = u11:GetPropertyChangedSignal("Visible");
        table.insert(u26, PropertyChangedSignal3:Connect(update));
    end;

    table.insert(u26, v16.WindowFocusReleased:Connect(reset));
    table.insert(u26, u11.Destroying:Connect(cleanup));
    table.insert(u26, u11.AncestryChanged:Connect(function(p44, p45) -- Line: 182
        -- upvalues: cleanup (copy)
        if p45 == nil then
            cleanup();
        end;
    end));

    return cleanup;
end;

function u1.BindBright(p46, p47) -- Line: 185
    -- upvalues: u1 (copy)
    return u1.Bind(p46, {
        Center = true,
        HoverBrightness = 0.23,
        OnActivate = p47
    });
end;

return u1;