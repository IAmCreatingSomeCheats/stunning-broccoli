-- Decompiled with Potassium's decompiler.

local ViceCityPack = require(game:GetService("ReplicatedStorage"):WaitForChild("ViceCityPack"));
local AdventShop = require(script.Parent:WaitForChild("AdventShop"));
local u1 = {};
u1.__index = u1;
local utf8_char_ret = utf8.char(57346);

local function formatPrice(p2) -- Line: 9
    -- upvalues: utf8_char_ret (copy)
    return not p2 and "—" or tostring(p2) .. utf8_char_ret;
end;

function u1.new(p3, u4) -- Line: 13
    -- upvalues: ViceCityPack (copy), u1 (copy), AdventShop (copy)
    local v5 = {};

    for _, v in ViceCityPack.AssetIds do
        v5[v] = p3.CardBody["Price_" .. v];
    end;

    local u6 = setmetatable({
        NextRequest = 0,
        GiftMode = false,
        Hidden = false,
        Frame = p3,
        Buy = p3.buy,
        Labels = v5,
        Dependencies = u4,
        Stock = {},
        ComponentPrices = {},
        GiftComponentPrices = {},
        Offers = {},
        Loading = {}
    }, u1);
    p3.buy.Activated:Connect(function() -- Line: 32
        -- upvalues: u6 (copy), AdventShop (ref), u4 (copy), ViceCityPack (ref)
        if not (u6.Frame.Visible and (u6.Buy.Interactable and os.clock() >= u6.NextRequest)) then
            return;
        end;

        u6.NextRequest = os.clock() + 3;

        if u6.AdventOffer then
            local v7, v8 = AdventShop.Purchase(u6.AdventOffer);

            if not v7 then
                u4.Notify(v8 or "The Advent checkout could not be opened.");
            end;
        else
            u4.PurchaseLimited(ViceCityPack.GamePassId, false);
        end;
    end);
    u4.Player:GetAttributeChangedSignal(ViceCityPack.OwnershipAttribute):Connect(function() -- Line: 42
        -- upvalues: u6 (copy)
        u6:Render();
    end);
    u6:Render();

    return u6;
end;

function u1.SetModes(p9, p10, p11) -- Line: 49
    local v12 = p9.GiftMode ~= p10 and true or p9.Hidden ~= p11;
    p9.GiftMode = p10;
    p9.Hidden = p11;
    p9:Render();

    if v12 and not p11 then
        p9:RefreshPrices();
    end;
end;

function u1.SetComponent(p13, p14, p15, p16) -- Line: 57
    -- upvalues: ViceCityPack (copy)
    p13.Stock[p14] = ViceCityPack.IsClaimable(p15);
    p13.ComponentPrices[p14] = ViceCityPack.SalePrice(p16);
    p13:Render();
end;

function u1.RefreshPrices(u17) -- Line: 63
    -- upvalues: ViceCityPack (copy)
    local GiftMode = u17.GiftMode;

    if u17.Hidden or u17.Loading[GiftMode] then
        return;
    end;

    u17.Loading[GiftMode] = true;
    task.defer(function() -- Line: 67
        -- upvalues: u17 (copy), GiftMode (copy), ViceCityPack (ref)
        local MarketplaceService = u17.Dependencies.MarketplaceService;
        local v18;

        if GiftMode then
            v18 = ViceCityPack.GiftProductId;
        else
            v18 = ViceCityPack.GamePassId;
        end;

        local v19;

        if GiftMode then
            v19 = Enum.InfoType.Product;
        else
            v19 = Enum.InfoType.GamePass;
        end;

        local v20 = ViceCityPack.ReadSalePrice(MarketplaceService, v18, v19);

        if GiftMode then
            local v21 = {};

            for _, v in ViceCityPack.AssetIds do
                v21[v] = ViceCityPack.ReadSalePrice(MarketplaceService, u17.Dependencies.Limiteds[v].devproduct, Enum.InfoType.Product);
            end;

            u17.GiftComponentPrices = v21;
        end;

        u17.Offers[GiftMode] = v20 or false;
        u17.Loading[GiftMode] = nil;
        u17:Render();
    end);
end;

function u1.Render(p22) -- Line: 86
    -- upvalues: ViceCityPack (copy), utf8_char_ret (copy), AdventShop (copy)
    local v23 = not p22.GiftMode and p22.Dependencies.Player:GetAttribute(ViceCityPack.OwnershipAttribute);
    local v24 = p22.Offers[p22.GiftMode];
    local v25;

    if p22.GiftMode then
        v25 = p22.GiftComponentPrices;
    else
        v25 = p22.ComponentPrices;
    end;

    local v26 = 0;
    local v27 = 0;
    local v28 = true;
    local v29 = true;
    local v30 = true;

    for _, v in ViceCityPack.AssetIds do
        if p22.Stock[v] ~= true then
            v29 = false;
        end;

        local v31 = v25[v];

        if not v31 then
            v30 = false;
        end;

        v27 = v27 + (v31 or 0);

        if v ~= ViceCityPack.FreeAssetId then
            if not v31 then
                v28 = false;
            end;

            v26 = v26 + (v31 or 0);
        end;
    end;

    if v24 then
        if v28 then
            v28 = v24 <= v26;
        end;
    else
        v28 = v24;
    end;

    for i, v in p22.Labels do
        local v32;

        if i == ViceCityPack.FreeAssetId and v28 then
            v32 = "FREE";
        else
            local v33 = v25[i];
            v32 = not v33 and "—" or tostring(v33) .. utf8_char_ret;
        end;

        v.Text = v32;
    end;

    local v34;

    if p22.Hidden or (not v29 or (p22.GiftMode or v23)) then
        v34 = nil;
    else
        v34 = AdventShop.ForCard(ViceCityPack.CardName);
    end;

    p22.AdventOffer = v34;
    AdventShop.RenderBadge(p22.Frame, v34);
    local v35;

    if v28 == true then
        v35 = v34 == nil;
    else
        v35 = false;
    end;

    p22.Frame.Promotion.Visible = v35;
    local v36 = not p22.Hidden;

    if v36 then
        if v29 then
            v29 = type(v24) == "number" and true or v34 ~= nil;
        end;
    else
        v29 = v36;
    end;

    local v37;

    if v29 then
        v37 = not v23;
    else
        v37 = v29;
    end;

    local v38 = not (v37 and (v30 and not v34)) and 0 or math.floor((v27 - v24) * 100 / v27);
    p22.Buy.Discount.Visible = v38 > 0;

    if v38 > 0 then
        p22.Buy.Discount.Text = v38 .. "% OFF";
    end;

    local v39 = p22.Frame:FindFirstAncestor("shopFrame");
    local v40;

    if v34 then
        if v39 then
            v39 = v39.Visible;
        end;

        v40 = AdventShop.GetPrice(v34, v39);
    else
        v40 = nil;
    end;

    local price = p22.Buy.price;
    local v41;

    if v23 then
        v41 = "Unlocked";
    elseif v34 then
        v41 = AdventShop.PriceText(v40);
    else
        v41 = not v29 and "Loading" or (not v24 and "—" or tostring(v24) .. utf8_char_ret);
    end;

    price.Text = v41;
    p22.Buy.Active = v37;
    p22.Buy.Interactable = v37;
    p22.Buy.Selectable = v37;
    p22.Frame.Visible = v29;
end;

return u1;