-- Decompiled with Potassium's decompiler.

local u1 = {};
local table_freeze_ret = table.freeze({
    Kind = "Gems",
    Label = "20K Gems",
    Icon = "gems",
    Gems = 20000
});
u1[1] = table_freeze_ret;
u1[2] = table_freeze_ret;
u1[3] = table_freeze_ret;
u1[4] = table_freeze_ret;
u1[5] = table_freeze_ret;
u1[6] = table_freeze_ret;
u1[7] = table_freeze_ret;
u1[8] = table_freeze_ret;
u1[9] = table_freeze_ret;
u1[10] = table_freeze_ret;
u1[11] = table_freeze_ret;
u1[12] = table_freeze_ret;
u1[13] = table_freeze_ret;
u1[14] = table_freeze_ret;
u1[15] = table_freeze_ret;
u1[16] = table_freeze_ret;
u1[17] = table_freeze_ret;
u1[18] = table_freeze_ret;
u1[19] = table_freeze_ret;
u1[20] = table_freeze_ret;
u1[21] = table_freeze_ret;
u1[22] = table_freeze_ret;
u1[23] = table_freeze_ret;
u1[24] = table_freeze_ret;

local function reward(p2: number, p3: string, p4: string, p5: string, p6: number?) -- Line: 15
    -- upvalues: u1 (copy)
    u1[p2] = table.freeze({
        Kind = p3,
        Label = p4,
        Icon = p5,
        Gems = p6
    });
end;

u1[2] = table.freeze({
    Kind = "VIP",
    Label = "VIP for 1 Day",
    Icon = "vip",
    Gems = nil
});
u1[3] = table.freeze({
    Kind = "Offer",
    Label = "30% Off Snowflake Valk",
    Icon = "offer",
    Gems = nil
});
u1[4] = table.freeze({
    Kind = "Offer",
    Label = "25% Off Blizzard Dominus",
    Icon = "offer",
    Gems = nil
});
u1[5] = table.freeze({
    Kind = "Offer",
    Label = "20% Off Frozen Queen of the Night",
    Icon = "offer",
    Gems = nil
});
u1[6] = table.freeze({
    Kind = "Offer",
    Label = "20% Off 10M Gems",
    Icon = "offer",
    Gems = nil
});
u1[10] = table.freeze({
    Kind = "Offer",
    Label = "20% Off 10M Gems",
    Icon = "offer",
    Gems = nil
});
u1[11] = table.freeze({
    Kind = "Offer",
    Label = "20% Off Korblox Domino Crown",
    Icon = "offer",
    Gems = nil
});
u1[12] = table.freeze({
    Kind = "VIP",
    Label = "VIP for 1 Day",
    Icon = "vip",
    Gems = nil
});
u1[13] = table.freeze({
    Kind = "Offer",
    Label = "25% Off Vice City Pack",
    Icon = "offer",
    Gems = nil
});
u1[17] = table.freeze({
    Kind = "Offer",
    Label = "25% Off 100M Gems",
    Icon = "offer",
    Gems = nil
});
u1[18] = table.freeze({
    Kind = "Offer",
    Label = "25% Off Vice City Clockwork Shades",
    Icon = "offer",
    Gems = nil
});
u1[19] = table.freeze({
    Kind = "Offer",
    Label = "25% Off Vice City Clockwork Headphones",
    Icon = "offer",
    Gems = nil
});
u1[20] = table.freeze({
    Kind = "Offer",
    Label = "40% Off 100M Gems",
    Icon = "offer",
    Gems = nil
});
u1[22] = table.freeze({
    Kind = "DoubleGems",
    Label = "2× Gems for 1 Day",
    Icon = "double-gems",
    Gems = nil
});
u1[23] = table.freeze({
    Kind = "VIP",
    Label = "VIP for 1 Day",
    Icon = "vip",
    Gems = nil
});
u1[24] = table.freeze({
    Kind = "Offer",
    Label = "100K Free Gems + UGC Offer",
    Icon = "offer",
    Gems = 100000
});
local v7 = {
    [3] = {
        AssetId = 118748877331296,
        Percent = 30,
        Price = 525
    },
    [4] = {
        AssetId = 102695466433436,
        Percent = 25,
        Price = 824
    },
    [5] = {
        AssetId = 109505145290302,
        Percent = 20,
        Price = 660
    },
    [6] = {
        GemKey = "10M Gems",
        Percent = 20,
        Price = 2320
    },
    [10] = {
        GemKey = "10M Gems",
        Percent = 20,
        Price = 2320
    },
    [11] = {
        AssetId = 87993217755563,
        Percent = 20,
        Price = 996
    },
    [13] = {
        Pack = true,
        Percent = 25,
        Price = 2136
    },
    [17] = {
        GemKey = "100M Gems",
        Percent = 25,
        Price = 20925
    },
    [18] = {
        AssetId = 82483205395369,
        Percent = 25,
        Price = 618
    },
    [19] = {
        AssetId = 105466703788635,
        Percent = 25,
        Price = 618
    },
    [20] = {
        GemKey = "100M Gems",
        Percent = 40,
        Price = 16740
    },
    [24] = {
        Choice = true,
        Price = 399
    }
};

for _, v in v7 do
    table.freeze(v);
end;

return table.freeze({
    RedeemedAttribute = "AdventRedeemedOffers",
    Year = 2026,
    Duration = 86400,
    Offers = table.freeze(v7),

    IsPositiveInteger = function(p8) -- Line: 52, Name: isPositiveInteger
        local v9;

        if type(p8) == "number" and (p8 > 0 and p8 < 9007199254740992) then
            v9 = p8 % 1 == 0;
        else
            v9 = false;
        end;

        return v9;
    end,

    IsOriginal = function(p10) -- Line: 56, Name: isOriginal
        local v11;

        if type(p10) == "table" then
            local gamepassId = p10.gamepassId;

            if type(gamepassId) == "number" and (gamepassId > 0 and gamepassId < 9007199254740992) then
                v11 = gamepassId % 1 == 0;
            else
                v11 = false;
            end;

            if v11 then
                v11 = p10.robuxLimited ~= true;
            end;
        else
            v11 = false;
        end;

        return v11;
    end,

    IsChoice = function(p12) -- Line: 60, Name: isChoice
        local v13;

        if type(p12) == "table" then
            local gamepassId = p12.gamepassId;

            if type(gamepassId) == "number" and (gamepassId > 0 and gamepassId < 9007199254740992) then
                v13 = gamepassId % 1 == 0;
            else
                v13 = false;
            end;

            if v13 then
                v13 = p12.robuxLimited ~= true;
            end;
        else
            v13 = false;
        end;

        if v13 then
            local vipProductId = p12.vipProductId;

            if type(vipProductId) == "number" and (vipProductId > 0 and vipProductId < 9007199254740992) then
                v13 = vipProductId % 1 == 0;
            else
                v13 = false;
            end;

            if v13 then
                if type(p12.name) == "string" then
                    v13 = p12.name ~= "";
                else
                    v13 = false;
                end;
            end;
        end;

        return v13;
    end,

    GetSalePrice = function(p14, p15) -- Line: 64, Name: getSalePrice
        if type(p15) == "table" and p15.IsForSale == true then
            local PriceInRobux = p15.PriceInRobux;
            local v16;

            if type(PriceInRobux) == "number" and (PriceInRobux > 0 and PriceInRobux < 9007199254740992) then
                v16 = PriceInRobux % 1 == 0;
            else
                v16 = false;
            end;

            if v16 and (p15.UserBasePriceInRobux or p15.PriceInRobux) == p14.Price then
                return p15.PriceInRobux;
            end;
        end;

        return nil;
    end,

    IsInsideZone = function(p17: userdata?, p18: userdata, p19: number?) -- Line: 72, Name: isInsideZone
        if not p17 then
            return false;
        end;

        local HumanoidRootPart = p17:FindFirstChild("HumanoidRootPart");
        local v20 = p17:FindFirstChildOfClass("Humanoid");

        if not (HumanoidRootPart and (HumanoidRootPart:IsA("BasePart") and (v20 and v20.Health > 0))) then
            return false;
        end;

        local Attribute = p18:GetAttribute("Radius");
        local Attribute2 = p18:GetAttribute("Height");

        if type(Attribute) ~= "number" or (Attribute <= 0 or (type(Attribute2) ~= "number" or Attribute2 <= 0)) then
            return false;
        end;

        local v21 = p19 or 0;
        local v22 = Attribute + v21;
        local v23 = p18.CFrame:PointToObjectSpace(HumanoidRootPart.Position);
        local v24;

        if v23.X * v23.X + v23.Z * v23.Z <= v22 * v22 then
            v24 = math.abs(v23.Y) <= Attribute2 / 2 + v21;
        else
            v24 = false;
        end;

        return v24;
    end,

    Rewards = table.freeze(u1)
});