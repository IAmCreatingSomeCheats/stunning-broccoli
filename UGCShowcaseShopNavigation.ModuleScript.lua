-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local UGCShopMobileLayout = require(script.Parent:WaitForChild("UGCShopMobileLayout"));
local u1 = {};
u1.__index = u1;

local function visibleCard(p2) -- Line: 11
    if p2 then
        for _, v in p2.Cards do
            if v.Visible then
                return v;
            end;
        end;
    end;

    return nil;
end;

local function scrollTargetY(p3, p4, p5) -- Line: 20
    local Y = p3.AbsoluteWindowSize.Y;

    if p5 then
        if Y >= p4.AbsoluteSize.Y then
            p5 = p4;
        end;
    else
        p5 = p4;
    end;

    local v6 = p5.AbsolutePosition.Y - p3.AbsolutePosition.Y + p3.CanvasPosition.Y;
    local math_max_ret = math.max(0, (Y - p5.AbsoluteSize.Y) / 2);
    local math_max_ret2 = math.max(0, p3.AbsoluteCanvasSize.Y - Y);

    return math.clamp(v6 - math_max_ret, 0, math_max_ret2);
end;

function u1.new(u7, p8, p9, u10, p11, p12) -- Line: 29
    -- upvalues: u1 (copy)
    local v13 = {
        Request = 0,
        Panel = u7,
        PanelScale = u7:WaitForChild("UIScale"),
        Container = p8,
        Scroller = p8.Parent,
        Template = p9,
        Panels = u10,
        Items = p11,
        RestoreOriginalMode = p12
    };
    local u14 = setmetatable(v13, u1);
    u10.CurrentPanelChanged:Connect(function() -- Line: 41
        -- upvalues: u10 (copy), u7 (copy), u14 (copy)
        if not u10:IsPanelOpen(u7) then
            u14:Clear();
        end;
    end);
    u14.Scroller.InputBegan:Connect(function(p15) -- Line: 44
        -- upvalues: u14 (copy)
        local UserInputType = p15.UserInputType;

        if UserInputType == Enum.UserInputType.Touch or UserInputType == Enum.UserInputType.MouseButton1 then
            u14:CancelFocus();
        end;
    end);
    u14.Scroller.InputChanged:Connect(function(p16) -- Line: 50
        -- upvalues: u14 (copy)
        if p16.UserInputType == Enum.UserInputType.MouseWheel then
            u14:CancelFocus();
        end;
    end);

    return u14;
end;

function u1.CancelFocus(p17) -- Line: 56
    p17.Request = p17.Request + 1;
end;

function u1.Clear(p18) -- Line: 60
    p18:CancelFocus();

    if p18.Preview then
        p18.Preview:Destroy();
        p18.Preview = nil;
    end;
end;

function u1.ScrollTo(p19, p20, p21, p22) -- Line: 68
    -- upvalues: scrollTargetY (copy), TweenService (copy)
    task.wait();
    task.wait();

    if not (p21() and p20.Visible) then
        return;
    end;

    if p19.AbsoluteWindowSize.Y < 1 then
        return;
    end;

    local Y = p19.CanvasPosition.Y;
    local v23 = scrollTargetY(p19, p20, p22) - Y;
    local math_abs_ret = math.abs(v23);

    if math_abs_ret < 1 then
        return;
    end;

    p19:ResetScrollVelocity();
    local v24 = math_abs_ret / math.max(p19.AbsoluteWindowSize.Y, 1) * 0.07 + 0.32;
    local math_clamp_ret = math.clamp(v24, 0.32, 0.78);
    local v25 = 0;

    while true do
        v25 = v25 + task.wait();

        if not (p21() and p20.Visible) then
            break;
        end;

        local Value = TweenService:GetValue(math.min(v25 / math_clamp_ret, 1), Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut);
        local v26 = scrollTargetY(p19, p20, p22);
        p19.CanvasPosition = Vector2.new(p19.CanvasPosition.X, Y + (v26 - Y) * Value);

        if math_clamp_ret <= v25 then
            return;
        end;
    end;
end;

function u1.OpenTarget(u27, p28, p29) -- Line: 92
    -- upvalues: u1 (copy)
    u27:Clear();
    local Request = u27.Request;

    if not p29 then
        u27.RestoreOriginalMode();
    end;

    if not u27.Panels:IsPanelOpen(u27.Panel) then
        u27.Panels:OpenPanel(u27.Panel);
    end;

    local function isCurrent() -- Line: 98
        -- upvalues: Request (copy), u27 (copy)
        local v30;

        if Request == u27.Request then
            v30 = u27.Panels:IsPanelOpen(u27.Panel);
        else
            v30 = false;
        end;

        return v30;
    end;

    local v31;

    if Request == u27.Request then
        v31 = u27.Panels:IsPanelOpen(u27.Panel);
    else
        v31 = false;
    end;

    if not v31 then
        return;
    end;

    local v32 = os.clock() + 1;

    while u27.PanelScale.Scale ~= 1 and os.clock() < v32 do
        task.wait();
        local v33;

        if Request == u27.Request then
            v33 = u27.Panels:IsPanelOpen(u27.Panel);
        else
            v33 = false;
        end;

        if not v33 then
            return;
        end;
    end;

    local v34, v35 = p28(isCurrent);

    if v34 then
        u1.ScrollTo(u27.Scroller, v34, isCurrent, v35);
    end;
end;

function u1.OpenAsset(u36, u37, u38, u39) -- Line: 113
    -- upvalues: UGCShopMobileLayout (copy)
    local Items = u36.Items;
    local u40 = Items.Records[u37];
    local v41 = Items.ResaleRecords[u37];

    if not (u40 or v41) then
        return;
    end;

    local SecondaryMode = Items.SecondaryMode;

    if SecondaryMode then
        if v41 then
            SecondaryMode = nil;

            for _, v in v41.Cards do
                if v.Visible then
                    SecondaryMode = v;
                    break;
                end;
            end;
        end;
    end;

    if not SecondaryMode then
        local v42;

        if u40 then
            v42 = nil;

            for _, v in u40.Cards do
                if v.Visible then
                    v42 = v;
                    break;
                end;
            end;
        end;

        if not v42 then
            Items:RefreshRecord(u40);
        end;
    end;

    local function v47() -- Line: 120
        -- upvalues: SecondaryMode (copy), u40 (copy), UGCShopMobileLayout (ref), u36 (copy), u37 (copy), u38 (copy), u39 (copy)
        local v43 = SecondaryMode;

        if not v43 then
            local v44 = u40;

            if v44 then
                v43 = nil;

                for _, v in v44.Cards do
                    if v.Visible then
                        v43 = v;
                        break;
                    end;
                end;
            else
                v43 = nil;
            end;
        end;

        if v43 then
            if UGCShopMobileLayout.Enabled then
                return v43, v43:FindFirstChild("buy");
            end;

            return v43, nil;
        end;

        local v45 = u36.Template:Clone();
        v45.Name = "ShowcasePreview_" .. tostring(u37);
        local v46 = u40 and u40.Cards[1];
        v45.LayoutOrder = v46 and v46.LayoutOrder or -1000;
        v45.Title.Text = u38;
        v45.ArtworkSlot.Artwork.Image = u39;
        v45:SetAttribute("ShowcaseAssetId", u37);
        v45.Parent = u36.Container;
        v45.Visible = true;
        u36.Preview = v45;

        if UGCShopMobileLayout.Enabled then
            return v45, v45.Availability;
        end;

        return v45, nil;
    end;

    local v48;

    if SecondaryMode == nil then
        v48 = false;
    else
        v48 = SecondaryMode ~= false;
    end;

    u36:OpenTarget(v47, v48);
end;

return u1;