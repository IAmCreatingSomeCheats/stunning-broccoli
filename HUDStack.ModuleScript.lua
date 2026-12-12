-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local Players = game:GetService("Players");
local Constants = require(script.Parent.Parent:WaitForChild("Shared"):WaitForChild("Constants"));
local UDim2_fromOffset_ret = UDim2.fromOffset(44, 44);
local UDim2_fromScale_ret = UDim2.fromScale(0.5, 0.5);
local Vector2_new_ret = Vector2.new(0.5, 0.5);
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");

local function placementOf(p1: userdata) -- Line: 18
    local Parent = p1.Parent;

    if Parent then
        Parent = Parent.Parent;
    end;

    return Parent;
end;

local function isDefault(p2: userdata) -- Line: 24
    -- upvalues: Constants (copy), UDim2_fromScale_ret (copy), UDim2_fromOffset_ret (copy), Vector2_new_ret (copy)
    if not p2:IsA("GuiObject") then
        return false;
    end;

    local v3 = Constants.findPart(p2, Constants.UI.HUD_BUTTON, "GuiObject");
    local Parent = p2.Parent;

    if not (v3 and (v3:IsA("GuiObject") and (Parent and Parent:IsA("ScreenGui")))) then
        return false;
    end;

    local Position = p2.Position;
    local v4 = (Position.X.Offset - 6) / 52;
    local v5;

    if v3.Position == UDim2_fromScale_ret and (v3.Size == UDim2_fromOffset_ret and (v3.AnchorPoint == Vector2_new_ret and (p2.Size == UDim2_fromOffset_ret and (p2.AnchorPoint == Vector2.zero and (Position.X.Scale == 0 and (Position.Y.Scale == 0 and (Position.Y.Offset == 12 and (v4 >= 0 and (v4 % 1 == 0 and Parent.ScreenInsets == Enum.ScreenInsets.TopbarSafeInsets))))))))) then
        v5 = Parent.IgnoreGuiInset;
    else
        v5 = false;
    end;

    return v5;
end;

local function getDefaultStack() -- Line: 51
    -- upvalues: PlayerGui (copy), CollectionService (copy), isDefault (copy)
    local u6 = {};

    for i, descendant in PlayerGui:GetDescendants() do
        u6[descendant] = i;
    end;

    local v7 = {};

    for _, v in CollectionService:GetTagged("AdPlacementHUDButton") do
        local Parent = v.Parent;

        if Parent then
            Parent = Parent.Parent;
        end;

        if Parent and (u6[Parent] and isDefault(v)) then
            table.insert(v7, v);
        end;
    end;

    table.sort(v7, function(p8, p9) -- Line: 64
        -- upvalues: u6 (copy)
        local Parent = p8.Parent;

        if Parent then
            Parent = Parent.Parent;
        end;

        local Parent2 = p9.Parent;

        if Parent2 then
            Parent2 = Parent2.Parent;
        end;

        return u6[Parent] < u6[Parent2];
    end);

    return v7;
end;

return {
    place = function(u10: userdata) -- Line: 72, Name: place
        -- upvalues: isDefault (copy), getDefaultStack (copy), CollectionService (copy)
        if not isDefault(u10) then
            return;
        end;

        local function updateSlot() -- Line: 77
            -- upvalues: getDefaultStack (ref), u10 (copy)
            local table_find_ret = table.find(getDefaultStack(), u10);

            if table_find_ret then
                u10.Position = UDim2.fromOffset(6 + (table_find_ret - 1) * 52, 12);
            end;
        end;

        local u11 = CollectionService:GetInstanceAddedSignal("AdPlacementHUDButton"):Connect(updateSlot);
        local u12 = CollectionService:GetInstanceRemovedSignal("AdPlacementHUDButton"):Connect(updateSlot);
        local u13 = nil;
        u13 = u10.AncestryChanged:Connect(function() -- Line: 88
            -- upvalues: u10 (copy), u11 (copy), u12 (copy), u13 (ref)
            if not u10:IsDescendantOf(game) then
                u11:Disconnect();
                u12:Disconnect();
                u13:Disconnect();
            end;
        end);
        local table_find_ret = table.find(getDefaultStack(), u10);

        if table_find_ret then
            u10.Position = UDim2.fromOffset(6 + (table_find_ret - 1) * 52, 12);
        end;
    end,

    isDefault = isDefault,

    release = function(p14: userdata) -- Line: 101, Name: release
        -- upvalues: CollectionService (copy)
        CollectionService:RemoveTag(p14, "AdPlacementHUDButton");
    end
};