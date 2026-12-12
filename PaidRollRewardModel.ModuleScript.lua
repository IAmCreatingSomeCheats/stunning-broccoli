-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {
    Ultra = true,
    Golden = true,
    Astra = true
};
u1.Kinds = table.freeze({ "Golden", "Ultra", "Astra" });
u1.MaxItems = 5;
u1.MaxRollsPerOutcome = 100;
u1.MaxGemsPerOutcome = 1000000000;

local function integer(p3: any, p4: number) -- Line: 12
    local v5;

    if type(p3) == "number" and (p3 == p3 and (p3 > 0 and p3 <= p4)) then
        v5 = p3 % 1 == 0;
    else
        v5 = false;
    end;

    return v5;
end;

function u1.ReadItems(p6) -- Line: 16
    -- upvalues: u1 (copy), u2 (copy)
    if type(p6) ~= "table" or (#p6 < 1 or #p6 > u1.MaxItems) then
        return nil;
    end;

    local v7 = {};
    local v8 = 0;
    local v9 = {};

    for i, v in p6 do
        if type(i) ~= "number" or (i % 1 ~= 0 or (i < 1 or (#p6 < i or type(v) ~= "table"))) then
            return nil;
        end;

        local Type = v.Type;
        local v10;

        if Type == "Gems" then
            v10 = u1.MaxGemsPerOutcome;
        else
            v10 = Type == "UGC" and 1 or u1.MaxRollsPerOutcome;
        end;

        if Type ~= "Gems" and (Type ~= "Rolls" and Type ~= "UGC") then
            return nil;
        end;

        local Amount = v.Amount;
        local v11;

        if type(Amount) == "number" and (Amount == Amount and (Amount > 0 and Amount <= v10)) then
            v11 = Amount % 1 == 0;
        else
            v11 = false;
        end;

        if not v11 then
            return nil;
        end;

        local v12;

        if Type == "Rolls" then
            if type(v.RollType) ~= "string" or not u2[v.RollType] then
                return nil;
            end;

            v12 = Type .. v.RollType;
            v8 = v8 + v.Amount;
        else
            if v.RollType ~= nil then
                return nil;
            end;

            v12 = Type;
        end;

        if v7[v12] or u1.MaxRollsPerOutcome < v8 then
            return nil;
        end;

        v7[v12] = true;
        table.insert(v9, {
            Type = Type,
            Amount = v.Amount,
            RollType = v.RollType
        });
    end;

    if #v9 == #p6 then
        return v9;
    end;

    return nil;
end;

function u1.Number(p13: number) -- Line: 40
    if p13 >= 1000000 then
        return tostring(p13 / 1000000) .. "M";
    end;

    if p13 >= 1000 then
        return tostring(p13 / 1000) .. "K";
    end;

    return tostring(p13);
end;

function u1.ItemName(p14: table, p15: boolean?, p16: boolean?) -- Line: 46
    -- upvalues: u1 (copy)
    if p14.Type == "Gems" then
        return u1.Number(p14.Amount * (p15 and 2 or 1)) .. " Gems";
    end;

    return p14.Type == "UGC" and "Free UGC" or tostring(p14.Amount) .. " " .. tostring(p14.RollType) .. (p16 and "" or (p14.Amount == 1 and " Roll" or " Rolls"));
end;

function u1.Name(p17: table, p18: boolean?, p19: boolean?, p20: string?) -- Line: 53
    -- upvalues: u1 (copy)
    local v21 = {};

    for _, v in p17 do
        table.insert(v21, u1.ItemName(v, p18, p19));
    end;

    return table.concat(v21, p20 or " + ");
end;

local u22 = {
    ["50K Gems"] = { {
            Type = "Gems",
            Amount = 50000
        } },
    ["75K Gems"] = { {
            Type = "Gems",
            Amount = 75000
        } },
    ["100K Gems"] = { {
            Type = "Gems",
            Amount = 100000
        } },
    ["1K Gems"] = { {
            Type = "Gems",
            Amount = 1000
        } },
    ["3K Gems"] = { {
            Type = "Gems",
            Amount = 3000
        } },
    ["Free UGC"] = { {
            Type = "UGC",
            Amount = 1
        } },
    ["1 Ultra Roll"] = { {
            Type = "Rolls",
            RollType = "Ultra",
            Amount = 1
        } },
    ["3 Ultra Rolls"] = { {
            Type = "Rolls",
            RollType = "Ultra",
            Amount = 3
        } },
    ["10 Golden Rolls"] = { {
            Type = "Rolls",
            RollType = "Golden",
            Amount = 10
        } }
};

function u1.Legacy(p23: string) -- Line: 73
    -- upvalues: u22 (copy), u1 (copy)
    if u22[p23] then
        return u1.ReadItems(u22[p23]);
    end;

    return nil;
end;

function u1.ItemsForReward(p24) -- Line: 77
    -- upvalues: u1 (copy)
    if not p24.Items then
        return p24.Name == "Free UGC" and { {
                Type = "UGC",
                Amount = 1
            } } or (p24.RollType and {
            {
                Type = "Rolls",
                RollType = p24.RollType,
                Amount = p24.Rolls
            }
        } or {
            {
                Type = "Gems",
                Amount = p24.Gems
            }
        });
    end;

    local v25 = u1.ReadItems(p24.Items);

    return assert(v25, "Invalid reward items");
end;

function u1.Compile(p26) -- Line: 85
    -- upvalues: u2 (copy), u1 (copy)
    for i in u2 do
        local v27 = type(p26[i]) == "table";
        assert(v27, "Missing paid roll: " .. i);
    end;

    for i, v in p26 do
        local v28 = u2[i];
        local v29 = "Unknown paid roll: " .. tostring(i);
        assert(v28, v29);
        local v30;

        if type(v.Rewards) == "table" and #v.Rewards >= 1 then
            v30 = #v.Rewards <= 12;
        else
            v30 = false;
        end;

        assert(v30, i .. " needs 1–12 outcomes");
        local v31 = i;
        local v32 = {};
        local v33 = 0;

        for _, v2 in v.Rewards do
            local v34;

            if type(v2.Id) == "string" and (#v2.Id > 0 and #v2.Id <= 60) then
                v34 = not v32[v2.Id];
            else
                v34 = false;
            end;

            assert(v34, v31 .. " reward IDs must be unique");
            local v35;

            if type(v2.Weight) == "number" and v2.Weight > 0 then
                v35 = v2.Weight <= 100;
            else
                v35 = false;
            end;

            assert(v35, v31 .. " has invalid odds");
            v32[v2.Id] = true;
            local v36 = u1.ReadItems(v2.Items);
            v2.Items = assert(v36, v31 .. "." .. v2.Id .. " has invalid or repeated items");
            v2.Name = u1.Name(v2.Items);
            v33 = v33 + v2.Weight;
        end;

        local v37 = math.abs(v33 - 100) < 1e-6;
        assert(v37, v31 .. " odds must total 100%");
    end;

    local v38 = {
        Ultra = 1,
        Golden = 1,
        Astra = 1
    };
    local v39 = false;

    for i = 1, 256 do
        local _ = i;
        local v40 = {};
        local v41 = 0;

        for i2, v in p26 do
            local v42 = i2;
            local v43 = 1;

            for _, v2 in v.Rewards do
                local v44 = v2;

                for _, v3 in v2.Items do
                    if v3.Type == "Rolls" then
                        v43 = v43 + v44.Weight / 100 * v3.Amount * v38[v3.RollType];
                    end;
                end;
            end;

            assert(v43 <= 100, "Paid roll bonus chains must average at most 100 rolls");
            v40[v42] = v43;
            local math_abs_ret = math.abs(v43 - v38[v42]);
            v41 = math.max(v41, math_abs_ret);
        end;

        if v41 < 1e-6 then
            v39 = true;
            break;
        end;

        v38 = v40;
    end;

    assert(v39, "Paid roll bonus chains must terminate; reduce circular roll rewards");

    for _, v in p26 do
        local v45 = v;

        for _, v2 in v.Rewards do
            local v46 = v2;

            for _, v3 in v2.Items do
                table.freeze(v3);
            end;

            table.freeze(v46.Items);
            table.freeze(v46);
        end;

        table.freeze(v45.Rewards);

        for _, v2 in v45.Products do
            table.freeze(v2);
        end;

        table.freeze(v45.Products);
        table.freeze(v45);
    end;

    return table.freeze(p26);
end;

return table.freeze(u1);