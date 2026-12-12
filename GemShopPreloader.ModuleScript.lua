-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

local function priceKey(p2, p3) -- Line: 6
    return ((p3 or p2.Kind ~= "Gamepass") and "Product" or "GamePass") .. ":" .. tostring(p3 and p2.ProductId or p2.Id);
end;

function u1.new(p4) -- Line: 11
    -- upvalues: u1 (copy)
    return setmetatable({
        Running = false,
        D = p4,
        Prices = {},
        Owned = {}
    }, u1);
end;

function u1.GetPrice(p5, p6, p7) -- Line: 15
    return p5.Prices[((p7 or p6.Kind ~= "Gamepass") and "Product" or "GamePass") .. ":" .. tostring(p7 and p6.ProductId or p6.Id)];
end;

function u1.MarkOwned(p8, p9) -- Line: 19
    p8.Owned[p9] = true;
end;

function u1.NextLuckTier(p10) -- Line: 23
    for i, v in p10.D.Catalog.LuckKeys do
        local v11 = p10.Owned[p10.D.Catalog.Items[v].Id];

        if v11 == nil then
            return nil;
        end;

        if not v11 then
            return i;
        end;
    end;

    return #p10.D.Catalog.LuckKeys + 1;
end;

function u1.Refresh(u12) -- Line: 32
    if u12.Running then
        return;
    end;

    u12.Running = true;
    u12.D.Defer(function() -- Line: 35
        -- upvalues: u12 (copy)
        while true do
            local v13 = {};
            local v14 = {};

            for _, v in u12.D.Catalog.Items do
                local u15 = v;

                for _, v2 in { false, true } do
                    local u16 = ((v2 or u15.Kind ~= "Gamepass") and "Product" or "GamePass") .. ":" .. tostring(v2 and u15.ProductId or u15.Id);

                    if not (u12.Prices[u16] or v14[u16]) then
                        v14[u16] = true;
                        table.insert(v13, function() -- Line: 44
                            -- upvalues: u12 (ref), u15 (copy), v2 (copy), u16 (copy)
                            local success, result = pcall(u12.D.Price, u15, v2);

                            if not success or type(result) ~= "table" then
                                return false;
                            end;

                            local v17 = result.IsForSale ~= false;

                            if v17 and (type(result.PriceInRobux) ~= "number" or (result.PriceInRobux < 0 or (result.PriceInRobux ~= result.PriceInRobux or result.PriceInRobux == (1 / 0)))) then
                                return false;
                            end;

                            u12.Prices[u16] = {
                                Available = v17,
                                Price = result.PriceInRobux
                            };

                            return true;
                        end);
                    end;
                end;

                if u15.Kind == "Gamepass" and u12.Owned[u15.Id] == nil then
                    table.insert(v13, function() -- Line: 56
                        -- upvalues: u12 (ref), u15 (copy)
                        local success, result = pcall(u12.D.Owns, u15.Id);

                        if not success or type(result) ~= "boolean" then
                            return false;
                        end;

                        if u12.Owned[u15.Id] ~= true then
                            u12.Owned[u15.Id] = result;
                        end;

                        return true;
                    end);
                end;
            end;

            if #v13 == 0 then
                break;
            end;

            local u18 = #v13;
            local u19 = false;

            for _, v in v13 do
                u12.D.Spawn(function() -- Line: 69
                    -- upvalues: v (copy), u19 (ref), u18 (ref)
                    if not v() then
                        u19 = true;
                    end;

                    u18 = u18 - 1;
                end);
            end;

            while u18 > 0 do
                u12.D.Wait();
            end;

            u12.D.Changed();

            if not u19 then
                break;
            end;

            u12.D.Wait(u12.D.RetrySeconds);

            if not u12.D.Present() then
                break;
            end;
        end;

        u12.Running = false;
    end);
end;

return u1;