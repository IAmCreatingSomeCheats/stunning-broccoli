-- Decompiled with Potassium's decompiler.

local PathfindingService = game:GetService("PathfindingService");
local RunService = game:GetService("RunService");
local u1 = {
    AgentRadius = 3,
    AgentHeight = 5,
    AgentCanJump = false,
    WaypointSpacing = 16,
    Costs = {
        Water = (1 / 0)
    }
};
local u2 = {};
u2.__index = u2;

local function nearestProgress(p3, p4) -- Line: 20
    local v5 = (1 / 0);
    local v6 = 0;
    local v7 = 1;

    for i = 1, #p3 - 1 do
        local v8 = p3[i];
        local v9 = p3[i + 1];
        local v10 = v9.Position - v8.Position;
        local v11 = v10:Dot(v10);
        local v12;

        if v11 == 0 then
            v12 = i;
        else
            local v13 = (p4 - v8.Position):Dot(v10) / v11;
            local math_clamp_ret = math.clamp(v13, 0, 1);
            local Magnitude = (p4 - v8.Position - v10 * math_clamp_ret).Magnitude;

            if Magnitude < v5 then
                v6 = v8.Distance + (v9.Distance - v8.Distance) * math_clamp_ret;
                v7 = i;
                v5 = Magnitude;
                v12 = v7;
                local v14 = v7;
                v7 = v12;
                v14 = v12;
            else
                v12 = i;
            end;
        end;
    end;

    return v6, v7, v5;
end;

local function lookAhead(p15, p16, p17) -- Line: 42
    local v18 = p15[#p15];
    local v19 = p16 + 15;

    if v18.Distance <= v19 then
        return v18.Position;
    end;

    while p15[p17 + 1].Distance < v19 do
        p17 = p17 + 1;
    end;

    local v20 = p15[p17];
    local v21 = p15[p17 + 1];

    return v20.Position:Lerp(v21.Position, (v19 - v20.Distance) / (v21.Distance - v20.Distance));
end;

function u2.new(p22, p23) -- Line: 54
    -- upvalues: u2 (copy)
    return setmetatable({
        Visible = false,
        Generation = 0,
        NextPathAt = 0,
        Player = p22,
        Arrow = p23
    }, u2);
end;

function u2.ClearRoute(p24) -- Line: 64
    p24.Route = nil;
    p24.NextWaypoint = nil;

    if p24.PathBlocked then
        p24.PathBlocked:Disconnect();
        p24.PathBlocked = nil;
    end;

    if p24.Path then
        p24.Path:Destroy();
        p24.Path = nil;
    end;
end;

function u2.FindRoute(u25, p26, p27, p28) -- Line: 77
    -- upvalues: PathfindingService (copy), u1 (copy)
    if u25.Computing or p28 < u25.NextPathAt then
        return;
    end;

    u25.NextPathAt = p28 + 2.5;
    u25.Computing = true;
    local Generation = u25.Generation;
    local u29 = PathfindingService:CreatePath(u1);
    local success = pcall(u29.ComputeAsync, u29, p26, p27);
    u25.Computing = false;

    if Generation ~= u25.Generation or (u25.Player.Character ~= u25.Character or (not success or u29.Status ~= Enum.PathStatus.Success)) then
        u29:Destroy();

        return;
    end;

    local v30 = nil;
    local v31 = 0;
    local v32 = {};

    for _, v in u29:GetWaypoints() do
        if v30 then
            v31 = v31 + (v.Position - v30).Magnitude;
        end;

        table.insert(v32, {
            Position = v.Position,
            Distance = v31
        });
        v30 = v.Position;
    end;

    if #v32 < 2 then
        u29:Destroy();

        return;
    end;

    u25.Path = u29;
    u25.Route = v32;
    u25.NextWaypoint = 1;
    u25.PathBlocked = u29.Blocked:Connect(function(p33) -- Line: 108
        -- upvalues: u25 (copy), u29 (copy)
        if u25.Path == u29 and u25.NextWaypoint <= p33 then
            u25:ClearRoute();
        end;
    end);
end;

function u2.Update(p34) -- Line: 115
    -- upvalues: nearestProgress (copy), lookAhead (copy)
    local Character = p34.Player.Character;

    if Character ~= p34.Character then
        p34.Character = Character;
        p34.Generation = p34.Generation + 1;
        p34.NextPathAt = 0;
        p34:ClearRoute();
    end;

    local v35;

    if Character then
        v35 = Character:FindFirstChild("HumanoidRootPart");
    else
        v35 = Character;
    end;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    local AdventCalendar = workspace:FindFirstChild("AdventCalendar");

    if AdventCalendar then
        AdventCalendar = AdventCalendar:FindFirstChild("Zone");
    end;

    if not (v35 and (v35:IsA("BasePart") and (Character and (Character.Health > 0 and (AdventCalendar and AdventCalendar:IsA("BasePart")))))) then
        p34.Root = nil;
        p34.Target = nil;

        if p34.Route or p34.Computing then
            p34.Generation = p34.Generation + 1;
            p34:ClearRoute();
        end;

        return;
    end;

    p34.Root = v35;
    local Position = v35.Position;

    if p34.Route then
        local v36, v37, v38 = nearestProgress(p34.Route, Position);

        if v38 <= 17 then
            p34.NextWaypoint = v37 + 1;
            p34.Target = lookAhead(p34.Route, v36, v37);

            return;
        end;

        p34:ClearRoute();
    end;

    p34.Target = AdventCalendar.Position;
    p34:FindRoute(Position, AdventCalendar.Position, os.clock());
end;

function u2.UpdateDirection(p39) -- Line: 153
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local Root = p39.Root;
    local Target = p39.Target;
    local Arrow = p39.Arrow;

    if not (workspace_CurrentCamera and (Root and (Root.Parent and (Target and p39.Player.Character == p39.Character)))) then
        if Arrow.Visible then
            Arrow.Visible = false;
        end;

        return;
    end;

    local v40 = Target - Root.Position;
    local RightVector = workspace_CurrentCamera.CFrame.RightVector;
    local v41 = v40.X * RightVector.X + v40.Z * RightVector.Z;
    local v42 = v40.X * RightVector.Z - v40.Z * RightVector.X;

    if v41 * v41 + v42 * v42 < 0.0025 then
        if Arrow.Visible then
            Arrow.Visible = false;
        end;

        return;
    end;

    local math_atan2_ret = math.atan2(v41, v42);
    local math_deg_ret = math.deg(math_atan2_ret);

    if math.abs((math_deg_ret - Arrow.Rotation + 180) % 360 - 180) >= 0.15 then
        Arrow.Rotation = math_deg_ret;
    end;

    if not Arrow.Visible then
        Arrow.Visible = true;
    end;
end;

function u2.SetVisible(u43, p44) -- Line: 180
    -- upvalues: RunService (copy)
    if u43.Visible == p44 then
        return;
    end;

    u43.Visible = p44;

    if p44 then
        local u45 = 0.18;
        u43.NextPathAt = 0;
        u43.Heartbeat = RunService.Heartbeat:Connect(function(p46) -- Line: 186
            -- upvalues: u45 (ref), u43 (copy)
            u45 = u45 + p46;

            if u45 < 0.18 then
                return;
            end;

            u45 = 0;
            u43:Update();
        end);
        u43.PreRender = RunService.PreRender:Connect(function() -- Line: 192
            -- upvalues: u43 (copy)
            u43:UpdateDirection();
        end);

        return;
    end;

    u43.Generation = u43.Generation + 1;
    u43.Heartbeat:Disconnect();
    u43.Heartbeat = nil;
    u43.PreRender:Disconnect();
    u43.PreRender = nil;
    u43.Root = nil;
    u43.Target = nil;
    u43.Arrow.Visible = false;
    u43:ClearRoute();
end;

function u2.Destroy(p47) -- Line: 209
    p47:SetVisible(false);
end;

return u2;