-- Decompiled with Potassium's decompiler.

local MarketplaceService = game:GetService("MarketplaceService");

return table.freeze({
    Fetch = function(p1) -- Line: 5, Name: Fetch
        -- upvalues: MarketplaceService (copy)
        local success, result = pcall(MarketplaceService.GetProductInfoAsync, MarketplaceService, p1, Enum.InfoType.Asset);

        if not success then
            return {
                Available = false
            };
        end;

        local CollectiblesItemDetails = result.CollectiblesItemDetails;
        local v2;

        if type(result.PriceInRobux) == "number" then
            v2 = result.PriceInRobux;
        else
            v2 = nil;
        end;

        local v3;

        if type(result.Remaining) == "number" then
            v3 = result.Remaining;
        else
            v3 = nil;
        end;

        local v4;

        if CollectiblesItemDetails and type(CollectiblesItemDetails.TotalQuantity) == "number" then
            v4 = CollectiblesItemDetails.TotalQuantity;
        else
            v4 = nil;
        end;

        local v5;

        if result.IsForSale ~= true or (result.CanBeSoldInThisGame == false or CollectiblesItemDetails and CollectiblesItemDetails.IsForSale == false) or (v2 == nil or (v2 <= 0 or v3 == nil)) then
            v5 = false;
        else
            v5 = v3 > 0;
        end;

        return {
            Available = v5,
            Price = v2,
            Remaining = v3,
            Total = v4
        };
    end
});