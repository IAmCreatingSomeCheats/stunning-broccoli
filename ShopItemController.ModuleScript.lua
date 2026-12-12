-- Decompiled with Potassium's decompiler.

local GamepassOwnership = require(game:GetService("ReplicatedStorage"):WaitForChild("GamepassOwnership"));
local u1 = {};
u1.__index = u1;
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local AvatarEditorService = game:GetService("AvatarEditorService");
local ShopCatalogConfig = require(ReplicatedStorage:WaitForChild("ShopCatalogConfig"));
local VIPConfig = require(ReplicatedStorage:WaitForChild("VIPConfig"));
local RobuxLimitedListing = require(ReplicatedStorage:WaitForChild("RobuxLimitedListing"));
local ViceCityDominusPurchase = require(script.Parent:WaitForChild("ViceCityDominusPurchase"));
local ViceCityPack = require(ReplicatedStorage:WaitForChild("ViceCityPack"));
local ViceCityPackCard = require(script.Parent:WaitForChild("ViceCityPackCard"));
local AdventShop = require(script.Parent:WaitForChild("AdventShop"));
local ViceCityDominus = ShopCatalogConfig.ViceCityDominus;
local RobloxAssets = ShopCatalogConfig.RobloxAssets;
local u2 = game:GetService("RunService"):IsStudio();
local LocalPlayer = game:GetService("Players").LocalPlayer;

local function setPrice(p3, p4, p5) -- Line: 22
    local buy = p3:FindFirstChild("buy");
    local v6;

    if buy then
        v6 = buy:FindFirstChild("price");
    else
        v6 = buy;
    end;

    if buy then
        buy = buy:FindFirstChild("gemimage");
    end;

    if v6 then
        v6.Text = p4;
    end;

    if buy then
        buy.Visible = p5 == true;
    end;
end;

function u1.new(p7, u8) -- Line: 34
    -- upvalues: u1 (copy), ViceCityPack (copy), ViceCityPackCard (copy), ShopCatalogConfig (copy), ViceCityDominus (copy), RobloxAssets (copy), ReplicatedStorage (copy), AdventShop (copy)
    local v9 = {
        SecondaryMode = false,
        GiftMode = false,
        GemMode = false,
        Dependencies = u8,
        Panel = p7:FindFirstAncestor("shopFrame"),
        Records = {},
        RobloxRecords = {},
        LimitedRecords = {},
        ResaleRecords = {},
        PendingDirectPurchases = {
            Asset = {},
            Bundle = {}
        }
    };
    local u10 = setmetatable(v9, u1);
    local v11 = p7:FindFirstChild(ViceCityPack.CardName);

    if v11 then
        u10.PackCard = ViceCityPackCard.new(v11, u8);
    end;

    for _, child in p7:GetChildren() do
        local v12 = tonumber(child.Name);

        if child:IsA("Frame") and (v12 and (child.Name ~= "ignore" and not child:GetAttribute("SecondaryMarket"))) then
            local v13;

            if child:GetAttribute("ItemType") == "Bundle" then
                v13 = ShopCatalogConfig.Bundles[v12] ~= nil;
            else
                v13 = false;
            end;

            local v14;

            if v13 then
                v14 = nil;
            else
                v14 = u8.Limiteds[v12] or nil;
            end;

            local v15 = v12 == ViceCityDominus.AssetId;
            local v16;

            if v15 then
                v16 = v15;
            elseif v14 then
                v16 = v14.robuxLimited == true;
            else
                v16 = v14;
            end;

            local v17 = v13 or (v16 or RobloxAssets[v12] == true);

            if v17 or v14 then
                local u18 = u10.Records[v12];

                if not u18 then
                    u18 = {
                        Available = false,
                        NextPrompt = 0,
                        Id = v12,
                        IsRoblox = v17,
                        IsBundle = v13,
                        IsRobuxLimited = v16,
                        IsViceCityDominus = v15,
                        Data = v14,
                        Cards = {}
                    };
                    u10.Records[v12] = u18;
                    table.insert(v17 and u10.RobloxRecords or u10.LimitedRecords, u18);
                end;

                table.insert(u18.Cards, child);
                child.Visible = false;

                if v17 then
                    local buy = child:FindFirstChild("buy");
                    local v19;

                    if buy then
                        v19 = buy:FindFirstChild("price");
                    else
                        v19 = buy;
                    end;

                    if buy then
                        buy = buy:FindFirstChild("gemimage");
                    end;

                    if v19 then
                        v19.Text = "Loading";
                    end;

                    if buy then
                        buy.Visible = false;
                    end;
                end;

                local buy = child:FindFirstChild("buy");

                if buy then
                    buy.Activated:Connect(function() -- Line: 86
                        -- upvalues: u10 (copy), u18 (ref)
                        u10:Purchase(u18);
                    end);
                end;
            end;
        end;
    end;

    local SecondaryMarketCard = ReplicatedStorage:WaitForChild("SecondaryMarketCard");
    local v20 = {};

    for i in u8.Limiteds do
        table.insert(v20, i);
    end;

    table.sort(v20);

    for i, v in v20 do
        local v21 = u8.Limiteds[v];
        local v22 = SecondaryMarketCard:Clone();
        v22.Name = tostring(v);
        v22.LayoutOrder = i;
        v22:SetAttribute("SecondaryMarket", true);
        v22:SetAttribute("ItemType", "Asset");
        local v23 = v21.name ~= "" and v21.name or tostring(v);
        v22:SetAttribute("FullTitle", v23);
        v22:SetAttribute("DisplayTitle", v23);
        local v24 = v;

        for _, child in v22:GetChildren() do
            if child:IsA("TextLabel") and child:GetAttribute("ShopTitle") then
                child.Text = v23;
            end;
        end;

        local ArtworkSlot = v22.ArtworkSlot;
        local Artwork = ArtworkSlot.Artwork;
        Artwork.Image = "rbxthumb://type=Asset&id=" .. v24 .. "&w=420&h=420";
        local v25 = u10.Records[v24];

        if v25 then
            v25 = v25.Cards[1]:FindFirstChild("ArtworkSlot");
        end;

        local v26;

        if v25 then
            v26 = v25:FindFirstChild("Artwork");
        else
            v26 = v25;
        end;

        if v26 and v26:GetAttribute("SecondaryMarketArtwork") == true then
            Artwork.Image = v26.Image;
            ArtworkSlot.Position = v25.Position;
            ArtworkSlot.Size = v25.Size;
        end;

        v22.stock.Text = "Resale";
        local buy = v22:FindFirstChild("buy");
        local v27;

        if buy then
            v27 = buy:FindFirstChild("price");
        else
            v27 = buy;
        end;

        local v28 = buy and buy:FindFirstChild("gemimage");

        if v27 then
            v27.Text = "Loading";
        end;

        if v28 then
            v28.Visible = false;
        end;

        local u29 = {
            IsResale = true,
            Available = false,
            NextPrompt = 0,
            Id = v24,
            Data = v21,
            Cards = { v22 }
        };
        u10.ResaleRecords[v24] = u29;
        v22.buy.Activated:Connect(function() -- Line: 128
            -- upvalues: u10 (copy), u29 (copy)
            u10:Purchase(u29);
        end);
        v22.Parent = p7;
    end;

    u8.MarketplaceService.PromptPurchaseFinished:Connect(function(p30, p31, p32) -- Line: 133
        -- upvalues: u8 (copy), u10 (copy), ViceCityPack (ref)
        if p30 ~= u8.Player then
            return;
        end;

        u10:FinishDirectPurchase("Asset", p31, p32);
        local v33 = u10.Records[p31];

        if p32 and v33 then
            if v33.IsRobuxLimited then
                u10:RefreshRobuxLimited(v33);
            elseif ViceCityPack.ContainsAsset(p31) then
                v33.OwnershipChecked = false;
                u10:RefreshRecord(v33);
            end;
        end;

        if u10.ResaleRecords[p31] then
            u10:RefreshResale();
        end;
    end);
    u8.MarketplaceService.PromptBundlePurchaseFinished:Connect(function(p34, p35, p36) -- Line: 147
        -- upvalues: u8 (copy), u10 (copy)
        if p34 ~= u8.Player then
            return;
        end;

        u10:FinishDirectPurchase("Bundle", p35, p36);
        local v37 = u10.Records[p35];

        if p36 and (v37 and v37.IsBundle) then
            u10:RefreshBundle(v37);
        end;
    end);
    u8.Player:GetAttributeChangedSignal("VIPBenefits"):Connect(function() -- Line: 153
        -- upvalues: u10 (copy)
        for _, v in u10.LimitedRecords do
            u10:Render(v);
        end;

        if u10.Panel and u10.Panel.Visible then
            u10:Refresh();
        end;
    end);

    if u10.Panel then
        local function refreshOffers() -- Line: 158
            -- upvalues: u10 (copy)
            if not (u10.Panel.Parent and u10.Panel.Visible) then
                return;
            end;

            for _, v in u10.LimitedRecords do
                u10:Render(v);
            end;

            if u10.PackCard then
                u10.PackCard:Render();
            end;
        end;

        AdventShop.Changed:Connect(refreshOffers);
        u10.Panel:GetPropertyChangedSignal("Visible"):Connect(refreshOffers);
    end;

    return u10;
end;

function u1.FinishDirectPurchase(p38, p39, p40, p41) -- Line: 169
    local v42 = p38.PendingDirectPurchases[p39];
    local v43 = v42[p40];
    v42[p40] = nil;

    if v43 and (p41 == true and p38.Dependencies.OnPurchaseSucceeded) then
        p38.Dependencies.OnPurchaseSucceeded();
    end;
end;

function u1.PromptDirectPurchase(p44, p45, p46, p47) -- Line: 178
    local v48 = p44.PendingDirectPurchases[p45];
    local v49 = {};
    v48[p46] = v49;
    local success = pcall(p47);

    if not success and v48[p46] == v49 then
        v48[p46] = nil;
    end;

    return success;
end;

function u1.DiscountPrice(p50, p51) -- Line: 187
    local Data = p51.Data;

    if Data.vipProductId and not (Data.owned or (Data.waitingForClaim or (Data.hasGift or (p50.GiftMode or (p50.GemMode or (p50.SecondaryMode or p50.Dependencies.Player:GetAttribute("VIPBenefits") ~= true)))))) then
        return p51.VIPPrice, true;
    end;

    return nil, false;
end;

function u1.Render(p52, p53) -- Line: 197
    -- upvalues: u2 (copy), AdventShop (copy), LocalPlayer (copy), VIPConfig (copy)
    for _, v in p53.Cards do
        if p53.IsResale then
            v.Visible = p52.SecondaryMode and p53.Available;
            local v54 = p53.Price and (tostring(p53.Price) .. utf8.char(57346) or "Offsale") or "Offsale";
            local buy = v:FindFirstChild("buy");
            local v55;

            if buy then
                v55 = buy:FindFirstChild("price");
            else
                v55 = buy;
            end;

            if buy then
                buy = buy:FindFirstChild("gemimage");
            end;

            if v55 then
                v55.Text = v54;
            end;

            if buy then
                buy.Visible = false;
            end;
        elseif p53.IsRobuxLimited then
            v.Visible = (p53.Available or u2) and not (p52.GiftMode or p52.GemMode) and not p52.SecondaryMode;
            local v56 = p53.Price and (tostring(p53.Price) .. utf8.char(57346) or "Offsale") or "Offsale";
            local buy = v:FindFirstChild("buy");
            local v57;

            if buy then
                v57 = buy:FindFirstChild("price");
            else
                v57 = buy;
            end;

            if buy then
                buy = buy:FindFirstChild("gemimage");
            end;

            if v57 then
                v57.Text = v56;
            end;

            if buy then
                buy.Visible = false;
            end;

            local stock = v:FindFirstChild("stock");

            if stock then
                stock.Text = p53.Remaining and (tostring(p53.Remaining) .. " left" or "—") or "—";
            end;
        elseif p53.IsRoblox then
            v.Visible = p53.Available and not p52.GiftMode and not p52.SecondaryMode;
            local v58 = p53.IsBundle and p53.Owned and "Claimed" or (p53.Price and (tostring(p53.Price) .. utf8.char(57346) or "Offsale") or "Offsale");
            local buy = v:FindFirstChild("buy");
            local v59;

            if buy then
                v59 = buy:FindFirstChild("price");
            else
                v59 = buy;
            end;

            if buy then
                buy = buy:FindFirstChild("gemimage");
            end;

            if v59 then
                v59.Text = v58;
            end;

            if buy then
                buy.Visible = false;
            end;
        else
            local Data = p53.Data;
            v.Visible = p53.Available and not p52.SecondaryMode;
            local v60;

            if v.Visible and (p53.AdventClaimable and not (p52.GiftMode or (p52.GemMode or (Data.owned or (Data.waitingForClaim or Data.hasGift))))) then
                v60 = AdventShop.ForCard(p53.Id, Data);
            else
                v60 = nil;
            end;

            p53.AdventOffer = v60;
            AdventShop.RenderBadge(v, v60);

            if Data.loaded then
                local v61 = false;
                local v62 = p52.Dependencies.Player:GetAttribute("VIPBenefits") == true;
                local v63, v64 = p52:DiscountPrice(p53);
                local Icon = v:FindFirstChild("Icon");

                if Icon and Icon:IsA("ImageLabel") then
                    local v65;

                    if v60 == nil and Data.vipProductId ~= nil then
                        v65 = not (p52.GiftMode or (p52.SecondaryMode or Data.owned or (Data.hasGift or Data.waitingForClaim)));

                        if v65 then
                            if p52.GemMode then
                                v65 = Data.PriceInGems ~= nil;
                            else
                                v65 = not v62 or v63 ~= nil;
                            end;
                        end;
                    else
                        v65 = false;
                    end;

                    Icon.Visible = v65;
                end;

                local v66;

                if p52.GiftMode then
                    v66 = (Data.PriceInRobux or "Offsale") .. utf8.char(57346);
                elseif Data.owned and LocalPlayer.UserId ~= 7101628074 then
                    v66 = "Claimed";
                elseif Data.hasGift or Data.waitingForClaim then
                    v66 = "Claim";
                elseif p52.GemMode then
                    local v67 = VIPConfig.GemPrice(Data, v62);
                    v66 = v67 and (p52.Dependencies.FormatNumber(v67) or "Robux Only") or "Robux Only";
                    v61 = v67 ~= nil;
                elseif v60 then
                    v66 = AdventShop.PriceText(AdventShop.GetPrice(v60, p52.Panel and p52.Panel.Visible));
                elseif v64 and not v63 then
                    if p53.Loading then
                        v66 = "Checking VIP…";
                    else
                        v66 = "VIP unavailable";
                    end;
                else
                    local v68 = v63 or Data.PriceInRobux;
                    v66 = v68 and tostring(v68) .. utf8.char(57346) or "Offsale";
                end;

                local buy = v:FindFirstChild("buy");
                local v69;

                if buy then
                    v69 = buy:FindFirstChild("price");
                else
                    v69 = buy;
                end;

                if buy then
                    buy = buy:FindFirstChild("gemimage");
                end;

                if v69 then
                    v69.Text = v66;
                end;

                if buy then
                    buy.Visible = v61 == true;
                end;

                local buy2 = v:FindFirstChild("buy");

                if buy2 then
                    buy2 = buy2:FindFirstChild("OriginalPrice");
                end;

                local v70;

                if buy2 then
                    v70 = buy2:GetAttribute("AdventOriginalPriceText");
                else
                    v70 = buy2;
                end;

                if v70 then
                    if v60 and type(Data.PriceInRobux) == "number" then
                        v70 = AdventShop.PriceText(Data.PriceInRobux);
                    end;

                    buy2.Text = v70;
                end;

                local stock = v:FindFirstChild("stock");

                if stock and p53.Remaining then
                    stock.Text = p53.Remaining .. " left";
                end;
            end;
        end;
    end;
end;

function u1.SetModes(p71, p72, p73) -- Line: 275
    p71.GiftMode = p72 == true;
    p71.GemMode = p73 == true;

    if p71.PackCard then
        p71.PackCard:SetModes(p71.GiftMode, p71.GemMode or p71.SecondaryMode);
    end;

    for _, v in p71.RobloxRecords do
        p71:Render(v);
    end;

    for _, v in p71.LimitedRecords do
        p71:Render(v);
    end;
end;

function u1.SetSecondaryMode(p74, p75) -- Line: 287
    p74.SecondaryMode = p75 == true;
    p74.Panel:SetAttribute("SecondaryMarket", p74.SecondaryMode);

    if p74.PackCard then
        p74.PackCard:SetModes(p74.GiftMode, p74.GemMode or p74.SecondaryMode);
    end;

    for _, v in p74.Records do
        p74:Render(v);
    end;

    for _, v in p74.ResaleRecords do
        if p74.SecondaryMode then
            v.Available = false;
        end;

        p74:Render(v);
    end;

    p74:RefreshResale();
end;

function u1.UpdateResale(p76, p77, p78) -- Line: 303
    local v79;

    if p78 == nil or (p78.HasResellers ~= true or type(p78.LowestResalePrice) ~= "number") then
        v79 = false;
    else
        v79 = p78.LowestResalePrice > 0;
    end;

    p77.Available = v79;
    local v80;

    if p77.Available then
        v80 = p78.LowestResalePrice or nil;
    else
        v80 = nil;
    end;

    p77.Price = v80;

    if p78 then
        local v81 = p77.Data.name ~= "" and p77.Data.name or p78.Name;

        for _, v in p77.Cards do
            v:SetAttribute("FullTitle", v81);
            v:SetAttribute("DisplayTitle", v81);

            for _, child in v:GetChildren() do
                if child:IsA("TextLabel") and child:GetAttribute("ShopTitle") then
                    child.Text = v81;
                end;
            end;
        end;
    end;

    p76:Render(p77);
end;

function u1.RefreshResale(u82) -- Line: 322
    -- upvalues: AvatarEditorService (copy)
    if not u82.SecondaryMode or u82.ResaleLoading then
        return;
    end;

    u82.ResaleLoading = true;
    task.spawn(function() -- Line: 327
        -- upvalues: u82 (copy), AvatarEditorService (ref)
        local u83 = {};

        for i in u82.ResaleRecords do
            table.insert(u83, i);
        end;

        local success, result = pcall(function() -- Line: 332
            -- upvalues: AvatarEditorService (ref), u83 (copy)
            return AvatarEditorService:GetBatchItemDetailsAsync(u83, Enum.AvatarItemType.Asset);
        end);
        local v84 = {};

        if success then
            for _, v in result do
                v84[v.Id] = v;
            end;
        end;

        for i, v in u82.ResaleRecords do
            u82:UpdateResale(v, v84[i]);
        end;

        u82.ResaleLoading = false;

        if not success then
            warn("Could not refresh secondary market", result);
        end;
    end);
end;

function u1.Purchase(u85, u86) -- Line: 351
    -- upvalues: AvatarEditorService (copy), u2 (copy), ReplicatedStorage (copy), AdventShop (copy)
    if u86.IsViceCityDominus then
        u85:PurchaseViceCityDominus(u86);

        return;
    end;

    if not u86.IsResale then
        if u85.SecondaryMode then
            return;
        end;

        if not u86.Available then
            return;
        end;

        if not u86.IsRoblox then
            if not u86.AdventOffer then
                if u85.GiftMode or not u86.Data.owned then
                    local v87, v88 = u85:DiscountPrice(u86);

                    if v88 and not v87 then
                        u85.Dependencies.Notify(u86.Loading and "Checking the VIP price. Please try again in a moment." or "The VIP price is unavailable right now.");

                        return;
                    end;

                    u85.Dependencies.PurchaseLimited(u86.Id, v88);
                end;

                return;
            end;

            local v89, v90 = AdventShop.Purchase(u86.AdventOffer, u86.Id);

            if not v89 then
                u85.Dependencies.Notify(v90 or "The Advent checkout could not be opened.");
            end;

            u85:Render(u86);

            return;
        end;

        if u85.GiftMode or u86.IsBundle and u86.Owned or os.clock() < u86.NextPrompt then
            return;
        end;

        if u86.IsRobuxLimited then
            if u2 or (u85.GemMode or u86.Purchasing) then
                return;
            end;

            u86.Purchasing = true;
            u85:RefreshRobuxLimited(u86);
            u86.Purchasing = false;
            u86.NextPrompt = os.clock() + 2;

            if u85.GiftMode or (u85.GemMode or (u85.SecondaryMode or u85.Panel and not u85.Panel.Visible)) then
                return;
            end;

            if not u86.Available then
                u85.Dependencies.Notify("This UGC is no longer available.");

                return;
            end;
        else
            u86.NextPrompt = os.clock() + 2;
        end;

        local ObserveAdEarningsPrompt = ReplicatedStorage:FindFirstChild("ObserveAdEarningsPrompt");

        if ObserveAdEarningsPrompt then
            pcall(function() -- Line: 419
                -- upvalues: ObserveAdEarningsPrompt (copy), u86 (copy)
                ObserveAdEarningsPrompt:InvokeServer(u86.IsBundle and "Bundle" or "Asset", u86.Id, false);
            end);
        end;

        if not u85:PromptDirectPurchase(u86.IsBundle and "Bundle" or "Asset", u86.Id, function() -- Line: 420
            -- upvalues: u86 (copy), u85 (copy)
            if u86.IsBundle then
                u85.Dependencies.MarketplaceService:PromptBundlePurchase(u85.Dependencies.Player, u86.Id);

                return;
            end;

            u85.Dependencies.MarketplaceService:PromptPurchase(u85.Dependencies.Player, u86.Id);
        end) then
            u85.Dependencies.Notify("Roblox couldn\'t open the purchase. Please try again shortly.");
        end;

        return;
    end;

    if not (u85.SecondaryMode and (u86.Available and (not u86.Purchasing and os.clock() >= u86.NextPrompt))) then
        return;
    end;

    u86.Purchasing = true;
    u86.NextPrompt = os.clock() + 2;
    local success, result = pcall(function() -- Line: 362
        -- upvalues: AvatarEditorService (ref), u86 (copy)
        return AvatarEditorService:GetItemDetailsAsync(u86.Id, Enum.AvatarItemType.Asset);
    end);
    u85:UpdateResale(u86, success and result and result or nil);

    if not u85.SecondaryMode then
        u86.Purchasing = false;

        return;
    end;

    if not u86.Available then
        u86.Purchasing = false;
        u85.Dependencies.Notify(success and "This UGC is no longer being resold." or "Roblox couldn\'t check this listing. Please try again shortly.");

        return;
    end;

    local ObserveAdEarningsPrompt = game:GetService("ReplicatedStorage"):FindFirstChild("ObserveAdEarningsPrompt");

    if ObserveAdEarningsPrompt then
        pcall(function() -- Line: 378
            -- upvalues: ObserveAdEarningsPrompt (copy), u86 (copy)
            ObserveAdEarningsPrompt:InvokeServer("Asset", u86.Id, true);
        end);
    end;

    local v91 = u85:PromptDirectPurchase("Asset", u86.Id, function() -- Line: 380
        -- upvalues: u85 (copy), u86 (copy)
        u85.Dependencies.MarketplaceService:PromptPurchase(u85.Dependencies.Player, u86.Id);
    end);
    u86.Purchasing = false;
    u86.NextPrompt = os.clock() + 2;

    if not v91 then
        u85.Dependencies.Notify("Roblox couldn\'t open the purchase. Please try again shortly.");
    end;
end;

function u1.RefreshBundle(u92, u93) -- Line: 449
    -- upvalues: AvatarEditorService (copy)
    local success, result = pcall(function() -- Line: 450
        -- upvalues: AvatarEditorService (ref), u93 (copy)
        return AvatarEditorService:GetItemDetailsAsync(u93.Id, Enum.AvatarItemType.Bundle);
    end);

    if success then
        local v94;

        if result.IsPurchasable == true then
            v94 = type(result.Price) == "number";
        else
            v94 = false;
        end;

        u93.Available = v94;
        u93.Price = result.Price;
        local success2, result2 = pcall(function() -- Line: 456
            -- upvalues: u92 (copy), u93 (copy)
            return u92.Dependencies.MarketplaceService:PlayerOwnsBundleAsync(u92.Dependencies.Player, u93.Id);
        end);

        if success2 then
            u93.Owned = result2;
            u93.Available = result2 == true and true or u93.Available;
        end;
    else
        u93.Available = false;
    end;

    u92:Render(u93);
end;

function u1.PurchaseViceCityDominus(p95, p96) -- Line: 469
    -- upvalues: ViceCityDominusPurchase (copy), u2 (copy)
    if p95.GiftMode or (p95.GemMode or (p95.SecondaryMode or (p96.Purchasing or (ViceCityDominusPurchase.IsPromptOpen() or not (p96.Available or u2))))) then
        return;
    end;

    p96.Purchasing = true;
    p95:RefreshRobuxLimited(p96);
    p96.Purchasing = false;

    if p95.GiftMode or (p95.GemMode or (p95.SecondaryMode or p95.Panel and not p95.Panel.Visible)) then
        return;
    end;

    if p96.Available or u2 then
        if ViceCityDominusPurchase.Prompt() == false then
            p95.Dependencies.Notify("Roblox couldn\'t open the purchase. Please try again shortly.");
        end;

        return;
    end;

    p95.Dependencies.Notify("This UGC is no longer available.");
end;

function u1.RefreshRobuxLimited(p97, p98) -- Line: 490
    -- upvalues: RobuxLimitedListing (copy), u2 (copy), ViceCityDominus (copy)
    local v99 = RobuxLimitedListing.Fetch(p98.Id);
    p98.Available = v99.Available;

    if u2 and (p98.IsViceCityDominus and not p98.Available) then
        p98.Price = ViceCityDominus.StudioPrice;
        p98.Remaining = ViceCityDominus.StudioStock;
    else
        p98.Price = v99.Price;
        p98.Remaining = v99.Remaining;
    end;

    p97:Render(p98);
end;

function u1.RefreshRoblox(u100, u101) -- Line: 503
    if u101.IsRobuxLimited then
        u100:RefreshRobuxLimited(u101);

        return;
    end;

    if u101.IsBundle then
        u100:RefreshBundle(u101);

        return;
    end;

    local success, result = pcall(function() -- Line: 512
        -- upvalues: u100 (copy), u101 (copy)
        return u100.Dependencies.MarketplaceService:GetProductInfoAsync(u101.Id, Enum.InfoType.Asset);
    end);

    if success then
        local CollectiblesItemDetails = result.CollectiblesItemDetails;
        local v102;

        if result.IsForSale == true and type(result.PriceInRobux) == "number" then
            if CollectiblesItemDetails then
                CollectiblesItemDetails = CollectiblesItemDetails.IsForSale == false;
            end;

            v102 = not CollectiblesItemDetails;
        else
            v102 = false;
        end;

        u101.Available = v102;
        u101.Price = result.PriceInRobux;
    else
        u101.Available = false;
    end;

    u100:Render(u101);
end;

function u1.RefreshLimited(u103, u104) -- Line: 527
    -- upvalues: ViceCityPack (copy), GamepassOwnership (copy), u2 (copy), VIPConfig (copy)
    local Data = u104.Data;
    local MarketplaceService = u103.Dependencies.MarketplaceService;
    local success, result = pcall(function() -- Line: 530
        -- upvalues: MarketplaceService (copy), u104 (copy)
        return MarketplaceService:GetProductInfoAsync(u104.Id, Enum.InfoType.Asset);
    end);
    local success2, result2 = pcall(function() -- Line: 533
        -- upvalues: MarketplaceService (copy), Data (copy)
        return MarketplaceService:GetProductInfoAsync(Data.gamepassId, Enum.InfoType.GamePass);
    end);
    local v105 = ViceCityPack.ContainsAsset(u104.Id);

    if u103.PackCard and v105 then
        u103.PackCard:SetComponent(u104.Id, success and result and result or nil, success2 and result2 and result2 or nil);
    end;

    local v106;

    if success then
        v106 = ViceCityPack.IsClaimable(result);
    else
        v106 = success;
    end;

    u104.AdventClaimable = v106;

    if not (success and success2) then
        u104.Available = false;
        u104.VIPPrice = nil;

        return;
    end;

    Data.loaded = true;
    Data.PriceInRobux = result2.PriceInRobux;
    u104.Remaining = result.Remaining or 0;
    local v107;

    if v105 then
        v107 = ViceCityPack.IsClaimable(result);
    else
        v107 = u104.Remaining > 0;
    end;

    u104.Available = v107;

    if not u104.OwnershipChecked then
        local success3, result3 = pcall(function() -- Line: 551
            -- upvalues: MarketplaceService (copy), u103 (copy), u104 (copy)
            return MarketplaceService:PlayerOwnsAssetAsync(u103.Dependencies.Player, u104.Id);
        end);
        local success4, result4 = pcall(function() -- Line: 554
            -- upvalues: GamepassOwnership (ref), u103 (copy), Data (copy)
            return GamepassOwnership.OwnsUserId(u103.Dependencies.Player.UserId, Data.gamepassId);
        end);

        if success3 and result3 then
            Data.owned = true;
        elseif success4 and result4 or Data.hasGift then
            Data.waitingForClaim = true;
        end;

        u104.OwnershipChecked = success3 and success4;
    end;

    u104.VIPPrice = nil;

    if Data.vipProductId and (u104.Available and (result2.IsForSale == true and (type(Data.PriceInRobux) == "number" and (result.IsForSale == true and (result.IsLimitedUnique == true and (result.PriceInRobux == 0 and not (Data.owned or (Data.waitingForClaim or (Data.hasGift or not u2 and u103.Dependencies.Player:GetAttribute("VIPBenefits") ~= true))))))))) then
        local success3, result3 = pcall(MarketplaceService.GetProductInfoAsync, MarketplaceService, Data.vipProductId, Enum.InfoType.Product);

        if success3 and (result3.IsForSale == true and (type(result3.PriceInRobux) == "number" and (result3.PriceInRobux > 0 and (result3.PriceInRobux < Data.PriceInRobux and math.ceil(Data.PriceInRobux * (100 - VIPConfig.UGCDiscountPercent) / 100) >= result3.PriceInRobux)))) then
            u104.VIPPrice = result3.PriceInRobux;
        end;
    end;
end;

local function refreshRecord(p108, p109) -- Line: 579
    if p109.Loading then
        return;
    end;

    p109.Loading = true;
    local v110;

    if p109.IsRoblox then
        v110 = p108.RefreshRoblox;
    else
        v110 = p108.RefreshLimited;
    end;

    local success, result = pcall(v110, p108, p109);
    p109.Loading = false;

    if not success then
        warn("Could not refresh shop item", p109.Id, result);
    end;

    if not p109.IsRoblox then
        local success2, result2 = pcall(p108.Render, p108, p109);

        if not success2 then
            warn("Could not render shop item", p109.Id, result2);
        end;
    end;
end;

function u1.RefreshRecord(p111, p112) -- Line: 592
    -- upvalues: refreshRecord (copy)
    if p112 and not p112.Loading then
        task.spawn(refreshRecord, p111, p112);
    end;
end;

function u1.GetAdventCard(p113, p114) -- Line: 596
    if not p114.Pack then
        local v115 = nil;

        for _, v in p113.LimitedRecords do
            if v.AdventOffer == p114 then
                for _, v2 in v.Cards do
                    if v2.Visible and not (v115 and (v2.LayoutOrder >= v115.LayoutOrder and (v2.LayoutOrder ~= v115.LayoutOrder or v2.Name >= v115.Name))) then
                        v115 = v2;
                    end;
                end;
            end;
        end;

        return v115;
    end;

    local PackCard = p113.PackCard;

    if PackCard then
        if p113.PackCard.AdventOffer == p114 then
            PackCard = p113.PackCard.Frame;
        else
            PackCard = false;
        end;
    end;

    if PackCard and PackCard.Visible then
        return PackCard;
    end;

    return nil;
end;

function u1.Refresh(u116) -- Line: 616
    -- upvalues: refreshRecord (copy)
    u116:RefreshResale();

    if u116.PackCard then
        u116.PackCard:RefreshPrices();
    end;

    if u116.Refreshing then
        return;
    end;

    local table_clone_ret = table.clone(u116.LimitedRecords);
    table.move(u116.RobloxRecords, 1, #u116.RobloxRecords, #table_clone_ret + 1, table_clone_ret);
    local math_min_ret = math.min(4, #table_clone_ret);

    if math_min_ret == 0 then
        return;
    end;

    u116.Refreshing = true;
    local u117 = 0;

    for i = 1, math_min_ret do
        task.defer(function() -- Line: 628
            -- upvalues: u117 (ref), table_clone_ret (copy), refreshRecord (ref), u116 (copy), math_min_ret (ref)
            while u117 < #table_clone_ret do
                u117 = u117 + 1;
                refreshRecord(u116, table_clone_ret[u117]);
            end;

            math_min_ret = math_min_ret - 1;

            if math_min_ret == 0 then
                u116.Refreshing = false;
            end;
        end);
        local _ = i;
    end;
end;

return u1;