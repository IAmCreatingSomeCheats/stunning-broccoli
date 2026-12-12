-- Decompiled with Potassium's decompiler.

local PurchaseIds = require(script.Parent:WaitForChild("PurchaseIds"));
local u1 = {
    Name = "Vice City Pack",
    CardName = "ViceCityPack",
    FreeAssetId = 93454047682041,
    OwnershipAttribute = "ViceCityPackUnlocked",
    GiftRecordKey = "ViceCityPackGift",
    GamePassId = PurchaseIds["Vice City Pack"],
    GiftProductId = PurchaseIds["Vice City Pack Gift"],
    AssetIds = table.freeze({ 115375053223530, 132372136899399, 87206754651346, 93454047682041 })
};

function u1.ContainsAsset(p2) -- Line: 14
    -- upvalues: u1 (copy)
    return table.find(u1.AssetIds, p2) ~= nil;
end;

function u1.IsClaimable(p3) -- Line: 18
    if type(p3) ~= "table" then
        return false;
    end;

    local CollectiblesItemDetails = p3.CollectiblesItemDetails;
    local v4;

    if p3.IsForSale == true and (p3.CanBeSoldInThisGame == true and (p3.IsLimitedUnique == true and (p3.PriceInRobux == 0 and (type(p3.Remaining) == "number" and (p3.Remaining > 0 and (p3.MinimumMembershipLevel == nil or p3.MinimumMembershipLevel == 0)))))) then
        v4 = type(CollectiblesItemDetails) ~= "table" and true or CollectiblesItemDetails.IsForSale ~= false;
    else
        v4 = false;
    end;

    return v4;
end;

function u1.SalePrice(p5) -- Line: 28
    if type(p5) == "table" and (p5.IsForSale == true and (type(p5.PriceInRobux) == "number" and (p5.PriceInRobux > 0 and p5.PriceInRobux < (1 / 0)))) then
        return p5.PriceInRobux;
    end;

    return nil;
end;

function u1.ReadSalePrice(p6, p7, p8) -- Line: 36
    -- upvalues: u1 (copy)
    local success, result = pcall(p6.GetProductInfoAsync, p6, p7, p8);

    if success then
        return u1.SalePrice(result);
    end;

    return nil;
end;

return table.freeze(u1);