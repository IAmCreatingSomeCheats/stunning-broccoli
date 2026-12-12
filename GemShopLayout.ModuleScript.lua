-- Decompiled with Potassium's decompiler.

return {
    Capture = function(p1) -- Line: 4, Name: Capture
        local v2 = {};

        for _, child in p1:GetChildren() do
            if child:IsA("GuiObject") then
                v2[child] = {
                    Position = child.Position,
                    Size = child.Size
                };
            end;
        end;

        return v2;
    end,

    Apply = function(p3, p4, p5, p6) -- Line: 11, Name: Apply
        local ResponsiveAspect = p3.ResponsiveAspect;
        local v7 = p6.X * 0.94 / math.max(1, p6.Y * 0.88);
        ResponsiveAspect.AspectRatio = math.min(1.82, v7);
        local AbsoluteSize = p3.AbsoluteSize;

        if AbsoluteSize.X <= 1 or AbsoluteSize.Y <= 1 then
            return;
        end;

        local topbar = p3.topbar;
        local items = p3.items;
        local v8 = AbsoluteSize.X < 700 and true or AbsoluteSize.X / AbsoluteSize.Y < 1.25;
        local v9 = (v8 and math.max(AbsoluteSize.Y * 0.205, 124) or math.max(AbsoluteSize.Y * 0.125, 64)) / AbsoluteSize.Y;
        topbar.Size = UDim2.fromScale(1, v9);
        local v10 = v9 + 0.003 + (p5 and 0.037 or 0);
        items.Position = UDim2.fromScale(0.012, v10);
        items.Size = UDim2.fromScale(0.976, (math.max(0.1, 0.98 - v10)));
        p3.giftingUserLabel.Position = UDim2.fromScale(0.025, v9 - 0.003);

        for i, v in p4 do
            i.Position = v8 and i:GetAttribute("CompactPosition") or v.Position;
            i.Size = v8 and i:GetAttribute("CompactSize") or v.Size;
        end;

        if v8 then
            topbar.close.Size = UDim2.fromScale(math.max(0.1, 44 / AbsoluteSize.X), 0.36);
        end;

        for _, v in { items.Gems, items.Gamepasses } do
            local CardContent = v.CardContent;
            local v11 = v.AbsoluteSize.X * 0.96;
            local math_floor_ret = math.floor(v11 / 210);
            local math_clamp_ret = math.clamp(math_floor_ret, 1, 3);
            local v12 = (v11 - (math_clamp_ret - 1) * (v11 * 0.016)) / math_clamp_ret / 1.32;
            local Grid = CardContent.Grid;
            Grid.FillDirectionMaxCells = math_clamp_ret;
            Grid.CellSize = UDim2.new(1 / math_clamp_ret - (math_clamp_ret - 1) * 0.016 / math_clamp_ret, 0, 0, v12);
            Grid.CellPadding = UDim2.new(0.016, 0, 0, (math.max(8, v12 * 0.035)));
            local v13 = v;
            local v14 = 0;

            for _, child in CardContent:GetChildren() do
                if child:IsA("Frame") and child.Visible then
                    v14 = v14 + 1;
                end;
            end;

            local math_ceil_ret = math.ceil(v14 / math_clamp_ret);
            local v15 = math_ceil_ret * v12 + math.max(0, math_ceil_ret - 1) * Grid.CellPadding.Y.Offset;
            CardContent.Size = UDim2.new(0.976, 0, 0, v15);
            v13.CanvasSize = UDim2.new(0, 0, 0, v15 + v13.AbsoluteSize.Y * 0.024);
        end;
    end
};