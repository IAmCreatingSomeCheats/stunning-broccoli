-- Decompiled with Potassium's decompiler.

local Config = require(script.Parent.Config);
local u1 = {
    VerticalDropProgress = 0.8,
    DropHoldHeight = 3.2
};

local function horizontal(p2: vector) -- Line: 7
    return Vector3.new(p2.X, 0, p2.Z);
end;

local function direction(p3: vector, p4: vector) -- Line: 11
    if p3.Magnitude > 0.001 then
        return p3.Unit;
    end;

    return p4;
end;

local function slab(p5: number, p6: number, p7: number, p8: number) -- Line: 15
    if math.abs(p6) < 0.001 then
        if p5 < p7 or p8 < p5 then
            return (1 / 0), (-1 / 0);
        end;

        return (-1 / 0), (1 / 0);
    end;

    local v9 = (p7 - p5) / p6;
    local v10 = (p8 - p5) / p6;

    return math.min(v9, v10), math.max(v9, v10);
end;

local function isClear(p11: vector, p12: vector, p13: any) -- Line: 27
    local v14 = p12 - p11;

    for _, v in p13 do
        local X = p11.X;
        local X2 = v14.X;
        local MinX = v.MinX;
        local MaxX = v.MaxX;
        local v15, v16;

        if math.abs(X2) < 0.001 then
            if X < MinX or MaxX < X then
                v15 = (1 / 0);
                v16 = (-1 / 0);
            else
                v15 = (-1 / 0);
                v16 = (1 / 0);
            end;
        else
            local v17 = (MinX - X) / X2;
            local v18 = (MaxX - X) / X2;
            v15 = math.min(v17, v18);
            v16 = math.max(v17, v18);
        end;

        local Z = p11.Z;
        local Z2 = v14.Z;
        local MinZ = v.MinZ;
        local MaxZ = v.MaxZ;
        local v19, v20;

        if math.abs(Z2) < 0.001 then
            if Z < MinZ or MaxZ < Z then
                v19 = (1 / 0);
                v20 = (-1 / 0);
            else
                v19 = (-1 / 0);
                v20 = (1 / 0);
            end;
        else
            local v21 = (MinZ - Z) / Z2;
            local v22 = (MaxZ - Z) / Z2;
            v19 = math.min(v21, v22);
            v20 = math.max(v21, v22);
        end;

        if math.max(0, v15, v19) <= math.min(1, v16, v20) then
            return false;
        end;
    end;

    return true;
end;

function u1.CanReleaseAt(p23: vector, p24: any) -- Line: 39
    -- upvalues: isClear (copy)
    return isClear(p23, p23, p24);
end;

local function detour(p25: vector, p26: vector, p27: any, p28: any) -- Line: 43
    -- upvalues: isClear (copy)
    if isClear(p25, p26, p28) then
        return { p26 };
    end;

    local v29 = { p25, p26 };

    for _, v in p27 do
        table.insert(v29, v);
    end;

    local v30 = {};
    local v31 = {};
    local v32 = { 0 };

    while not v30[2] do
        local v33 = (1 / 0);
        local v34 = nil;

        for i, v in v32 do
            if not v30[i] and v < v33 then
                v34 = i;
                v33 = v;
            end;
        end;

        assert(v34, "Santa\'s flight obstacles leave no route");
        v30[v34] = true;
        local v35 = v29[v34];

        for i, v in v29 do
            if not v30[i] and isClear(v35, v, p28) then
                local v36 = v - v35;
                local v37 = v33 + Vector3.new(v36.X, 0, v36.Z).Magnitude;

                if v37 < (v32[i] or (1 / 0)) then
                    v32[i] = v37;
                    v31[i] = v34;
                end;
            end;
        end;
    end;

    local v38 = 2;
    local v39 = {};

    while v38 ~= 1 do
        table.insert(v39, 1, v29[v38]);
        v38 = v31[v38];
    end;

    return v39;
end;

local function flyOffscreen(p40: vector, p41: vector, p42: any) -- Line: 87
    -- upvalues: Config (copy), isClear (copy)
    for _, v in { 0, 45, -45, 90, -90, 135, -135, 180 } do
        local v43 = p40 + CFrame.Angles(0, math.rad(v), 0):VectorToWorldSpace(p41) * Config.ApproachDistance;

        if isClear(p40, v43, p42) then
            return v43;
        end;
    end;

    return p40 + p41;
end;

function u1.Build(p44: table, p45: number, p46: any) -- Line: 98
    -- upvalues: Config (copy), isClear (copy), flyOffscreen (copy), detour (copy), u1 (copy)
    local v47 = p44[1];
    local v48 = p44[#p44];
    local Y = v47.Y;
    local v49 = p46 or {};

    for _, v in p44 do
        Y = math.max(Y, v.Y);
    end;

    local v50 = Y + Config.FlightHeight;
    local v51 = p44[#p44 - 1] or v48;
    local v52 = (p44[2] or v47) - v47;
    local Vector3_new_ret = Vector3.new(v52.X, 0, v52.Z);
    local v53 = Vector3_new_ret.Magnitude <= 0.001 and Vector3.new(0, 0, 1) or Vector3_new_ret.Unit;
    local v54 = v48 - v51;
    local Vector3_new_ret2 = Vector3.new(v54.X, 0, v54.Z);
    local v55;

    if Vector3_new_ret2.Magnitude > 0.001 then
        v55 = Vector3_new_ret2.Unit;
    else
        v55 = v53;
    end;

    local FlightCornerClearance = Config.FlightCornerClearance;
    local v56 = {};

    for _, v in v49 do
        local v57 = v;

        for _, v2 in { v.MinX - FlightCornerClearance, v.MaxX + FlightCornerClearance } do
            local v58 = v2;

            for _, v3 in { v57.MinZ - FlightCornerClearance, v57.MaxZ + FlightCornerClearance } do
                local Vector3_new_ret3 = Vector3.new(v58, v50, v3);

                if isClear(Vector3_new_ret3, Vector3_new_ret3, v49) then
                    table.insert(v56, Vector3_new_ret3);
                end;
            end;
        end;
    end;

    local v59 = { (flyOffscreen(v47, -v53, v49)) };
    local v60 = {};

    for i, v in p44 do
        for _, v2 in detour(v59[#v59], v, v56, v49) do
            table.insert(v59, v2);
        end;

        v60[i] = #v59;
    end;

    local v61 = flyOffscreen(v48, v55, v49);
    table.insert(v59, v61);
    local table_create_ret = table.create(#v59);
    local v62 = 0;

    for i, v in v59 do
        local Vector3_new_ret3 = Vector3.new(v.X, v50, v.Z);

        if i > 1 then
            v62 = v62 + math.max((Vector3_new_ret3 - table_create_ret[i - 1].Position).Magnitude, 1);
        end;

        table_create_ret[i] = {
            At = v62,
            Position = Vector3_new_ret3
        };
    end;

    local math_min_ret = math.min(v62 / Config.FlightSpeed, Config.RoundSeconds - Config.MinimumCollectionSeconds);

    for _, v in table_create_ret do
        v.At = p45 + v.At / v62 * math_min_ret;
    end;

    for i = 1, #table_create_ret - 1 do
        local v63 = table_create_ret[i];
        local v64 = table_create_ret[i + 1];
        local _ = i;

        for _, v in { 1, 0.5, 0.25, 0 } do
            v63.TangentScale = v;
            local v65 = true;

            for i2 = 1, 15 do
                if not u1.CanReleaseAt(u1.Sample(table_create_ret, v63.At + (v64.At - v63.At) * i2 / 16).Position, v49) then
                    v65 = false;
                    break;
                end;

                local _ = i2;
            end;

            if v65 then
                break;
            end;
        end;
    end;

    return table_create_ret, v60;
end;

function u1.Sample(p66: any, p67: number) -- Line: 173
    local v68 = 1;

    while v68 < #p66 - 1 and p66[v68 + 1].At < p67 do
        v68 = v68 + 1;
    end;

    local v69 = p66[v68];
    local v70 = p66[v68 + 1];
    local v71 = p66[math.max(1, v68 - 1)];
    local v72 = p66[math.min(#p66, v68 + 2)];
    local v73 = v70.Position - v69.Position;
    local v74 = v73.Magnitude <= 0.001 and Vector3.new(-0, -0, -1) or v73.Unit;
    local v75 = v69.TangentScale or 1;
    local math_clamp_ret = math.clamp((p67 - v69.At) / (v70.At - v69.At), 0, 1);

    if v75 == 0 then
        return CFrame.lookAlong(v69.Position:Lerp(v70.Position, math_clamp_ret), v74);
    end;

    local v76 = v73.Magnitude * v75;
    local v77 = v70.Position - v71.Position;
    local v78;

    if v77.Magnitude > 0.001 then
        v78 = v77.Unit;
    else
        v78 = v74;
    end;

    local v79 = v78 * v76;
    local v80 = v72.Position - v69.Position;
    local v81;

    if v80.Magnitude > 0.001 then
        v81 = v80.Unit;
    else
        v81 = v74;
    end;

    local v82 = v81 * v76;
    local v83 = math_clamp_ret * math_clamp_ret;
    local v84 = v83 * math_clamp_ret;
    local v85 = (v83 * 6 - math_clamp_ret * 6) * v69.Position + (v83 * 3 - math_clamp_ret * 4 + 1) * v79 + (v83 * -6 + math_clamp_ret * 6) * v70.Position + (v83 * 3 - math_clamp_ret * 2) * v82;

    if v85.Magnitude > 0.001 then
        v74 = v85.Unit;
    end;

    return CFrame.lookAlong((v84 * 2 - v83 * 3 + 1) * v69.Position + (v84 - v83 * 2 + math_clamp_ret) * v79 + (v84 * -2 + v83 * 3) * v70.Position + (v84 - v83) * v82, v74);
end;

function u1.ReleaseAt(p86: any, p87: number) -- Line: 207
    -- upvalues: u1 (copy)
    return u1.Sample(p86, p87):PointToWorldSpace(Vector3.new(0, 5.15, 7.6));
end;

function u1.DropPosition(p88: any, p89: any, p90: number) -- Line: 211
    -- upvalues: u1 (copy), Config (copy)
    local v91 = p89.DropOrigin or u1.ReleaseAt(p88.Route, p89.DropAt);
    local math_clamp_ret = math.clamp((p90 - p89.DropAt) / Config.DropSeconds, 0, 1);
    local math_min_ret = math.min(1, math_clamp_ret / u1.VerticalDropProgress);
    local v92 = 1 - (1 - math_min_ret) ^ 2;
    local Vector3_new_ret = Vector3.new(v91.X + (p89.Position.X - v91.X) * v92, v91.Y + (p89.Position.Y - v91.Y) * math_clamp_ret ^ 2, v91.Z + (p89.Position.Z - v91.Z) * v92);
    local v93 = math.sin(math_min_ret * 3.141592653589793) * 0.65;

    return CFrame.new(Vector3_new_ret) * CFrame.Angles(v93, math_min_ret * 2 * 3.141592653589793, -v93 * 0.5);
end;

function u1.HeldDropPosition(p94: any, p95: any, p96: number) -- Line: 226
    -- upvalues: u1 (copy)
    local v97 = u1.DropPosition(p94, p95, p96);

    return v97 + Vector3.new(0, 1, 0) * math.max(0, p95.Position.Y + u1.DropHoldHeight - v97.Y);
end;

return u1;