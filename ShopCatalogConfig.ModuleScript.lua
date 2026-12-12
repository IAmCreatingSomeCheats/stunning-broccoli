-- Decompiled with Potassium's decompiler.

return {
    TryCooldown = 0.25,
    MaxTriedAccessories = 5,
    AssetRetrySeconds = 10,
    BundleRetrySeconds = 10,
    ViceCityDominus = table.freeze({
        AssetId = 136787934423008,
        StudioPrice = 599,
        StudioStock = 500,
        PurchaseBonusGems = 100000,
        PurchaseBonusEnabled = true,
        BonusAttribute = "ViceCityDominusBonusGranted"
    }),
    RobloxAssets = {
        [140455287969161] = true,
        [133333938101155] = true,
        [71975079599593] = true
    },
    Bundles = {
        [192] = {
            Name = "Korblox Deathspeaker",
            Accessories = { 139610147 }
        }
    },

    RequiresOriginalEntitlement = function(p1) -- Line: 30, Name: RequiresOriginalEntitlement
        local v2;

        if type(p1) == "table" then
            v2 = p1.robuxLimited ~= true;
        else
            v2 = false;
        end;

        return v2;
    end
};