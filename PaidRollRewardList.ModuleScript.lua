-- Decompiled with Potassium's decompiler.

local PaidRollRewardModel = require(game:GetService("ReplicatedStorage"):WaitForChild("PaidRollRewardModel"));

return {
    Bind = function(p1: userdata, p2: table, p3: number) -- Line: 6, Name: Bind
        -- upvalues: PaidRollRewardModel (copy)
        local RewardsList = p1:WaitForChild("RewardsList");
        local RewardTemplates = p1:WaitForChild("RewardTemplates");
        local RewardAssets = p1:WaitForChild("RewardAssets");
        local v4 = {};

        for _, child in RewardsList:GetChildren() do
            if child:IsA("Frame") then
                local Attribute = child:GetAttribute("RewardSlot");

                if type(Attribute) == "number" then
                    v4[Attribute] = child;
                    child.Visible = false;
                end;
            end;
        end;

        local u5 = {};

        for i, v in p2 do
            local v6 = assert(v4[i], "Paid roll reward row was not authored in StarterGui");
            local v7 = v;
            local v8 = false;

            for _, v2 in v.Items do
                v8 = v8 or v2.Type == "UGC";
            end;

            local v9 = RewardTemplates:FindFirstChild(v8 and "UGCRow" or "StandardRow");
            v6.BackgroundColor3 = v9.BackgroundColor3;
            v6.UIGradient.Color = v9.UIGradient.Color;
            v6.UIStroke.Color = v9.UIStroke.Color;
            v6.ChanceBadge.BackgroundColor3 = v9.ChanceBadge.BackgroundColor3;
            v6:SetAttribute("RewardId", v7.Id);
            v6:SetAttribute("FullRewardName", v7.Name);
            v6.ChanceBadge.Chance.Text = tostring(v7.Weight) .. "%";
            v6.Fallback.Visible = v8;

            if v8 then
                v6.Fallback.Text = "(fallback: " .. PaidRollRewardModel.Number(p3) .. " gems)";
            end;

            local v10 = #v7.Items;
            local v11 = v10 == 1 and "Single" or (v10 == 2 and "Pair" or "Multiple");

            for _, child in v6.Content:GetChildren() do
                if child:IsA("Frame") then
                    child.Visible = child.Name == v11;
                end;
            end;

            local v12 = v6.Content:FindFirstChild(v11);
            local Reward = v12.Reward;
            Reward.Text = v7.Name;
            Reward.TextColor3 = v9.Reward.TextColor3;
            Reward.UIStroke.Color = v9.Reward.UIStroke.Color;
            Reward.Size = UDim2.fromScale(Reward.Size.X.Scale, v8 and 0.62 or 0.92);

            if v10 > 2 then
                local UIGridLayout = v12.IconArea.UIGridLayout;
                local v13;

                if v10 <= 4 then
                    v13 = UDim2.fromScale(0.48, 0.48);
                else
                    v13 = UDim2.fromScale(0.48, 0.31);
                end;

                UIGridLayout.CellSize = v13;
            end;

            for _, child in v12.IconArea:GetChildren() do
                if child:IsA("ImageLabel") then
                    local v14 = v7.Items[child.LayoutOrder];
                    child.Visible = v14 ~= nil;

                    if v14 then
                        local v15;

                        if v14.Type == "Rolls" then
                            v15 = v14.RollType;
                        else
                            v15 = v14.Type;
                        end;

                        child.Image = RewardAssets:FindFirstChild(v15).Value;
                        child.Mystery.Visible = v14.Type == "UGC";
                    end;
                end;
            end;

            v6.Visible = true;
            local v16 = {
                Gui = v6,
                Weight = math.min(v10, 4)
            };
            table.insert(u5, v16);
        end;

        local Vector2_zero = Vector2.zero;
        local u17 = true;

        local function fit() -- Line: 63
            -- upvalues: u17 (ref), RewardsList (copy), Vector2_zero (ref), u5 (copy)
            if not u17 then
                return;
            end;

            local Parent = RewardsList.Parent;
            local v18 = 1;

            while Parent do
                local v19 = Parent:FindFirstChildOfClass("UIScale");

                if v19 then
                    v18 = v18 * v19.Scale;
                end;

                Parent = Parent.Parent;
            end;

            if v18 < 0.001 then
                return;
            end;

            local v20 = RewardsList.AbsoluteSize / v18;

            if v20.Y < 1 or (v20 - Vector2_zero).Magnitude < 0.5 then
                return;
            end;

            Vector2_zero = v20;
            local v21 = 0;

            for _, v in u5 do
                v21 = v21 + v.Weight;
            end;

            local v22 = v20.Y * RewardsList:GetAttribute("VerticalInsetScale");
            local v23 = v20.X * RewardsList:GetAttribute("HorizontalInsetScale");
            local v24 = v20.Y * RewardsList:GetAttribute("GapScale");
            local v25 = (v20.Y - v22 * 2 - v24 * (math.min(#u5, 4) - 1)) / math.min(v21, 4);
            local UIPadding = RewardsList.UIPadding;
            local UDim_new_ret = UDim.new(0, v22);
            local UDim_new_ret2 = UDim.new(0, v22);
            UIPadding.PaddingTop = UDim_new_ret;
            UIPadding.PaddingBottom = UDim_new_ret2;
            local UDim_new_ret3 = UDim.new(0, v23);
            local UDim_new_ret4 = UDim.new(0, v23);
            UIPadding.PaddingLeft = UDim_new_ret3;
            UIPadding.PaddingRight = UDim_new_ret4;
            RewardsList.UIListLayout.Padding = UDim.new(0, v24);
            local math_ceil_ret = math.ceil(v20.X * 0.012);
            RewardsList.ScrollBarThickness = math.max(1, math_ceil_ret);
            local v26 = v20.X - v23 * 2 - RewardsList.ScrollBarThickness;
            local v27 = v22 * 2 + v24 * math.max(0, #u5 - 1);

            for _, v in u5 do
                local Gui = v.Gui;
                local v28 = v25 * v.Weight;
                Gui.Size = UDim2.fromOffset(v26, v28);
                local math_min_ret = math.min(v26, v28);
                Gui.UICorner.CornerRadius = UDim.new(v25 * RewardsList:GetAttribute("RowCornerScale") / math_min_ret, 0);
                Gui.UIStroke.Thickness = v25 * RewardsList:GetAttribute("RowStrokeScale") / math_min_ret;
                v27 = v27 + v28;
            end;

            RewardsList.CanvasSize = UDim2.fromOffset(0, v27);
            RewardsList.ScrollingEnabled = v20.Y + 1 < v27;
        end;

        local u29 = RewardsList:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit);
        fit();
        task.defer(fit);

        return function(p30: boolean?) -- Line: 105
            -- upvalues: u17 (ref), u29 (copy)
            u17 = false;
            u29:Disconnect();
        end;
    end
};