-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local u1 = {};
u1.__index = u1;
local u2 = {};
local u3 = { 1, 0.9, 0.78, 0.65 };

local function intersect(p4, p5) -- Line: 15
    local math_max_ret = math.max(p4.Min.X, p5.Min.X);
    local math_max_ret2 = math.max(p4.Min.Y, p5.Min.Y);
    local math_min_ret = math.min(p4.Max.X, p5.Max.X);
    local math_min_ret2 = math.min(p4.Max.Y, p5.Max.Y);

    if math_max_ret < math_min_ret and math_max_ret2 < math_min_ret2 then
        return Rect.new(math_max_ret, math_max_ret2, math_min_ret, math_min_ret2);
    end;

    return nil;
end;

local function objectBounds(p6, p7, p8) -- Line: 26
    local AbsolutePosition = p6.AbsolutePosition;
    local AbsoluteSize = p6.AbsoluteSize;
    local v9 = AbsolutePosition + AbsoluteSize;
    local math_max_ret = math.max(p7, AbsoluteSize.X * (p8 or 0));
    local math_max_ret2 = math.max(p7, AbsoluteSize.Y * (p8 or 0));

    return Rect.new(math.floor(AbsolutePosition.X - math_max_ret), math.floor(AbsolutePosition.Y - math_max_ret2), math.ceil(v9.X + math_max_ret), (math.ceil(v9.Y + math_max_ret2)));
end;

local function targetBounds(p10, p11, p12) -- Line: 38
    -- upvalues: intersect (copy), objectBounds (copy)
    if not (p10 and (p10:IsDescendantOf(game) and (p10.AbsoluteSize.X >= 1 and p10.AbsoluteSize.Y >= 1))) then
        return nil;
    end;

    local Attribute = p10:GetAttribute("TutorialFocusPadding");
    local v13 = intersect(objectBounds(p10, p11, type(Attribute) ~= "number" and 0 or Attribute), p12);
    local v14 = p10;

    while p10 and v13 do
        if p10:IsA("GuiObject") then
            if not p10.Visible then
                return nil;
            end;

            if p10 ~= v14 and p10.ClipsDescendants then
                v13 = intersect(v13, objectBounds(p10, 0));
            end;
        elseif p10:IsA("ScreenGui") then
            return p10.Enabled and v13 and v13 or nil;
        end;

        p10 = p10.Parent;
    end;

    return nil;
end;

local function boundsMatch(p15, p16) -- Line: 61
    if #p15 ~= #p16 then
        return false;
    end;

    for i, v in p15 do
        if v ~= p16[i] then
            return false;
        end;
    end;

    return true;
end;

local function union(p17, p18) -- Line: 73
    if p17 then
        return Rect.new(math.min(p17.Min.X, p18.Min.X), math.min(p17.Min.Y, p18.Min.Y), math.max(p17.Max.X, p18.Max.X), (math.max(p17.Max.Y, p18.Max.Y)));
    end;

    return p18;
end;

local function moveTowards(p19, p20, p21, p22) -- Line: 83
    if math.abs(p20 - p19) < 0.005 then
        return p20;
    end;

    return p20 + (p19 - p20) * math.exp(-p21 * p22);
end;

local function messageBounds(p23, p24, p25, p26, p27) -- Line: 90
    local math_max_ret = math.max(p23.Width * 0.68, 270);
    local math_min_ret = math.min(math_max_ret, p23.Width - 12);
    local math_clamp_ret = math.clamp(p23.Height * 0.062, 28, 62);
    local Vector2_new_ret = Vector2.new(math_min_ret / 2, math_clamp_ret / 2);
    local v28 = (p23.Min.X + p23.Max.X) / 2;
    local v29 = p23.Min.Y + p23.Height * (p25 and 0.966 or 0.13);

    if p24 then
        local math_clamp_ret2 = math.clamp(p23.Height * 0.016, 6, 14);
        v28 = (p24.Min.X + p24.Max.X) / 2;
        local Y = p24.Min.Y;
        local Y2 = p24.Max.Y;

        if p26 then
            local v30 = p27 / 2;
            local math_clamp_ret3 = math.clamp((p26.Min.Y + p26.Max.Y) / 2, p23.Min.Y + v30, p23.Max.Y - v30);
            Y = math.min(Y, math_clamp_ret3 - v30);
            Y2 = math.max(Y2, math_clamp_ret3 + v30);
        end;

        v29 = Y - math_clamp_ret2 - Vector2_new_ret.Y;
        local v31 = Y2 + math_clamp_ret2 + Vector2_new_ret.Y;

        if p24.Min.Y <= p23.Min.Y + p23.Height * 0.17 or v29 - Vector2_new_ret.Y < p23.Min.Y then
            if v31 + Vector2_new_ret.Y <= p23.Max.Y then
                v29 = v31;
            end;
        end;
    end;

    local Vector2_new_ret2 = Vector2.new(math.clamp(v28, p23.Min.X + Vector2_new_ret.X + 6, p23.Max.X - Vector2_new_ret.X - 6), (math.clamp(v29, p23.Min.Y + Vector2_new_ret.Y, p23.Max.Y - Vector2_new_ret.Y)));

    return Rect.new(Vector2_new_ret2 - Vector2_new_ret, Vector2_new_ret2 + Vector2_new_ret);
end;

local function companionPosition(p32, p33, p34, p35, p36) -- Line: 124
    -- upvalues: intersect (copy)
    local v37 = p34 / 2;
    local math_clamp_ret = math.clamp(p32.Height * 0.01, 3, 8);
    local v38 = (p33.Min + p33.Max) / 2;
    local Vector2_new_ret = Vector2.new(p33.Min.X - math_clamp_ret - v37, (math.clamp(v38.Y, p32.Min.Y + v37, p32.Max.Y - v37)));
    local Vector2_new_ret2 = Vector2.new(p33.Max.X + math_clamp_ret + v37, Vector2_new_ret.Y);
    local Vector2_new_ret3 = Vector2.new(math.clamp(v38.X, p32.Min.X + v37, p32.Max.X - v37), p33.Min.Y - math_clamp_ret - v37);
    local Vector2_new_ret4 = Vector2.new(Vector2_new_ret3.X, p33.Max.Y + math_clamp_ret + v37);
    local v39 = p32.Max.X - p33.Max.X >= p33.Min.X - p32.Min.X;
    local v40 = {};
    local v41 = v39 and Vector2_new_ret2 and Vector2_new_ret2 or Vector2_new_ret;

    if v39 then
        Vector2_new_ret2 = Vector2_new_ret or Vector2_new_ret2;
    end;

    v40[1], v40[2], v40[3], v40[4] = v41, Vector2_new_ret2, Vector2_new_ret3, Vector2_new_ret4;
    local Vector2_new_ret5 = Vector2.new(v37, v37);

    for _, v in v40 do
        local Rect_new_ret = Rect.new(v - Vector2_new_ret5, v + Vector2_new_ret5);

        if intersect(Rect_new_ret, p32) == Rect_new_ret and not intersect(Rect_new_ret, p36) then
            local v42 = v;
            local v43 = false;

            for _, v2 in p35 do
                if intersect(Rect_new_ret, v2) then
                    v43 = true;
                    break;
                end;
            end;

            if not v43 then
                return v42, v42.X > v38.X;
            end;
        end;
    end;

    return nil, false;
end;

local function fitCompanion(p44, p45, p46, p47, p48) -- Line: 155
    -- upvalues: u3 (copy), companionPosition (copy)
    local v49 = { p45 };

    for _, v in p47 do
        if v ~= p45 then
            table.insert(v49, v);
        end;
    end;

    for _, v in u3 do
        local v50 = p46 * v;

        for _, v2 in v49 do
            local v51, v52 = companionPosition(p44, v2, v50, p47, p48);

            if v51 then
                return v51, v52, v50;
            end;
        end;
    end;

    return nil, false, p46;
end;

function u1.new(p53) -- Line: 171
    -- upvalues: u1 (copy), u2 (copy)
    local v54 = setmetatable({}, u1);
    v54._screen = p53;
    v54._message = p53.Message;
    v54._stroke = v54._message.Outline;
    v54._companion = p53.Companion;
    v54._leftImage = v54._companion.Image;
    v54._leftRectOffset = v54._companion.ImageRectOffset;
    v54._tiles = p53.Shade:GetChildren();
    v54._shadeStrength = 1 - v54._tiles[1].BackgroundTransparency;
    v54._targets = u2;
    v54._shadeHoles = u2;
    v54._drawnHoles = u2;
    v54._shadeOpacity = 0;
    v54._drawnOpacity = 0;
    v54._contentOpacity = 0;
    v54._entrance = 1;
    v54._message.TextTransparency = 1;
    v54._stroke.Transparency = 1;

    return v54;
end;

function u1._layoutTiles(u55, u56) -- Line: 193
    -- upvalues: intersect (copy)
    local v57 = { u56.Min.Y, u56.Max.Y };
    local v58 = {};

    for _, v in u55._shadeHoles do
        local v59 = intersect(v, u56);

        if v59 then
            table.insert(v57, v59.Min.Y);
            table.insert(v57, v59.Max.Y);
            table.insert(v58, v59);
        end;
    end;

    table.sort(v57);
    table.sort(v58, function(p60, p61) -- Line: 207
        return p60.Min.X < p61.Min.X;
    end);
    local u62 = 0;

    local function draw(p63, p64, p65, p66) -- Line: 212
        -- upvalues: u62 (ref), u55 (copy), u56 (copy)
        u62 = u62 + 1;
        local v67 = u55._tiles[u62];
        v67.Position = UDim2.fromOffset(p63 - u56.Min.X, p64 - u56.Min.Y);
        v67.Size = UDim2.fromOffset(p65 - p63, p66 - p64);
        v67.Visible = true;
    end;

    for i = 1, #v57 - 1 do
        local v68 = v57[i];
        local v69 = v57[i + 1];
        local v70;

        if v69 <= v68 then
            v70 = i;
        else
            local X = u56.Min.X;
            v70 = i;

            for _, v in v58 do
                if v.Min.Y < v69 and v68 < v.Max.Y then
                    if X < v.Min.X then
                        local X2 = v.Min.X;
                        u62 = u62 + 1;
                        local v71 = u55._tiles[u62];
                        v71.Position = UDim2.fromOffset(X - u56.Min.X, v68 - u56.Min.Y);
                        v71.Size = UDim2.fromOffset(X2 - X, v69 - v68);
                        v71.Visible = true;
                    end;

                    X = math.max(X, v.Max.X);
                end;
            end;

            if X < u56.Max.X then
                local X2 = u56.Max.X;
                u62 = u62 + 1;
                local v72 = u55._tiles[u62];
                v72.Position = UDim2.fromOffset(X - u56.Min.X, v68 - u56.Min.Y);
                v72.Size = UDim2.fromOffset(X2 - X, v69 - v68);
                v72.Visible = true;
            end;
        end;
    end;

    for i = u62 + 1, #u55._tiles do
        u55._tiles[i].Visible = false;
        local _ = i;
    end;
end;

function u1._render(p73, p74) -- Line: 244
    -- upvalues: GuiService (copy), targetBounds (copy), union (copy), messageBounds (copy), TweenService (copy), fitCompanion (copy)
    local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.None);
    local InsetArea2 = GuiService:GetInsetArea(Enum.ScreenInsets.CoreUISafeInsets);

    if InsetArea2.Width < 40 or InsetArea2.Height < 40 then
        return;
    end;

    local math_clamp_ret = math.clamp(InsetArea2.Height * 0.004, 1, 4);
    local v75 = {};
    local v76 = nil;

    if p73._showing then
        for _, v in p73._targets do
            local v77 = targetBounds(v, math_clamp_ret, InsetArea2);

            if v77 then
                table.insert(v75, v77);
                v76 = union(v76, v77);
            end;
        end;
    end;

    local v78 = #v75 > 0 and 1 or 0;
    local v79 = p73._showing and (#p73._targets == 0 or v78 > 0) and 1 or 0;
    local ReducedMotionEnabled = GuiService.ReducedMotionEnabled;
    local v80;

    if ReducedMotionEnabled and v78 then
        v80 = v78;
    else
        local _shadeOpacity = p73._shadeOpacity;

        if math.abs(v78 - _shadeOpacity) < 0.005 then
            v80 = v78;
        else
            v80 = v78 + (_shadeOpacity - v78) * math.exp(-18 * p74);
        end;
    end;

    p73._shadeOpacity = v80;
    local v81;

    if ReducedMotionEnabled and v79 then
        v81 = v79;
    else
        local _contentOpacity = p73._contentOpacity;

        if math.abs(v79 - _contentOpacity) < 0.005 then
            v81 = v79;
        else
            v81 = v79 + (_contentOpacity - v79) * math.exp(-18 * p74);
        end;
    end;

    p73._contentOpacity = v81;

    if v78 == 1 then
        local _shadeHoles = p73._shadeHoles;
        local v82;

        if #_shadeHoles == #v75 then
            v82 = true;

            for i, v in _shadeHoles do
                if v ~= v75[i] then
                    v82 = false;
                    break;
                end;
            end;
        else
            v82 = false;
        end;

        if not v82 then
            p73._shadeHoles = v75;
        end;
    end;

    if p73._shadeOpacity > 0 and (p73._lastViewport ~= InsetArea or p73._shadeHoles ~= p73._drawnHoles) then
        p73:_layoutTiles(InsetArea);
        p73._lastViewport = InsetArea;
        p73._drawnHoles = p73._shadeHoles;
    end;

    if p73._drawnOpacity ~= p73._shadeOpacity then
        local v83 = 1 - p73._shadeOpacity * p73._shadeStrength;

        for _, v in p73._tiles do
            v.BackgroundTransparency = v83;
        end;

        p73._drawnOpacity = p73._shadeOpacity;
    end;

    if v79 == 1 then
        local v84 = p73._companionTarget == p73._message;
        local v85;

        if v84 then
            v85 = nil;
        else
            v85 = targetBounds(p73._companionTarget, math_clamp_ret, InsetArea2);
        end;

        local math_min_ret = math.min(InsetArea2.Height * (v84 and 0.19 or 0.235), InsetArea2.Width * 0.17, 120);
        local v86;

        if p73._companionTarget == nil then
            v86 = false;
        else
            v86 = not v84;
        end;

        local v87 = messageBounds(InsetArea2, v76, v86, v85, math_min_ret);
        local v88 = (v87.Min + v87.Max) / 2 - InsetArea.Min;
        local v89;

        if v84 then
            local math_min_ret2 = math.min(p73._message.TextBounds.X / 2 + 6, v87.Width / 2);
            local v90 = v88.X + InsetArea.Min.X;
            v89 = Rect.new(Vector2.new(v90 - math_min_ret2, v87.Min.Y), Vector2.new(v90 + math_min_ret2, v87.Max.Y));
            local AdventArrow = p73._screen.AdventArrow;
            local v91 = math.max(AdventArrow.AbsoluteSize.X, AdventArrow.AbsoluteSize.Y) / 2;
            local math_clamp_ret2 = math.clamp(v87.Height * 0.18, 5, 12);
            local Vector2_new_ret = Vector2.new(v88.X, v87.Max.Y - InsetArea.Min.Y + v91 + math_clamp_ret2);
            local UDim2_fromOffset_ret = UDim2.fromOffset(Vector2_new_ret.X, Vector2_new_ret.Y);

            if AdventArrow.Position ~= UDim2_fromOffset_ret then
                AdventArrow.Position = UDim2_fromOffset_ret;
            end;

            local Vector2_new_ret2 = Vector2.new(v91, v91);
            table.insert(v75, Rect.new(Vector2_new_ret + InsetArea.Min - Vector2_new_ret2, Vector2_new_ret + InsetArea.Min + Vector2_new_ret2));
            v85 = v89;
        else
            v89 = v87;
        end;

        p73._entrance = ReducedMotionEnabled and 1 or math.min(p73._entrance + p74 / 0.32, 1);
        local Value = TweenService:GetValue(p73._entrance, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
        p73._message.Position = UDim2.fromOffset(v88.X, v88.Y + (1 - Value) * v87.Height * 0.27);
        p73._message.Size = UDim2.fromOffset(v87.Width, v87.Height * (0.88 + Value * 0.12));
        local v92, v93;

        if v85 then
            v92, v93, math_min_ret = fitCompanion(InsetArea2, v85, math_min_ret, v75, v89);
        else
            v92 = nil;
            v93 = nil;
        end;

        if v92 then
            local Attribute = p73._screen:GetAttribute("CompanionRightImage");
            local Attribute2 = p73._screen:GetAttribute("CompanionRightRectOffset");

            if not (v93 and (Attribute and (Attribute ~= "" and Attribute))) then
                Attribute = p73._leftImage;
            end;

            p73._companion.Image = Attribute;
            local _companion = p73._companion;

            if not (v93 and (typeof(Attribute2) == "Vector2" and Attribute2)) then
                Attribute2 = p73._leftRectOffset;
            end;

            _companion.ImageRectOffset = Attribute2;
            local _companionPosition = p73._companionPosition;
            local v94 = 1 - math.exp(-10 * p74);
            local v95;

            if _companionPosition and not ReducedMotionEnabled then
                v95 = _companionPosition:Lerp(v92, v94) or v92;
            else
                v95 = v92;
            end;

            p73._companionPosition = (v95 - v92).Magnitude < 0.5 and v92 and v92 or v95;
            local v96 = p73._companionPosition - InsetArea.Min;
            p73._companion.Position = UDim2.fromOffset(v96.X, v96.Y);
            p73._companion.Size = UDim2.fromOffset(math_min_ret, math_min_ret);
        end;

        p73._companionOpacity = v92 and p73._companion.Image ~= "" and 1 or 0;
    end;

    local v97 = v79 == 1 and (p73._companionOpacity or 0) or 0;

    if not (ReducedMotionEnabled and v97) then
        local v98 = p73._shownCompanion or 0;

        if math.abs(v97 - v98) >= 0.005 then
            v97 = v97 + (v98 - v97) * math.exp(-18 * p74);
        end;
    end;

    p73._shownCompanion = v97;
    p73._message.TextTransparency = 1 - p73._contentOpacity;
    p73._stroke.Transparency = p73._message.TextTransparency;
    p73._companion.ImageTransparency = 1 - p73._shownCompanion;
    p73._companion.Visible = p73._shownCompanion > 0;

    if not (p73._showing or (p73._contentOpacity ~= 0 or (p73._shadeOpacity ~= 0 or p73._shownCompanion ~= 0))) then
        p73._screen.Enabled = false;
        p73._companionPosition = nil;
        p73._connection:Disconnect();
        p73._connection = nil;
    end;
end;

function u1.Show(u99, p100, p101, p102) -- Line: 350
    -- upvalues: u2 (copy), RunService (copy)
    u99._targets = p101 or u2;
    assert(#u99._targets <= 5, "Too many tutorial focus targets");
    u99._companionTarget = p102 or u99._targets[1];

    if not u99._showing or u99._message.Text ~= p100 then
        u99._entrance = 0;
    end;

    u99._showing = true;
    u99._message.Text = p100;

    if not u99._connection then
        u99._connection = RunService.RenderStepped:Connect(function(p103) -- Line: 360
            -- upvalues: u99 (copy)
            u99:_render(p103);
        end);
        u99._screen.Enabled = true;
    end;
end;

function u1.Hide(p104) -- Line: 367
    p104._showing = false;
end;

return u1;