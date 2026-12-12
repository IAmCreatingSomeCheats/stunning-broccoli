-- Decompiled with Potassium's decompiler.

local PurchaseIds = require(script.Parent.PurchaseIds);
local v1 = {
    ["10K Gems"] = 10000,
    ["100K Gems"] = 100000,
    ["1M Gems"] = 1000000,
    ["10M Gems"] = 10000000,
    ["100M Gems"] = 100000000,
    ["1B Gems"] = 1000000000
};
local v2 = {
    Items = {},
    LuckKeys = { "2x Roll Luck", "4x Roll Luck", "8x Roll Luck", "16x Roll Luck" }
};

for _, v in { "10K Gems", "100K Gems", "1M Gems", "10M Gems", "100M Gems", "1B Gems", "2x Roll Speed", "Auto Roll", "2x Roll Luck", "4x Roll Luck", "8x Roll Luck", "16x Roll Luck", "2x Gems", "Fly", "Santa\'s Sleigh" } do
    local v3 = v1[v];
    local Items = v2.Items;
    local v4 = {
        Key = v,
        Name = v,
        Kind = v3 and "Gems" or "Gamepass",
        Id = PurchaseIds[v],
        ProductId = PurchaseIds[v .. " Gift"]
    };
    local v5;

    if v3 then
        v5 = nil;
    else
        v5 = PurchaseIds[v];
    end;

    v4.PassId = v5;
    v4.Gems = v3;
    v4.LuckTier = table.find(v2.LuckKeys, v);
    Items[v] = v4;
end;

return v2;