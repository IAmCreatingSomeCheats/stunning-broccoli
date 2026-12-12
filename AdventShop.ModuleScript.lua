-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local MarketplaceService = game:GetService("MarketplaceService");
local AdventCalendarConfig = require(ReplicatedStorage.AdventCalendarConfig);
local PurchaseIds = require(ReplicatedStorage.PurchaseIds);
local ViceCityPack = require(ReplicatedStorage.ViceCityPack);
local LocalPlayer = Players.LocalPlayer;
local AdventOfferRequest = ReplicatedStorage:WaitForChild("AdventOfferRequest");
local BindableEvent = Instance.new("BindableEvent");
local BindableEvent2 = Instance.new("BindableEvent");
local u1 = {
    Changed = BindableEvent.Event,
    OpenRequested = BindableEvent2.Event
};
local u2 = {};
local u3 = {};
local u4 = setmetatable({}, {
    __mode = "k"
});
local utf8_char_ret = utf8.char(57346);
local u5 = nil;
local u6 = false;

function u1.FormatTime(p7) -- Line: 22
    local math_ceil_ret = math.ceil(p7 / 60);
    local math_max_ret = math.max(0, math_ceil_ret);
    local math_floor_ret = math.floor(math_max_ret / 60);

    if math_floor_ret >= 24 then
        return string.format("%dd %02dh %02dm", math.floor(math_floor_ret / 24), math_floor_ret % 24, math_max_ret % 60);
    end;

    return string.format("%02dh %02dm", math_floor_ret, math_max_ret % 60);
end;

function u1.Get(p8) -- Line: 31
    -- upvalues: u2 (copy), LocalPlayer (copy), AdventCalendarConfig (copy)
    local v9 = u2[p8];

    if not v9 or workspace:GetServerTimeNow() >= v9.ExpiresAt then
        return nil;
    end;

    local v10 = LocalPlayer:GetAttribute(AdventCalendarConfig.RedeemedAttribute) or 0;
    local bit32_lshift_ret = bit32.lshift(1, p8 - 1);

    if bit32.band(v10, bit32_lshift_ret) == 0 then
        return v9;
    end;

    return nil;
end;

function u1.ForCard(p11, p12) -- Line: 38
    -- upvalues: u2 (copy), ViceCityPack (copy), AdventCalendarConfig (copy), u1 (copy)
    local v13 = nil;

    for i, v in u2 do
        if (v.AssetId == p11 or (v.GemKey == p11 or v.Pack and p11 == ViceCityPack.CardName) or v.Choice and (type(p11) == "number" and AdventCalendarConfig.IsChoice(p12))) and ((not v13 or v13.Day < i) and u1.Get(i)) then
            v13 = v;
        end;
    end;

    return v13;
end;

local function updateTimer() -- Line: 50
    -- upvalues: u5 (ref), LocalPlayer (copy), Players (copy), u2 (copy), u1 (copy), BindableEvent (copy), updateTimer (copy)
    if u5 then
        task.cancel(u5);
        u5 = nil;
    end;

    if LocalPlayer.Parent ~= Players then
        return;
    end;

    local ServerTimeNow = workspace:GetServerTimeNow();
    local v14 = (1 / 0);

    for i in u2 do
        local v15 = u1.Get(i);

        if v15 then
            local v16 = v15.ExpiresAt - ServerTimeNow;
            local v17 = v16 - (math.ceil(v16 / 60) - 1) * 60;
            v14 = math.min(v14, v17);
        end;
    end;

    if v14 == (1 / 0) then
        return;
    end;

    u5 = task.delay(math.max(0.05, v14), function() -- Line: 68
        -- upvalues: u5 (ref), LocalPlayer (ref), Players (ref), BindableEvent (ref), updateTimer (ref)
        u5 = nil;

        if LocalPlayer.Parent ~= Players then
            return;
        end;

        BindableEvent:Fire();
        updateTimer();
    end);
end;

function u1.Update(p18) -- Line: 76
    -- upvalues: AdventCalendarConfig (copy), u2 (copy), PurchaseIds (copy), u3 (copy), BindableEvent (copy), updateTimer (copy)
    for i, v in AdventCalendarConfig.Offers do
        local v19 = p18[tostring(i)];
        local v20 = u2[i];

        if not v20 or v20.ExpiresAt ~= v19 then
            if type(v19) == "number" then
                local table_clone_ret = table.clone(v);
                table_clone_ret.Day = i;
                table_clone_ret.ExpiresAt = v19;
                table_clone_ret.ProductId = PurchaseIds[("Advent %d Day %d"):format(AdventCalendarConfig.Year, i)];
                u2[i] = table_clone_ret;
            else
                u2[i] = nil;
            end;

            u3[i] = nil;
        end;
    end;

    BindableEvent:Fire();
    updateTimer();
end;

function u1.Open(p21) -- Line: 97
    -- upvalues: u1 (copy), BindableEvent2 (copy)
    if u1.Get(p21) then
        BindableEvent2:Fire(p21);
    end;
end;

function u1.GetPrice(u22, p23) -- Line: 101
    -- upvalues: u3 (copy), AdventCalendarConfig (copy), MarketplaceService (copy), BindableEvent (copy)
    local u24 = u3[u22.Day];

    if p23 and not (u24 and (u24.Loading or os.clock() < u24.NextCheck)) and AdventCalendarConfig.IsPositiveInteger(u22.ProductId) then
        u24 = u24 or {};
        u3[u22.Day] = u24;
        u24.Loading = true;
        task.defer(function() -- Line: 108
            -- upvalues: MarketplaceService (ref), u22 (copy), u3 (ref), u24 (ref), AdventCalendarConfig (ref), BindableEvent (ref)
            local success, result = pcall(MarketplaceService.GetProductInfoAsync, MarketplaceService, u22.ProductId, Enum.InfoType.Product);

            if u3[u22.Day] ~= u24 then
                return;
            end;

            local v25;

            if success then
                v25 = AdventCalendarConfig.GetSalePrice(u22, result) or false;
            else
                v25 = false;
            end;

            u24.Value = v25;
            u24.NextCheck = os.clock() + 12;
            u24.Loading = false;
            BindableEvent:Fire();
        end);
    end;

    local v26;

    if u24 then
        v26 = u24.Value;
    else
        v26 = nil;
    end;

    return v26;
end;

local function positionBadge(p27, p28, p29) -- Line: 120
    local Attribute = p28:GetAttribute("AdventPreferredPosition");
    local Y = p27.AbsoluteSize.Y;

    if not (Attribute and (Y > 0 and p29.AbsoluteSize.Y > 0)) then
        return;
    end;

    local ButtonScale = p29:FindFirstChild("ButtonScale");
    local Y2 = p29.AbsoluteSize.Y;
    local v30 = ButtonScale and math.max(ButtonScale.Scale, 0.01) or 1;
    local Scale = Attribute.Y.Scale;
    local v31 = (p29.AbsolutePosition.Y - p27.AbsolutePosition.Y + p29.AbsoluteSize.Y / 2 - Y2 / v30 / 2) / Y - p28.Size.Y.Scale / 2 - math.max(4 / Y, 0.014);
    local math_min_ret = math.min(Scale, v31);
    p28.Position = UDim2.fromScale(Attribute.X.Scale, math_min_ret);
end;

function u1.RenderBadge(u32, p33) -- Line: 133
    -- upvalues: utf8_char_ret (copy), u1 (copy), u4 (copy), positionBadge (copy)
    local AdventOffer = u32:FindFirstChild("AdventOffer");

    if not AdventOffer then
        return;
    end;

    AdventOffer.Visible = p33 ~= nil;

    if not p33 then
        return;
    end;

    local Discount = AdventOffer.Discount;
    local v34;

    if p33.Percent then
        v34 = ("%d%% OFF"):format(p33.Percent);
    else
        v34 = tostring(p33.Price) .. utf8_char_ret;
    end;

    Discount.Text = v34;
    AdventOffer.Countdown.Text = u1.FormatTime(p33.ExpiresAt - workspace:GetServerTimeNow()) .. " LEFT";
    local buy = u32:FindFirstChild("buy");

    if not buy then
        return;
    end;

    if not u4[AdventOffer] then
        u4[AdventOffer] = true;
        buy:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 145
            -- upvalues: AdventOffer (copy), positionBadge (ref), u32 (copy), buy (copy)
            if AdventOffer.Parent and AdventOffer.Visible then
                positionBadge(u32, AdventOffer, buy);
            end;
        end);
    end;

    positionBadge(u32, AdventOffer, buy);
end;

function u1.PriceText(p35, p36) -- Line: 152
    -- upvalues: utf8_char_ret (copy)
    if p35 == nil then
        return "Checking…";
    end;

    if not p35 then
        return "Offsale";
    end;

    if p36 then
        return utf8_char_ret .. " " .. tostring(p35);
    end;

    return tostring(p35) .. utf8_char_ret;
end;

function u1.Purchase(p37, p38) -- Line: 158
    -- upvalues: u6 (ref), u1 (copy), AdventOfferRequest (copy)
    if u6 then
        return false, "Finish the current checkout first.";
    end;

    if u1.Get(p37.Day) ~= p37 then
        return false, "This Advent offer is no longer active.";
    end;

    local Price = u1.GetPrice(p37, true);

    if not Price then
        local v39 = false;

        if Price == false then
            return v39, "This Advent offer is off sale.";
        end;

        return v39, "The Advent price is still loading.";
    end;

    u6 = true;
    local v40, v41, v42 = pcall(AdventOfferRequest.InvokeServer, AdventOfferRequest, "purchase", p37.Day, p38);
    u6 = false;

    if v40 then
        return v41 == true, v42;
    end;

    return false, "The Advent purchase could not be opened. Try again.";
end;

LocalPlayer:GetAttributeChangedSignal(AdventCalendarConfig.RedeemedAttribute):Connect(function() -- Line: 171
    -- upvalues: BindableEvent (copy), updateTimer (copy)
    BindableEvent:Fire();
    updateTimer();
end);

return u1;