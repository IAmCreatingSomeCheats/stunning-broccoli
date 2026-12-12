-- Decompiled with Potassium's decompiler.

return function(p1: userdata?, p2: userdata) -- Line: 2
    if not p1 then
        return false;
    end;

    local HumanoidRootPart = p1:FindFirstChild("HumanoidRootPart");
    local v3 = p1:FindFirstChildOfClass("Humanoid");

    if not (HumanoidRootPart and (HumanoidRootPart:IsA("BasePart") and (v3 and v3.Health > 0))) then
        return false;
    end;

    local v4 = p2.CFrame:PointToObjectSpace(HumanoidRootPart.Position);
    local v5 = p2.Size / 2;
    local math_abs_ret = math.abs(v4.X);

    if v5.X < math_abs_ret or (math.abs(v4.Y) > v5.Y or math.abs(v4.Z) > v5.Z) then
        return false;
    end;

    local v6;

    if v4.Z < 0 then
        v6 = p2:GetAttribute("FrontCut");
    else
        v6 = p2:GetAttribute("RearCut");
    end;

    return v6 <= v5.X - math_abs_ret + (v5.Z - math.abs(v4.Z));
end;