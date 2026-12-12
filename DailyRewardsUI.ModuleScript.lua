-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {
    NormalRewards = { 1000, 50000, 5000, 5000, 5000, 5000, 50000 },
    ProRewards = { 50000, 100000, 25000, 25000, "UltraRoll", 100000, "UltraRoll" }
};
local u3 = {
    Outline = Color3.fromRGB(8, 16, 66),
    Blue = Color3.fromRGB(15, 43, 255),
    Cyan = Color3.fromRGB(0, 229, 255),
    Pale = Color3.fromRGB(220, 255, 255),
    Gold = Color3.fromRGB(255, 213, 0)
};
local u4 = setmetatable({}, {
    __mode = "k"
});

local function create(p5: string, p6: string, p7: userdata, p8: table?) -- Line: 53
    local Instance_new_ret = Instance.new(p5);
    Instance_new_ret.Name = p6;

    if p8 then
        for i, v in p8 do
            Instance_new_ret[i] = v;
        end;
    end;

    Instance_new_ret.Parent = p7;

    return Instance_new_ret;
end;

local function round(p9: userdata, p10: number) -- Line: 65
    local v11 = {
        CornerRadius = UDim.new(p10, 0)
    };
    local UICorner = Instance.new("UICorner");
    UICorner.Name = "Corner";

    if v11 then
        for i, v in v11 do
            UICorner[i] = v;
        end;
    end;

    UICorner.Parent = p9;
end;

local function stroke(p12: userdata, p13, p14: number) -- Line: 69
    local v15 = {
        Color = p13,
        Thickness = p14,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        BorderStrokePosition = Enum.BorderStrokePosition.Inner,
        BorderOffset = UDim.new(0, 0),
        StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize,
        LineJoinMode = Enum.LineJoinMode.Round
    };
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Name = "Outline";

    if v15 then
        for i, v in v15 do
            UIStroke[i] = v;
        end;
    end;

    UIStroke.Parent = p12;

    return UIStroke;
end;

local function innerBorder(p16: userdata, p17, p18: number, p19: number, p20: number?) -- Line: 81
    -- upvalues: stroke (copy)
    local v21 = stroke(p16, p17, p18);
    v21.Name = "InnerBorder";
    v21.BorderOffset = UDim.new(-p19, 0);
    v21.Transparency = p20 or 0;

    return v21;
end;

local function gradient(p22: userdata, p23, p24, p25: number?) -- Line: 89
    local v26 = {
        Color = ColorSequence.new(p23, p24),
        Rotation = p25 or 90
    };
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Name = "Gradient";

    if v26 then
        for i, v in v26 do
            UIGradient[i] = v;
        end;
    end;

    UIGradient.Parent = p22;

    return UIGradient;
end;

local function text(p27: userdata, p28: string, p29: string, p30, p31, p32) -- Line: 96
    -- upvalues: stroke (copy)
    local v33 = {
        BackgroundTransparency = 1,
        TextScaled = true,
        TextWrapped = true,
        ZIndex = 6,
        Position = p30,
        Size = p31,
        Text = p29,
        TextColor3 = p32 or Color3.new(1, 1, 1),
        Font = Enum.Font.FredokaOne
    };
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p28;

    if v33 then
        for i, v in v33 do
            TextLabel[i] = v;
        end;
    end;

    TextLabel.Parent = p27;
    stroke(TextLabel, Color3.fromRGB(8, 6, 16), 0.045).ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual;

    return TextLabel;
end;

local function image(p34: userdata, p35: string, p36: string, p37, p38) -- Line: 113
    local v39 = script:FindFirstChild(p35);
    local v40;

    if v39 then
        v40 = v39:IsA("ImageLabel");
    else
        v40 = v39;
    end;

    assert(v40, "Daily Rewards image template is missing: " .. p35);
    local v41 = v39:Clone();
    v41.Name = p36;
    v41:ClearAllChildren();
    v41.BackgroundTransparency = 1;
    v41.AnchorPoint = Vector2.new(0.5, 0.5);
    v41.Position = p37;
    v41.Size = p38;
    v41.Visible = true;
    v41.ScaleType = Enum.ScaleType.Fit;
    v41.ZIndex = 5;
    v41.Parent = p34;

    return v41;
end;

local function button(p42: userdata, p43: string, p44: string, p45, p46, p47, p48) -- Line: 130
    -- upvalues: stroke (copy), u3 (copy), text (copy)
    local v49 = {
        BackgroundTransparency = 1,
        ZIndex = 5,
        Position = p45,
        Size = p46
    };
    local Frame = Instance.new("Frame");
    Frame.Name = p43;

    if v49 then
        for i, v in v49 do
            Frame[i] = v;
        end;
    end;

    Frame.Parent = p42;
    local v50 = {
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
        ZIndex = 5,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.97, 0.94),
        BackgroundColor3 = Color3.new(1, 1, 1)
    };
    local TextButton = Instance.new("TextButton");
    TextButton.Name = "TextButton";

    if v50 then
        for i, v in v50 do
            TextButton[i] = v;
        end;
    end;

    TextButton.Parent = Frame;
    local v51 = {
        CornerRadius = UDim.new(0.32, 0)
    };
    local UICorner = Instance.new("UICorner");
    UICorner.Name = "Corner";

    if v51 then
        for i, v in v51 do
            UICorner[i] = v;
        end;
    end;

    UICorner.Parent = TextButton;
    stroke(TextButton, u3.Outline, 0.035);
    local v52 = {
        Rotation = 90,
        Color = ColorSequence.new(p47, p48)
    };
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Name = "Gradient";

    if v52 then
        for i, v in v52 do
            UIGradient[i] = v;
        end;
    end;

    UIGradient.Parent = TextButton;
    local v53 = {
        Scale = 1
    };
    local UIScale = Instance.new("UIScale");
    UIScale.Name = "UIScale";

    if v53 then
        for i, v in v53 do
            UIScale[i] = v;
        end;
    end;

    UIScale.Parent = TextButton;
    local v54 = stroke(TextButton, Color3.fromRGB(236, 255, 255), 0.018);
    v54.Name = "InnerBorder";
    v54.BorderOffset = UDim.new(-0.06, 0);
    v54.Transparency = 0.25;
    text(TextButton, "TextLabel", p44, UDim2.fromScale(0.04, 0.14), UDim2.fromScale(0.92, 0.7));

    return Frame;
end;

local function sparkle(p55: userdata, p56: number, p57) -- Line: 156
    -- upvalues: image (copy)
    image(p55, "SparkleTemplate", "Sparkle" .. p56, UDim2.fromScale(p57.X, p57.Y), UDim2.fromScale(0.12, 0.15)).ZIndex = 6;
end;

local function crown(p58: userdata) -- Line: 161
    -- upvalues: image (copy)
    image(p58, "CrownTemplate", "ImageLabel", UDim2.fromScale(0.15, 0.5), UDim2.fromScale(0.17, 0.77)).ZIndex = 6;
end;

local function makeCard(p59: userdata, p60: number) -- Line: 165
    -- upvalues: stroke (copy), text (copy), image (copy), u3 (copy)
    local v61 = {
        BorderSizePixel = 0,
        ZIndex = 3,
        Size = UDim2.fromScale(0.186, 0.92),
        BackgroundColor3 = Color3.new(1, 1, 1),
        LayoutOrder = p60
    };
    local Frame = Instance.new("Frame");
    Frame.Name = "Day" .. p60;

    if v61 then
        for i, v in v61 do
            Frame[i] = v;
        end;
    end;

    Frame.Parent = p59;
    local v62 = {
        CornerRadius = UDim.new(0.09, 0)
    };
    local UICorner = Instance.new("UICorner");
    UICorner.Name = "Corner";

    if v62 then
        for i, v in v62 do
            UICorner[i] = v;
        end;
    end;

    UICorner.Parent = Frame;
    stroke(Frame, Color3.fromRGB(0, 188, 231), 0.01);
    local Color3_fromRGB_ret = Color3.fromRGB(212, 255, 255);
    local Color3_fromRGB_ret2, v63 = Color3.fromRGB(57, 224, 246);
    local v64 = {
        Color = ColorSequence.new(Color3_fromRGB_ret, Color3_fromRGB_ret2),
        Rotation = v63 or 90
    };
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Name = "Gradient";

    if v64 then
        for i, v in v64 do
            UIGradient[i] = v;
        end;
    end;

    UIGradient.Parent = Frame;
    local v65 = stroke(Frame, Color3.fromRGB(243, 255, 255), 0.0065);
    v65.Name = "InnerBorder";
    v65.BorderOffset = UDim.new(-0.027, 0);
    v65.Transparency = 0.12;
    local v66 = {
        BorderSizePixel = 0,
        ZIndex = 4,
        Position = UDim2.fromScale(0.055, 0.04),
        Size = UDim2.fromScale(0.89, 0.19),
        BackgroundColor3 = Color3.new(1, 1, 1)
    };
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "DayHeader";

    if v66 then
        for i, v in v66 do
            Frame2[i] = v;
        end;
    end;

    Frame2.Parent = Frame;
    local v67 = {
        CornerRadius = UDim.new(0.4, 0)
    };
    local UICorner2 = Instance.new("UICorner");
    UICorner2.Name = "Corner";

    if v67 then
        for i, v in v67 do
            UICorner2[i] = v;
        end;
    end;

    UICorner2.Parent = Frame2;
    local Color3_fromRGB_ret3 = Color3.fromRGB(31, 209, 246);
    local Color3_fromRGB_ret4, v68 = Color3.fromRGB(73, 224, 245);
    local v69 = {
        Color = ColorSequence.new(Color3_fromRGB_ret3, Color3_fromRGB_ret4),
        Rotation = v68 or 90
    };
    local UIGradient2 = Instance.new("UIGradient");
    UIGradient2.Name = "Gradient";

    if v69 then
        for i, v in v69 do
            UIGradient2[i] = v;
        end;
    end;

    UIGradient2.Parent = Frame2;
    text(Frame2, "Day", "Day " .. p60, UDim2.fromScale(0.03, 0.02), UDim2.fromScale(0.94, 0.92));
    image(Frame, "GemTemplate", "GemImage", UDim2.fromScale(0.5, 0.425), UDim2.fromScale(0.94, 0.52));
    image(Frame, "UltraRollTemplate", "UltraRollImage", UDim2.fromScale(0.5, 0.425), UDim2.fromScale(0.94, 0.52)).Visible = false;
    local v70 = text(Frame, "Amount", "+1K", UDim2.fromScale(0.02, 0.635), UDim2.fromScale(0.96, 0.16), u3.Cyan);
    local Color3_fromRGB_ret5 = Color3.fromRGB(80, 246, 255);
    local Color3_fromRGB_ret6, v71 = Color3.fromRGB(0, 145, 236);
    local v72 = {
        Color = ColorSequence.new(Color3_fromRGB_ret5, Color3_fromRGB_ret6),
        Rotation = v71 or 90
    };
    local UIGradient3 = Instance.new("UIGradient");
    UIGradient3.Name = "Gradient";

    if v72 then
        for i, v in v72 do
            UIGradient3[i] = v;
        end;
    end;

    UIGradient3.Parent = v70;
    text(Frame, "RewardType", "Gems", UDim2.fromScale(0.08, 0.803), UDim2.fromScale(0.84, 0.055));

    for i, v in {
        Vector2.new(0.12, 0.31),
        Vector2.new(0.83, 0.35),
        Vector2.new(0.19, 0.57),
        Vector2.new(0.82, 0.59)
    } do
        image(Frame, "SparkleTemplate", "Sparkle" .. i, UDim2.fromScale(v.X, v.Y), UDim2.fromScale(0.12, 0.15)).ZIndex = 6;
    end;

    local v73 = {
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 7,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.94),
        Size = UDim2.fromScale(0.77, 0.105),
        BackgroundColor3 = Color3.new(1, 1, 1)
    };
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Badge";

    if v73 then
        for i, v in v73 do
            Frame3[i] = v;
        end;
    end;

    Frame3.Parent = Frame;
    local v74 = {
        CornerRadius = UDim.new(0.4, 0)
    };
    local UICorner3 = Instance.new("UICorner");
    UICorner3.Name = "Corner";

    if v74 then
        for i, v in v74 do
            UICorner3[i] = v;
        end;
    end;

    UICorner3.Parent = Frame3;
    stroke(Frame3, Color3.fromRGB(117, 66, 0), 0.055);
    local Color3_fromRGB_ret7 = Color3.fromRGB(255, 242, 73);
    local Color3_fromRGB_ret8, v75 = Color3.fromRGB(255, 156, 0);
    local v76 = {
        Color = ColorSequence.new(Color3_fromRGB_ret7, Color3_fromRGB_ret8),
        Rotation = v75 or 90
    };
    local UIGradient4 = Instance.new("UIGradient");
    UIGradient4.Name = "Gradient";

    if v76 then
        for i, v in v76 do
            UIGradient4[i] = v;
        end;
    end;

    UIGradient4.Parent = Frame3;
    text(Frame3, "TextLabel", "Today", UDim2.fromScale(0.03, 0.06), UDim2.fromScale(0.94, 0.88)).ZIndex = 8;

    return Frame;
end;

function u1.GetRefs(p77: userdata) -- Line: 211
    local Actions = p77:WaitForChild("Actions");

    return {
        Close = p77:WaitForChild("Header"):WaitForChild("Close"),
        ProPass = Actions:WaitForChild("ProPass"),
        Claim = Actions:WaitForChild("Claim"),
        Claim2x = Actions:WaitForChild("Claim2x")
    };
end;

local function upgradeLegacy(p78: userdata) -- Line: 221
    -- upvalues: stroke (copy), image (copy)
    for _, descendant in p78:GetDescendants() do
        if descendant:IsA("Frame") then
            local string_lower_ret = string.lower(descendant.Name);

            if string.find(string_lower_ret, "rim", 1, true) or string.find(string_lower_ret, "shine", 1, true) then
                local Parent = descendant.Parent;
                local v79 = descendant:FindFirstChildWhichIsA("UIStroke");

                if v79 and (Parent and Parent:IsA("GuiObject")) then
                    local v80 = Parent == p78;
                    local v81 = Parent.Parent == p78.Rewards;
                    local Transparency = v79.Transparency;
                    local v82 = stroke(Parent, v79.Color, v80 and 0.0035 or (v81 and 0.0065 or 0.018));
                    v82.Name = "InnerBorder";
                    v82.BorderOffset = UDim.new(-(v80 and 0.014 or (v81 and 0.027 or 0.06)), 0);
                    v82.Transparency = Transparency or 0;
                end;

                descendant:Destroy();
            end;
        elseif descendant:IsA("UIStroke") and descendant.Parent then
            local Parent = descendant.Parent;
            descendant.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize;
            descendant.BorderStrokePosition = Enum.BorderStrokePosition.Inner;
            descendant.BorderOffset = UDim.new(0, 0);

            if descendant.ApplyStrokeMode == Enum.ApplyStrokeMode.Contextual then
                descendant.Thickness = 0.045;
            elseif Parent == p78 or Parent.Name == "Body" then
                descendant.Thickness = 0.005;
            elseif Parent.Name == "Badge" then
                descendant.Thickness = 0.055;
            elseif Parent.Parent == p78.Rewards then
                descendant.Thickness = 0.01;
            else
                descendant.Thickness = 0.035;
            end;
        end;
    end;

    local SparkleTemplate = script:FindFirstChild("SparkleTemplate");

    for _, child in p78.Rewards:GetChildren() do
        if child:IsA("Frame") then
            local v83 = child;

            for _, child2 in child:GetChildren() do
                if string.match(child2.Name, "^Sparkle%d+$") or child2:IsA("ImageLabel") and (child2.Name == "ImageLabel" and child2.Image == SparkleTemplate.Image) then
                    child2:Destroy();
                end;
            end;

            for i, v in {
                Vector2.new(0.12, 0.31),
                Vector2.new(0.83, 0.35),
                Vector2.new(0.19, 0.57),
                Vector2.new(0.82, 0.59)
            } do
                image(v83, "SparkleTemplate", "Sparkle" .. i, UDim2.fromScale(v.X, v.Y), UDim2.fromScale(0.12, 0.15)).ZIndex = 6;
            end;

            v83.GemImage.Position = UDim2.fromScale(0.5, 0.425);
            v83.GemImage.Size = UDim2.fromScale(0.94, 0.52);
            v83.UltraRollImage.Position = UDim2.fromScale(0.5, 0.425);
            v83.UltraRollImage.Size = UDim2.fromScale(0.94, 0.52);
            v83.Amount.Position = UDim2.fromScale(0.02, 0.635);
            v83.Amount.Size = UDim2.fromScale(0.96, 0.16);
            v83.RewardType.Position = UDim2.fromScale(0.08, 0.803);
            v83.RewardType.Size = UDim2.fromScale(0.84, 0.055);
            v83.Badge.Position = UDim2.fromScale(0.5, 0.94);
            v83.Badge.Size = UDim2.fromScale(0.77, 0.105);
        end;
    end;

    local Close = p78.Header.Close;
    local v84 = Close:FindFirstChildWhichIsA("UIScale");

    if v84 then
        v84.Name = "ButtonScale";
    else
        local v85 = {
            Scale = 1
        };
        local UIScale = Instance.new("UIScale");
        UIScale.Name = "ButtonScale";

        if v85 then
            for i, v in v85 do
                UIScale[i] = v;
            end;
        end;

        UIScale.Parent = Close;
    end;

    p78.Rewards.AutomaticCanvasSize = Enum.AutomaticSize.None;
end;

local function preparePassLabel(p86: userdata) -- Line: 281
    local TextLabel = p86.Actions.ProPass.TextButton.TextLabel;

    if typeof(TextLabel:GetAttribute("DailyRewardsNormalPosition")) ~= "UDim2" then
        TextLabel:SetAttribute("DailyRewardsNormalPosition", TextLabel.Position);
    end;

    if typeof(TextLabel:GetAttribute("DailyRewardsNormalSize")) ~= "UDim2" then
        TextLabel:SetAttribute("DailyRewardsNormalSize", TextLabel.Size);
    end;
end;

local function upgradeActions(p87: userdata) -- Line: 291
    -- upvalues: preparePassLabel (copy)
    for _, v in { "Cancel", "BuyProPass" } do
        local v88 = p87.Actions:FindFirstChild(v);

        if v88 then
            v88:Destroy();
        end;
    end;

    local SkipWait = p87:FindFirstChild("SkipWait");

    if SkipWait then
        SkipWait:Destroy();
    end;

    p87.Actions.ProPass.Visible = false;
    p87.Rewards.Size = UDim2.fromScale(0.942, 0.513);
    p87.Status.Position = UDim2.fromScale(0.06, 0.752);
    p87.Status.Size = UDim2.fromScale(0.88, 0.06);
    p87.Actions.Position = UDim2.fromScale(0.027, 0.822);
    p87.Actions.Size = UDim2.fromScale(0.946, 0.15);
    preparePassLabel(p87);
    p87:SetAttribute("DailyRewardsUIVersion", 3);
end;

local function absoluteScale(p89: userdata) -- Line: 308
    local v90 = 1;

    while p89 do
        local v91 = p89:FindFirstChildWhichIsA("UIScale");

        if v91 then
            v90 = v90 * v91.Scale;
        end;

        p89 = p89.Parent;
    end;

    return v90;
end;

local function focusActive(p92: userdata, p93: any) -- Line: 319
    if not (p93.PendingScroll and p93.ActiveDay) then
        return;
    end;

    local Rewards = p92.Rewards;
    local v94 = Rewards:FindFirstChild("Day" .. p93.ActiveDay);

    if not v94 or Rewards.AbsoluteWindowSize.X <= 0 then
        return;
    end;

    local math_max_ret = math.max(0, v94.AbsolutePosition.X - Rewards.AbsolutePosition.X + Rewards.CanvasPosition.X - Rewards.AbsoluteWindowSize.X * 0.4);
    local Vector2_new = Vector2.new;
    local math_max_ret2 = math.max(0, Rewards.AbsoluteCanvasSize.X - Rewards.AbsoluteWindowSize.X);
    Rewards.CanvasPosition = Vector2_new(math.min(math_max_ret, math_max_ret2), 0);
    p93.PendingScroll = false;
end;

local function updateCanvas(p95: userdata, p96: any) -- Line: 329
    -- upvalues: focusActive (copy)
    local Rewards = p95.Rewards;
    local v97 = Rewards;
    local v98 = 1;

    while Rewards do
        local v99 = Rewards:FindFirstChildWhichIsA("UIScale");

        if v99 then
            v98 = v98 * v99.Scale;
        end;

        Rewards = Rewards.Parent;
    end;

    if v98 <= 0 then
        return;
    end;

    local Padding = v97.Padding;
    local UDim2_fromOffset = UDim2.fromOffset;
    local math_max_ret = math.max(v97.CardsLayout.AbsoluteContentSize.X / v98 + Padding.PaddingLeft.Offset + Padding.PaddingRight.Offset, v97.AbsoluteWindowSize.X / v98);
    local v100 = UDim2_fromOffset(math.ceil(math_max_ret), 0);

    if v97.CanvasSize == v100 then
        focusActive(p95, p96);

        return;
    end;

    v97.CanvasSize = v100;
end;

local function layout(p101: userdata, p102: any) -- Line: 344
    -- upvalues: updateCanvas (copy)
    local Parent = p101.Parent;

    if not (Parent and (Parent:IsA("GuiBase2d") and Parent.AbsoluteSize.Y > 0)) then
        return;
    end;

    local math_clamp_ret = math.clamp(Parent.AbsoluteSize.X / Parent.AbsoluteSize.Y * 1.12, 1, 2.4);
    p101.ResponsiveAspect.AspectRatio = math_clamp_ret;
    local v103 = (2.4 - math_clamp_ret) / 1.4;
    local math_clamp_ret2 = math.clamp(math_clamp_ret * 5 / 2.4, 2.5, 5);
    local Rewards = p101.Rewards;
    local v104 = Rewards;
    local v105 = 1;

    while Rewards do
        local v106 = Rewards:FindFirstChildWhichIsA("UIScale");

        if v106 then
            v105 = v105 * v106.Scale;
        end;

        Rewards = Rewards.Parent;
    end;

    if v105 <= 0 then
        return;
    end;

    local v107 = v104.AbsoluteWindowSize / v105;

    if v107.X <= 0 or v107.Y <= 0 then
        return;
    end;

    local v108 = (0.976 - (math_clamp_ret2 - 1) * 0.014) / math_clamp_ret2;
    local Padding = v104.Padding;
    Padding.PaddingLeft = UDim.new(0, v107.X * 0.012);
    Padding.PaddingRight = UDim.new(0, v107.X * 0.012);
    Padding.PaddingTop = UDim.new(0, v107.Y * 0.015);
    Padding.PaddingBottom = UDim.new(0, v107.Y * 0.035);
    v104.CardsLayout.Padding = UDim.new(0, v107.X * 0.014);
    v104.ScrollBarThickness = math.max(1, v107.Y * 0.007);

    for _, child in v104:GetChildren() do
        if child:IsA("Frame") then
            child.Size = UDim2.fromOffset(v107.X * v108, v107.Y * 0.9);
        end;
    end;

    local Header = p101.Header;
    Header.Title.Position = UDim2.fromScale(0.112, 0.12 - v103 * 0.1);
    Header.Title.Size = UDim2.fromScale(v103 * 0.24 + 0.405, 0.79 - v103 * 0.16);
    Header.Tip.Position = UDim2.fromScale(0.535 - v103 * 0.423, v103 * 0.47 + 0.18);
    Header.Tip.Size = UDim2.fromScale(v103 * 0.33 + 0.335, 0.62 - v103 * 0.35);
    local v109 = 0.1632 / math_clamp_ret;
    Header.Close.Size = UDim2.fromScale(v109, 0.79);
    Header.Close.Position = UDim2.fromScale(1 - v109 / 2 - 0.018, 0.5);

    if p102.IsPro then
        Header.Tip.Text = v103 > 0.5 and "New Pro reward every 24 hours!" or "<font color=\"#FFEC3A\">Pro Pass:</font> A separate reward every 24 hours!";
    else
        Header.Tip.Text = v103 > 0.5 and "2x Gems pass doubles Gems!" or "<font color=\"#FFEC3A\">Tip:</font> 2x Gems gamepass doubles all\ndaily gem rewards!";
    end;

    updateCanvas(p101, p102);
end;

local function bindLayout(u110: userdata, u111: any) -- Line: 387
    -- upvalues: layout (copy), updateCanvas (copy), focusActive (copy), u4 (copy)
    if u111.LayoutBound then
        layout(u110, u111);

        return;
    end;

    u111.LayoutBound = true;
    local Parent = u110.Parent;
    local u112;

    if Parent and Parent:IsA("GuiBase2d") then
        u112 = Parent:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 396
            -- upvalues: layout (ref), u110 (copy), u111 (copy)
            layout(u110, u111);
        end);
    else
        u112 = nil;
    end;

    local u113 = u110:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 400
        -- upvalues: layout (ref), u110 (copy), u111 (copy)
        layout(u110, u111);
    end);
    local Rewards = u110.Rewards;
    local u114 = Rewards.CardsLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() -- Line: 404
        -- upvalues: updateCanvas (ref), u110 (copy), u111 (copy)
        updateCanvas(u110, u111);
    end);
    local u115 = Rewards:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(function() -- Line: 407
        -- upvalues: layout (ref), u110 (copy), u111 (copy)
        layout(u110, u111);
    end);
    local u116 = Rewards:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(function() -- Line: 410
        -- upvalues: focusActive (ref), u110 (copy), u111 (copy)
        focusActive(u110, u111);
    end);
    local u117 = Rewards.Padding.Changed:Connect(function() -- Line: 413
        -- upvalues: updateCanvas (ref), u110 (copy), u111 (copy)
        updateCanvas(u110, u111);
    end);
    u110.Destroying:Connect(function() -- Line: 416
        -- upvalues: u112 (ref), u113 (copy), u114 (copy), u115 (copy), u116 (copy), u117 (copy), u4 (ref), u110 (copy)
        if u112 then
            u112:Disconnect();
        end;

        u113:Disconnect();
        u114:Disconnect();
        u115:Disconnect();
        u116:Disconnect();
        u117:Disconnect();
        u4[u110] = nil;
    end);
    layout(u110, u111);
end;

function u1.Apply(p118: userdata, p119: table?) -- Line: 430
    -- upvalues: upgradeLegacy (copy), upgradeActions (copy), preparePassLabel (copy), u4 (copy), u2 (copy), bindLayout (copy), u1 (copy), stroke (copy), image (copy), text (copy), u3 (copy), makeCard (copy), button (copy)
    local Attribute = p118:GetAttribute("DailyRewardsUIVersion");

    if Attribute == 1 or (Attribute == 2 or Attribute == 3) then
        if Attribute == 1 then
            upgradeLegacy(p118);
        end;

        if Attribute == 3 then
            preparePassLabel(p118);
        else
            upgradeActions(p118);
        end;

        p118.Actions.ProPass.Visible = false;
        p118.Rewards.ElasticBehavior = Enum.ElasticBehavior.Never;
        local v120 = u4[p118] or {
            Config = p119 or u2
        };
        v120.Config = p119 or u2;
        u4[p118] = v120;
        bindLayout(p118, v120);

        return u1.GetRefs(p118);
    end;

    for _, child in p118:GetChildren() do
        if not child:IsA("UIScale") then
            child:Destroy();
        end;
    end;

    p118.AnchorPoint = Vector2.new(0.5, 0.5);
    p118.Position = UDim2.fromScale(0.5, 0.5);
    p118.Size = UDim2.fromScale(0.94, 0.88);
    p118.BackgroundColor3 = Color3.new(1, 1, 1);
    p118.BackgroundTransparency = 0;
    p118.BorderSizePixel = 0;
    p118.ClipsDescendants = false;
    local v121 = {
        CornerRadius = UDim.new(0.065, 0)
    };
    local UICorner = Instance.new("UICorner");
    UICorner.Name = "Corner";

    if v121 then
        for i, v in v121 do
            UICorner[i] = v;
        end;
    end;

    UICorner.Parent = p118;
    stroke(p118, Color3.fromRGB(0, 88, 255), 0.005);
    local Color3_fromRGB_ret = Color3.fromRGB(116, 74, 255);
    local Color3_fromRGB_ret2, v122 = Color3.fromRGB(8, 37, 243);
    local v123 = {
        Color = ColorSequence.new(Color3_fromRGB_ret, Color3_fromRGB_ret2),
        Rotation = v122 or 90
    };
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Name = "Gradient";

    if v123 then
        for i, v in v123 do
            UIGradient[i] = v;
        end;
    end;

    UIGradient.Parent = p118;
    local v124 = {
        AspectRatio = 2.4,
        AspectType = Enum.AspectType.FitWithinMaxSize
    };
    local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint");
    UIAspectRatioConstraint.Name = "ResponsiveAspect";

    if v124 then
        for i, v in v124 do
            UIAspectRatioConstraint[i] = v;
        end;
    end;

    UIAspectRatioConstraint.Parent = p118;
    local v125 = stroke(p118, Color3.fromRGB(148, 233, 255), 0.0035);
    v125.Name = "InnerBorder";
    v125.BorderOffset = UDim.new(-0.014, 0);
    v125.Transparency = 0;
    local v126 = {
        BackgroundTransparency = 1,
        ZIndex = 3,
        Size = UDim2.fromScale(1, 0.21)
    };
    local Frame = Instance.new("Frame");
    Frame.Name = "Header";

    if v126 then
        for i, v in v126 do
            Frame[i] = v;
        end;
    end;

    Frame.Parent = p118;
    image(Frame, "GemTemplate", "GemImage", UDim2.fromScale(0.065, 0.5), UDim2.fromScale(0.085, 0.9));
    local v127 = text(Frame, "Title", "Daily Rewards", UDim2.fromScale(0.112, 0.12), UDim2.fromScale(0.405, 0.79));
    v127.Outline.Thickness = 0.055;
    local Color3_fromRGB_ret3 = Color3.fromRGB(255, 156, 42);
    local Color3_fromRGB_ret4, v128 = Color3.fromRGB(255, 237, 59);
    local v129 = {
        Color = ColorSequence.new(Color3_fromRGB_ret3, Color3_fromRGB_ret4),
        Rotation = v128 or 90
    };
    local UIGradient2 = Instance.new("UIGradient");
    UIGradient2.Name = "Gradient";

    if v129 then
        for i, v in v129 do
            UIGradient2[i] = v;
        end;
    end;

    UIGradient2.Parent = v127;
    text(Frame, "Tip", "<font color=\"#FFEC3A\">Tip:</font> 2x Gems gamepass can also\ndouble daily rewards!", UDim2.fromScale(0.535, 0.18), UDim2.fromScale(0.335, 0.62)).RichText = true;
    local CloseTemplate = script:FindFirstChild("CloseTemplate");
    local v130;

    if CloseTemplate then
        v130 = CloseTemplate:IsA("TextButton");
    else
        v130 = CloseTemplate;
    end;

    assert(v130, "Daily Rewards close template is missing");
    local v131 = CloseTemplate:Clone();
    v131.Name = "Close";
    v131:ClearAllChildren();
    v131.AnchorPoint = Vector2.new(0.5, 0.5);
    v131.Position = UDim2.fromScale(0.94, 0.5);
    v131.Size = UDim2.fromScale(0.068, 0.79);
    v131.BackgroundColor3 = Color3.new(1, 1, 1);
    v131.BackgroundTransparency = 0;
    v131.BorderSizePixel = 0;
    v131.Text = "";
    v131.TextScaled = true;
    v131.TextColor3 = Color3.new(1, 1, 1);
    v131.TextStrokeColor3 = Color3.fromRGB(144, 0, 24);
    v131.TextStrokeTransparency = 0;
    v131.AutoButtonColor = false;
    v131.ZIndex = 8;
    v131.Parent = Frame;
    local v132 = {
        CornerRadius = UDim.new(0.27, 0)
    };
    local UICorner2 = Instance.new("UICorner");
    UICorner2.Name = "Corner";

    if v132 then
        for i, v in v132 do
            UICorner2[i] = v;
        end;
    end;

    UICorner2.Parent = v131;
    stroke(v131, Color3.fromRGB(27, 8, 70), 0.035);
    local v133 = {
        Scale = 1
    };
    local UIScale = Instance.new("UIScale");
    UIScale.Name = "ButtonScale";

    if v133 then
        for i, v in v133 do
            UIScale[i] = v;
        end;
    end;

    UIScale.Parent = v131;
    local Color3_fromRGB_ret5 = Color3.fromRGB(255, 93, 123);
    local Color3_fromRGB_ret6, v134 = Color3.fromRGB(248, 22, 65);
    local v135 = {
        Color = ColorSequence.new(Color3_fromRGB_ret5, Color3_fromRGB_ret6),
        Rotation = v134 or 90
    };
    local UIGradient3 = Instance.new("UIGradient");
    UIGradient3.Name = "Gradient";

    if v135 then
        for i, v in v135 do
            UIGradient3[i] = v;
        end;
    end;

    UIGradient3.Parent = v131;
    local v136 = text(v131, "WhiteX", "X", UDim2.fromScale(0.13, 0.04), UDim2.fromScale(0.74, 0.91));
    v136.ZIndex = 9;
    v136.Outline.Color = Color3.fromRGB(174, 10, 31);
    v136.Outline.Thickness = 0.035;
    local v137 = {
        AspectRatio = 1,
        AspectType = Enum.AspectType.FitWithinMaxSize
    };
    local UIAspectRatioConstraint2 = Instance.new("UIAspectRatioConstraint");
    UIAspectRatioConstraint2.Name = "Square";

    if v137 then
        for i, v in v137 do
            UIAspectRatioConstraint2[i] = v;
        end;
    end;

    UIAspectRatioConstraint2.Parent = v131;
    local v138 = {
        BorderSizePixel = 0,
        ZIndex = 2,
        Position = UDim2.fromScale(0.014, 0.21),
        Size = UDim2.fromScale(0.972, 0.764),
        BackgroundColor3 = Color3.new(1, 1, 1)
    };
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Body";

    if v138 then
        for i, v in v138 do
            Frame2[i] = v;
        end;
    end;

    Frame2.Parent = p118;
    local v139 = {
        CornerRadius = UDim.new(0.065, 0)
    };
    local UICorner3 = Instance.new("UICorner");
    UICorner3.Name = "Corner";

    if v139 then
        for i, v in v139 do
            UICorner3[i] = v;
        end;
    end;

    UICorner3.Parent = Frame2;
    stroke(Frame2, u3.Cyan, 0.005);
    local Color3_fromRGB_ret7 = Color3.fromRGB(221, 255, 255);
    local Color3_fromRGB_ret8, v140 = Color3.fromRGB(140, 240, 250);
    local v141 = {
        Color = ColorSequence.new(Color3_fromRGB_ret7, Color3_fromRGB_ret8),
        Rotation = v140 or 90
    };
    local UIGradient4 = Instance.new("UIGradient");
    UIGradient4.Name = "Gradient";

    if v141 then
        for i, v in v141 do
            UIGradient4[i] = v;
        end;
    end;

    UIGradient4.Parent = Frame2;
    local v142 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ZIndex = 3,
        Position = UDim2.fromScale(0.029, 0.245),
        Size = UDim2.fromScale(0.942, 0.513),
        CanvasSize = UDim2.fromScale(0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.None,
        ScrollingDirection = Enum.ScrollingDirection.X,
        ScrollBarImageColor3 = Color3.fromRGB(0, 162, 225),
        HorizontalScrollBarInset = Enum.ScrollBarInset.None,
        VerticalScrollBarInset = Enum.ScrollBarInset.None,
        ElasticBehavior = Enum.ElasticBehavior.Never
    };
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "Rewards";

    if v142 then
        for i, v in v142 do
            ScrollingFrame[i] = v;
        end;
    end;

    ScrollingFrame.Parent = p118;
    local v143 = {
        PaddingTop = UDim.new(0.01, 0),
        PaddingLeft = UDim.new(0.003, 0),
        PaddingRight = UDim.new(0.003, 0)
    };
    local UIPadding = Instance.new("UIPadding");
    UIPadding.Name = "Padding";

    if v143 then
        for i, v in v143 do
            UIPadding[i] = v;
        end;
    end;

    UIPadding.Parent = ScrollingFrame;
    local v144 = {
        FillDirection = Enum.FillDirection.Horizontal,
        SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Top,
        Padding = UDim.new(0.014, 0)
    };
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.Name = "CardsLayout";

    if v144 then
        for i, v in v144 do
            UIListLayout[i] = v;
        end;
    end;

    UIListLayout.Parent = ScrollingFrame;

    for i = 1, 7 do
        makeCard(ScrollingFrame, i);
        local _ = i;
    end;

    text(p118, "Status", "Come back tomorrow for more!", UDim2.fromScale(0.06, 0.752), UDim2.fromScale(0.88, 0.06));
    local v145 = {
        BackgroundTransparency = 1,
        ZIndex = 5,
        Position = UDim2.fromScale(0.027, 0.822),
        Size = UDim2.fromScale(0.946, 0.15)
    };
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "Actions";

    if v145 then
        for i, v in v145 do
            Frame3[i] = v;
        end;
    end;

    Frame3.Parent = p118;
    local v146 = button(Frame3, "ProPass", "Pro Pass", UDim2.fromScale(0, 0), UDim2.fromScale(0.353, 1), Color3.fromRGB(0, 239, 255), Color3.fromRGB(135, 0, 255));
    v146.Visible = false;
    v146.TextButton.Gradient.Rotation = 0;
    image(v146.TextButton, "CrownTemplate", "ImageLabel", UDim2.fromScale(0.15, 0.5), UDim2.fromScale(0.17, 0.77)).ZIndex = 6;
    v146.TextButton.TextLabel.Position = UDim2.fromScale(0.27, 0.14);
    v146.TextButton.TextLabel.Size = UDim2.fromScale(0.68, 0.7);
    button(Frame3, "Claim2x", "Claim x2", UDim2.fromScale(0.363, 0), UDim2.fromScale(0.282, 1), Color3.fromRGB(255, 235, 0), Color3.fromRGB(255, 153, 0));
    button(Frame3, "Claim", "Claim", UDim2.fromScale(0.655, 0), UDim2.fromScale(0.345, 1), Color3.fromRGB(147, 255, 0), Color3.fromRGB(0, 234, 0));
    preparePassLabel(p118);
    p118:SetAttribute("DailyRewardsUIVersion", 3);
    u4[p118] = {
        Config = p119 or u2
    };
    bindLayout(p118, u4[p118]);

    return u1.GetRefs(p118);
end;

local function rewardInfo(p147) -- Line: 547
    if type(p147) == "number" then
        return "Gems", p147;
    end;

    if type(p147) == "string" then
        return p147, 1;
    end;

    return p147.Type, p147.Amount;
end;

local function shortAmount(p148: number) -- Line: 556
    if p148 >= 1000 and p148 % 1000 == 0 then
        return tostring(p148 / 1000) .. "K";
    end;

    return tostring(p148);
end;

function u1.Update(p149: userdata, p150: table, p151: string) -- Line: 563
    -- upvalues: u4 (copy), u1 (copy), layout (copy), focusActive (copy)
    local v152 = u4[p149];

    if not v152 then
        u1.Apply(p149);
        v152 = u4[p149];
    end;

    local v153 = p150[p151];
    local v154 = p151 == "Pro";
    v152.IsPro = v154;
    layout(p149, v152);
    local v155;

    if v154 then
        v155 = v152.Config.ProRewards;
    else
        v155 = v152.Config.NormalRewards;
    end;

    local math_min_ret = math.min(v153.LastClaimedDay + 1, #v155);
    local Refs = u1.GetRefs(p149);
    Refs.Claim2x.Visible = not v153.Complete;
    Refs.ProPass.Visible = p150.CanUsePaidRandomRewards == true;
    local TextLabel = Refs.ProPass.TextButton.TextLabel;
    TextLabel.Text = v154 and "Cancel" or "Pro Pass";
    local v156;

    if v154 then
        v156 = UDim2.fromScale(0.04, 0.14);
    else
        v156 = TextLabel:GetAttribute("DailyRewardsNormalPosition");
    end;

    TextLabel.Position = v156;
    local v157;

    if v154 then
        v157 = UDim2.fromScale(0.92, 0.7);
    else
        v157 = TextLabel:GetAttribute("DailyRewardsNormalSize");
    end;

    TextLabel.Size = v157;
    local ImageLabel = Refs.ProPass.TextButton:FindFirstChild("ImageLabel");

    if ImageLabel and ImageLabel:IsA("ImageLabel") then
        ImageLabel.Visible = not v154;
    end;

    p149.Header.Title.Text = v154 and "Pro Rewards" or "Daily Rewards";
    local Status = p149.Status;

    if v153.Complete then
        local v158 = math.max(0, (v153.ResetAt or 0) - p150.ServerTime) / 86400;
        Status.Text = "All 7 days claimed! Resets in " .. math.ceil(v158) .. " days";
    elseif v154 and not p150.OwnsProPass then
        Status.Text = "Unlock Pro Pass to claim these rewards!";
    elseif v153.CanClaim then
        Status.Text = "Your Day " .. math_min_ret .. " reward is ready!";
    else
        Status.Text = "Come back tomorrow for more!";
    end;

    for i, v in v155 do
        local v159 = p149.Rewards:FindFirstChild("Day" .. i);

        if v159 then
            local v160, v161;

            if type(v) == "number" then
                v160 = v;
                v161 = "Gems";
            elseif type(v) == "string" then
                v161 = v;
                v160 = 1;
            else
                v161 = v.Type;
                v160 = v.Amount;
            end;

            local v162 = v161 == "UltraRoll";

            if not v162 and p150.HasDoubleGems == true then
                v160 = v160 * 2;
            end;

            v159.GemImage.Visible = not v162;
            v159.UltraRollImage.Visible = v162;
            local Amount = v159.Amount;
            local v163;

            if v162 then
                v163 = "+1";
            else
                local v164;

                if v160 >= 1000 and v160 % 1000 == 0 then
                    v164 = tostring(v160 / 1000) .. "K";
                else
                    v164 = tostring(v160);
                end;

                v163 = "+" .. v164;
            end;

            Amount.Text = v163;
            v159.RewardType.Text = v162 and "Ultra Roll" or "Gems";
            local v165 = i <= v153.LastClaimedDay;
            local v166;

            if i == math_min_ret then
                v166 = not v153.Complete;
            else
                v166 = false;
            end;

            local Outline = v159.Outline;
            local v167;

            if v166 then
                v167 = Color3.fromRGB(255, 171, 0);
            else
                v167 = Color3.fromRGB(0, 188, 231);
            end;

            Outline.Color = v167;
            local Gradient = v159.Gradient;
            local v168;

            if v166 then
                v168 = ColorSequence.new(Color3.fromRGB(255, 255, 192), Color3.fromRGB(255, 237, 75));
            else
                v168 = ColorSequence.new(Color3.fromRGB(212, 255, 255), Color3.fromRGB(57, 224, 246));
            end;

            Gradient.Color = v168;
            local Gradient2 = v159.DayHeader.Gradient;
            local v169;

            if v166 then
                v169 = ColorSequence.new(Color3.fromRGB(255, 239, 39), Color3.fromRGB(255, 190, 0));
            else
                v169 = ColorSequence.new(Color3.fromRGB(31, 209, 246), Color3.fromRGB(73, 224, 245));
            end;

            Gradient2.Color = v169;
            v159.Badge.Visible = v165 or v166;
            v159.Badge.TextLabel.Text = v165 and "Claimed" or (v153.CanClaim and "Today" or "Next");
            local Outline2 = v159.Badge.Outline;
            local v170;

            if v165 then
                v170 = Color3.fromRGB(4, 120, 57);
            else
                v170 = Color3.fromRGB(117, 66, 0);
            end;

            Outline2.Color = v170;
            local Gradient3 = v159.Badge.Gradient;
            local v171;

            if v165 then
                v171 = ColorSequence.new(Color3.fromRGB(123, 255, 150), Color3.fromRGB(21, 196, 107));
            else
                v171 = ColorSequence.new(Color3.fromRGB(255, 242, 73), Color3.fromRGB(255, 156, 0));
            end;

            Gradient3.Color = v171;
        end;
    end;

    if v152.Track ~= p151 or v152.ActiveDay ~= math_min_ret then
        v152.Track = p151;
        v152.ActiveDay = math_min_ret;
        v152.PendingScroll = true;
        focusActive(p149, v152);
    end;
end;

return u1;