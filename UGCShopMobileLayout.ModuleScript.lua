-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local v1 = not UserInputService.KeyboardEnabled and not UserInputService.MouseEnabled;
local v2 = RunService:IsStudio() and UserInputService.PreferredInput == Enum.PreferredInput.Touch;
local v3 = {};
v3.Enabled = UserInputService.TouchEnabled and (v1 or v2);

local function applyWidget(p4: userdata) -- Line: 14
    if not p4:IsA("GuiObject") then
        return;
    end;

    local Attribute = p4:GetAttribute("MobileHeight");

    if typeof(Attribute) == "UDim" then
        p4.Size = UDim2.new(p4.Size.X, Attribute);
    end;

    local Attribute2 = p4:GetAttribute("MobileVerticalPosition");

    if typeof(Attribute2) == "UDim" then
        p4.Position = UDim2.new(p4.Position.X, Attribute2);
    end;

    if p4:IsA("GuiButton") then
        local TouchTarget = p4:FindFirstChild("TouchTarget");

        if TouchTarget and TouchTarget:IsA("UISizeConstraint") then
            local Attribute3 = TouchTarget:GetAttribute("MobileMinSize");

            if typeof(Attribute3) == "Vector2" then
                TouchTarget.MinSize = Attribute3;
            end;
        end;
    end;
end;

function v3.Apply(p5: userdata) -- Line: 35
    -- upvalues: applyWidget (copy)
    if not p5:IsA("Frame") then
        return;
    end;

    local Attribute = p5:GetAttribute("MobileSize");

    if typeof(Attribute) ~= "UDim2" then
        return;
    end;

    local v6 = p5:FindFirstChildWhichIsA("UIAspectRatioConstraint");

    if v6 then
        v6:Destroy();
    end;

    local CardMinimum = p5:FindFirstChild("CardMinimum");

    if CardMinimum then
        CardMinimum:Destroy();
    end;

    p5.SizeConstraint = Enum.SizeConstraint.RelativeXX;
    p5.Size = Attribute;

    for _, child in p5:GetChildren() do
        applyWidget(child);
    end;

    local CardBody = p5:FindFirstChild("CardBody");

    if CardBody and Attribute.X.Scale == 1 then
        for _, child in CardBody:GetChildren() do
            applyWidget(child);
        end;
    end;
end;

return v3;