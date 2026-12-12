-- Decompiled with Potassium's decompiler.

local PurchaseIds = require(script.Parent.PurchaseIds);
local u1 = {
    SubscriptionId = "EXP-3581727289418842681",
    GroupId = 934682899,
    GroupRoleId = 781979066,
    UGCDiscountPercent = 10,
    GamePassId = PurchaseIds["VIP Lifetime"],
    MonthProductId = PurchaseIds["VIP 1 Month"]
};

function u1.GemPrice(p2: any, p3: boolean) -- Line: 13
    -- upvalues: u1 (copy)
    local PriceInGems = p2.PriceInGems;

    if type(PriceInGems) ~= "number" then
        return nil;
    end;

    if not (p3 and p2.vipProductId) then
        return PriceInGems;
    end;

    local math_floor_ret = math.floor(PriceInGems * (100 - u1.UGCDiscountPercent) / 100);

    return math.max(1, math_floor_ret);
end;

return table.freeze(u1);