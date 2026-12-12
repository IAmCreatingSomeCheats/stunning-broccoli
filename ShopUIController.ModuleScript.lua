-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local SoundService = game:GetService("SoundService");
local ShopButtonAnimation = require(script.Parent:WaitForChild("ShopButtonAnimation"));
local UGCShopMobileLayout = require(script.Parent:WaitForChild("UGCShopMobileLayout"));
local ViceCityPack = require(game:GetService("ReplicatedStorage"):WaitForChild("ViceCityPack"));
local u1 = {};
local TweenInfo_new_ret = TweenInfo.new(0.85, Enum.EasingStyle.Linear);
local u2 = (-1 / 0);
local u3 = setmetatable({}, {
    __mode = "k"
});
local u4 = setmetatable({}, {
    __mode = "k"
});
local TweenInfo_new_ret2 = TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret3 = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

local function playSound(p5: string) -- Line: 22
    -- upvalues: SoundService (copy)
    local ShopSounds = SoundService:FindFirstChild("ShopSounds");

    if ShopSounds then
        ShopSounds = ShopSounds:FindFirstChild(p5);
    end;

    if ShopSounds and (ShopSounds:IsA("Sound") and (ShopSounds.SoundId ~= "" and ShopSounds.Volume > 0)) then
        SoundService:PlayLocalSound(ShopSounds);
    end;
end;

function u1.PlayPurchaseSuccess() -- Line: 30
    -- upvalues: playSound (copy)
    playSound("PurchaseSuccess");
end;

function u1.BindButton(p6: userdata) -- Line: 34
    -- upvalues: ShopButtonAnimation (copy), u2 (ref), playSound (copy)
    if not p6:FindFirstChild("ButtonScale") then
        return;
    end;

    ShopButtonAnimation.Bind(p6, {
        Center = true,
        HoverBrightness = 0.23,

        OnHover = function() -- Line: 39, Name: OnHover
            -- upvalues: u2 (ref), playSound (ref)
            local os_clock_ret = os.clock();

            if os_clock_ret - u2 >= 0.07 then
                u2 = os_clock_ret;
                playSound("Hover");
            end;
        end,

        OnActivate = function() -- Line: 46, Name: OnActivate
            -- upvalues: playSound (ref)
            playSound("Click");
        end
    });
end;

function u1.SetTrying(p7: userdata, p8: boolean) -- Line: 50
    -- upvalues: u3 (copy), ShopButtonAnimation (copy)
    local TextLabel = p7:FindFirstChild("TextLabel");
    local UIGradient = p7:FindFirstChild("UIGradient");
    local v9 = u3[p7];

    if not v9 then
        v9 = {
            Background = p7.BackgroundColor3
        };
        local v10;

        if UIGradient then
            v10 = UIGradient.Color or nil;
        else
            v10 = nil;
        end;

        v9.Gradient = v10;
        u3[p7] = v9;
    end;

    if TextLabel then
        TextLabel.Text = p8 and "Untry" or "Try";
    end;

    ShopButtonAnimation.SetPalette(p7, v9.Background, p8 and (UIGradient and ColorSequence.new(Color3.fromRGB(168, 128, 255), Color3.fromRGB(91, 52, 234))) or v9.Gradient);
    p7:SetAttribute("Trying", p8);
end;

local function bindPurchaseStyle(u11: userdata) -- Line: 67
    -- upvalues: ShopButtonAnimation (copy)
    local price = u11:FindFirstChild("price");
    local DisplayPrice = u11:FindFirstChild("DisplayPrice");
    local ClaimedDisplay = u11:FindFirstChild("ClaimedDisplay");
    local PurchaseCheck = u11:FindFirstChild("PurchaseCheck");
    local UIGradient = u11:FindFirstChild("UIGradient");
    local BackgroundColor3 = u11.BackgroundColor3;
    local u12;

    if UIGradient then
        u12 = UIGradient.Color or nil;
    else
        u12 = nil;
    end;

    if not (price and DisplayPrice) then
        return;
    end;

    local function render() -- Line: 79
        -- upvalues: price (copy), DisplayPrice (copy), ClaimedDisplay (copy), PurchaseCheck (copy), ShopButtonAnimation (ref), u11 (copy), BackgroundColor3 (copy), UIGradient (copy), u12 (copy)
        local v13 = price.Text == "Claimed" and true or price.Text == "Unlocked";
        DisplayPrice.Text = price.Text;
        DisplayPrice.Visible = not v13;

        if ClaimedDisplay then
            ClaimedDisplay.Text = price.Text;
            ClaimedDisplay.Visible = v13;
        end;

        if PurchaseCheck then
            PurchaseCheck.Visible = v13;
        end;

        ShopButtonAnimation.SetPalette(u11, BackgroundColor3, v13 and (UIGradient and ColorSequence.new(Color3.fromRGB(223, 226, 232), Color3.fromRGB(143, 149, 163))) or u12);
    end;

    price:GetPropertyChangedSignal("Text"):Connect(render);
    render();
end;

local function bindArtworkHover(p14: userdata, u15: userdata) -- Line: 99
    -- upvalues: TweenService (copy), TweenInfo_new_ret2 (copy), TweenInfo_new_ret3 (copy)
    local Scale = u15.Scale;
    local u16 = nil;

    local function animate(p17: number, p18: userdata) -- Line: 103
        -- upvalues: u16 (ref), TweenService (ref), u15 (copy)
        if u16 then
            u16:Cancel();
        end;

        u16 = TweenService:Create(u15, p18, {
            Scale = p17
        });
        u16:Play();
    end;

    p14.MouseEnter:Connect(function() -- Line: 110
        -- upvalues: Scale (copy), TweenInfo_new_ret2 (ref), u16 (ref), TweenService (ref), u15 (copy)
        if u16 then
            u16:Cancel();
        end;

        u16 = TweenService:Create(u15, TweenInfo_new_ret2, {
            Scale = Scale * 1.08
        });
        u16:Play();
    end);
    p14.MouseLeave:Connect(function() -- Line: 113
        -- upvalues: Scale (copy), TweenInfo_new_ret3 (ref), u16 (ref), TweenService (ref), u15 (copy)
        if u16 then
            u16:Cancel();
        end;

        u16 = TweenService:Create(u15, TweenInfo_new_ret3, {
            Scale = Scale
        });
        u16:Play();
    end);

    return function() -- Line: 117
        -- upvalues: u16 (ref), u15 (copy), Scale (copy)
        if u16 then
            u16:Cancel();
            u16 = nil;
        end;

        u15.Scale = Scale;
    end;
end;

local function bindCard(u19: userdata, p20: table) -- Line: 126
    -- upvalues: ViceCityPack (copy), u4 (copy), u1 (copy), bindPurchaseStyle (copy), bindArtworkHover (copy)
    if not (u19:IsA("Frame") and (tonumber(u19.Name) or u19.Name == ViceCityPack.CardName)) or u4[u19] then
        return;
    end;

    u4[u19] = true;
    local buy = u19:FindFirstChild("buy");

    for _, child in u19:GetChildren() do
        if child:IsA("GuiButton") then
            u1.BindButton(child);
        end;
    end;

    if buy then
        bindPurchaseStyle(buy);
    end;

    local u21 = {};

    local function bindSlot(p22: userdata?) -- Line: 138
        -- upvalues: u21 (copy), bindArtworkHover (ref)
        if not (p22 and p22:IsA("GuiObject")) then
            return;
        end;

        local Artwork = p22:FindFirstChild("Artwork");

        if Artwork then
            Artwork = Artwork:FindFirstChild("HoverScale");
        end;

        if Artwork and Artwork:IsA("UIScale") then
            local v23 = bindArtworkHover(p22, Artwork);
            table.insert(u21, v23);
        end;
    end;

    if u19.Name == ViceCityPack.CardName then
        local CardBody = u19:FindFirstChild("CardBody");

        for _, v in ViceCityPack.AssetIds do
            local v24;

            if CardBody then
                v24 = CardBody:FindFirstChild("Artwork_" .. v);
            else
                v24 = CardBody;
            end;

            bindSlot(v24);
        end;
    else
        bindSlot(u19:FindFirstChild("ArtworkSlot"));
    end;

    if #u21 > 0 then
        p20[u19] = function() -- Line: 157, Name: reset
            -- upvalues: u21 (copy)
            for _, v in u21 do
                v();
            end;
        end;

        u19:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 161
            -- upvalues: u19 (copy), u21 (copy)
            if not u19.Visible then
                for _, v in u21 do
                    v();
                end;
            end;
        end);
    end;
end;

local function bindGloss(u25: userdata, u26: any, u27: userdata, u28: function) -- Line: 167
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy), RunService (copy)
    local u29 = u25:FindFirstAncestorWhichIsA("ScreenGui");
    local u30 = nil;
    local Random_new_ret = Random.new();
    local u31 = nil;
    local u32 = nil;
    local u33 = nil;

    local function shopOpen() -- Line: 175
        -- upvalues: u29 (copy), u25 (copy), u26 (copy)
        local v34 = u29.Enabled and u25.Visible and u26:IsPanelOpen(u25);

        return v34;
    end;

    local function canSweep(p35: userdata) -- Line: 179
        -- upvalues: u29 (copy)
        if not (p35.Active and p35.Interactable) then
            return false;
        end;

        local ClaimedDisplay = p35:FindFirstChild("ClaimedDisplay");

        if ClaimedDisplay and (ClaimedDisplay:IsA("GuiObject") and ClaimedDisplay.Visible) then
            return false;
        end;

        local AbsolutePosition = p35.AbsolutePosition;
        local AbsoluteSize = p35.AbsoluteSize;
        local v36 = AbsolutePosition + AbsoluteSize;

        if AbsoluteSize.X < 1 or AbsoluteSize.Y < 1 then
            return false;
        end;

        local v37 = p35;

        while p35 and p35 ~= u29 do
            if p35:IsA("GuiObject") then
                if not p35.Visible then
                    return false;
                end;

                if p35 ~= v37 and (p35.ClipsDescendants or p35:IsA("ScrollingFrame")) then
                    local AbsolutePosition2 = p35.AbsolutePosition;
                    local v38 = p35:IsA("ScrollingFrame") and p35.AbsoluteWindowSize or p35.AbsoluteSize;

                    if AbsolutePosition.X < AbsolutePosition2.X or (AbsolutePosition.Y < AbsolutePosition2.Y or (v36.X > AbsolutePosition2.X + v38.X or v36.Y > AbsolutePosition2.Y + v38.Y)) then
                        return false;
                    end;
                end;
            end;

            p35 = p35.Parent;
        end;

        local AbsolutePosition2 = u29.AbsolutePosition;
        local AbsoluteSize2 = u29.AbsoluteSize;
        local v39;

        if p35 == u29 and (AbsolutePosition.X >= AbsolutePosition2.X and (AbsolutePosition.Y >= AbsolutePosition2.Y and v36.X <= AbsolutePosition2.X + AbsoluteSize2.X)) then
            v39 = v36.Y <= AbsolutePosition2.Y + AbsoluteSize2.Y;
        else
            v39 = false;
        end;

        return v39;
    end;

    local function clearSweep() -- Line: 207
        -- upvalues: u32 (ref), u33 (ref), u30 (ref)
        local v40 = u32;
        u32 = nil;

        if u33 then
            u33:Disconnect();
            u33 = nil;
        end;

        if u30 then
            u30:Destroy();
            u30 = nil;
        end;

        if v40 then
            v40:Cancel();
        end;
    end;

    local function u51() -- Line: 216
        -- upvalues: u31 (ref), u32 (ref), u29 (copy), u25 (copy), u26 (copy), Random_new_ret (copy), u28 (copy), canSweep (copy), u51 (ref), u27 (copy), u30 (ref), TweenService (ref), TweenInfo_new_ret (ref), u33 (ref), RunService (ref)
        if not (u31 or u32) then
            local v41 = u29.Enabled and u25.Visible and u26:IsPanelOpen(u25);

            if v41 then
                u31 = task.delay(Random_new_ret:NextNumber(6, 11), function() -- Line: 218
                    -- upvalues: u31 (ref), u29 (ref), u25 (ref), u26 (ref), u28 (ref), canSweep (ref), u51 (ref), Random_new_ret (ref), u27 (ref), u30 (ref), TweenService (ref), TweenInfo_new_ret (ref), u32 (ref), u33 (ref), RunService (ref)
                    u31 = nil;
                    local v42 = u29.Enabled and u25.Visible and u26:IsPanelOpen(u25);

                    if not v42 then
                        return;
                    end;

                    local v43 = u28(canSweep);

                    if #v43 == 0 then
                        u51();

                        return;
                    end;

                    local u44 = v43[Random_new_ret:NextInteger(1, #v43)];
                    local v45 = u27:Clone();
                    local v46 = v45:FindFirstChildOfClass("UIGradient");
                    u30 = v45;
                    v46.Offset = Vector2.new(-1.1, 0);
                    v45.Parent = u44;
                    v45.Visible = true;
                    local u47 = TweenService:Create(v46, TweenInfo_new_ret, {
                        Offset = Vector2.new(1.1, 0)
                    });
                    u32 = u47;
                    u33 = RunService.RenderStepped:Connect(function() -- Line: 232
                        -- upvalues: u29 (ref), u25 (ref), u26 (ref), canSweep (ref), u44 (copy), u32 (ref), u33 (ref), u30 (ref), u51 (ref)
                        local v48 = u29.Enabled and u25.Visible and u26:IsPanelOpen(u25);

                        if not (v48 and canSweep(u44)) then
                            local v49 = u32;
                            u32 = nil;

                            if u33 then
                                u33:Disconnect();
                                u33 = nil;
                            end;

                            if u30 then
                                u30:Destroy();
                                u30 = nil;
                            end;

                            if v49 then
                                v49:Cancel();
                            end;

                            u51();
                        end;
                    end);
                    u47.Completed:Once(function() -- Line: 238
                        -- upvalues: u32 (ref), u47 (copy), u33 (ref), u30 (ref), u51 (ref)
                        if u32 ~= u47 then
                            return;
                        end;

                        local v50 = u32;
                        u32 = nil;

                        if u33 then
                            u33:Disconnect();
                            u33 = nil;
                        end;

                        if u30 then
                            u30:Destroy();
                            u30 = nil;
                        end;

                        if v50 then
                            v50:Cancel();
                        end;

                        u51();
                    end);
                    u47:Play();
                end);
            end;
        end;
    end;

    local function updateOpen() -- Line: 247
        -- upvalues: u29 (copy), u25 (copy), u26 (copy), u51 (ref), u31 (ref), u32 (ref), u33 (ref), u30 (ref)
        local v52 = u29.Enabled and u25.Visible and u26:IsPanelOpen(u25);

        if v52 then
            u51();

            return;
        end;

        if u31 then
            task.cancel(u31);
            u31 = nil;
        end;

        if u32 then
            local v53 = u32;
            u32 = nil;

            if u33 then
                u33:Disconnect();
                u33 = nil;
            end;

            if u30 then
                u30:Destroy();
                u30 = nil;
            end;

            if v53 then
                v53:Cancel();
            end;
        end;
    end;

    u25:GetPropertyChangedSignal("Visible"):Connect(updateOpen);
    u29:GetPropertyChangedSignal("Enabled"):Connect(updateOpen);
    u26:OnPanelClose(updateOpen);
    local v54 = u29.Enabled and u25.Visible and u26:IsPanelOpen(u25);

    if v54 then
        u51();
    else
        if u31 then
            task.cancel(u31);
            u31 = nil;
        end;

        if u32 then
            local v55 = u32;
            u32 = nil;

            if u33 then
                u33:Disconnect();
                u33 = nil;
            end;

            if u30 then
                u30:Destroy();
                u30 = nil;
            end;

            if v55 then
                v55:Cancel();
            end;
        end;
    end;
end;

function u1.BindPurchaseGloss(p56: userdata, u57: userdata, p58: any, p59: userdata) -- Line: 261
    -- upvalues: bindGloss (copy)
    bindGloss(p56, p58, p59, function(p60) -- Line: 262
        -- upvalues: u57 (copy)
        return p60(u57) and { u57 } or {};
    end);
end;

function u1.Bind(u61: userdata, p62: any) -- Line: 268
    -- upvalues: u1 (copy), UGCShopMobileLayout (copy), bindCard (copy), bindGloss (copy), ViceCityPack (copy)
    local topbar = u61:WaitForChild("topbar");
    local CardContent = u61:WaitForChild("items"):WaitForChild("ScrollingFrame"):WaitForChild("CardContent");
    local description = topbar:WaitForChild("description");
    local giftingUserLabel = topbar:WaitForChild("giftingUserLabel");

    for _, child in topbar:GetChildren() do
        if child:IsA("GuiButton") then
            u1.BindButton(child);
        end;
    end;

    local u63 = setmetatable({}, {
        __mode = "k"
    });
    CardContent.ChildAdded:Connect(function(p64: userdata) -- Line: 279, Name: bind
        -- upvalues: UGCShopMobileLayout (ref), bindCard (ref), u63 (copy)
        if UGCShopMobileLayout.Enabled then
            UGCShopMobileLayout.Apply(p64);
        end;

        bindCard(p64, u63);
    end);

    for _, child in CardContent:GetChildren() do
        if UGCShopMobileLayout.Enabled then
            UGCShopMobileLayout.Apply(child);
        end;

        bindCard(child, u63);
    end;

    local u65 = u61:FindFirstAncestorWhichIsA("ScreenGui");

    local function resetArtworkIfClosed() -- Line: 287
        -- upvalues: u61 (copy), u65 (copy), u63 (copy)
        if u61.Visible and u65.Enabled then
            return;
        end;

        for _, v in u63 do
            v();
        end;
    end;

    u61:GetPropertyChangedSignal("Visible"):Connect(resetArtworkIfClosed);
    u65:GetPropertyChangedSignal("Enabled"):Connect(resetArtworkIfClosed);
    bindGloss(u61, p62, u65:WaitForChild("ButtonGloss"), function(p66) -- Line: 294
        -- upvalues: CardContent (copy), ViceCityPack (ref)
        local v67 = {};

        for _, child in CardContent:GetChildren() do
            if child:IsA("Frame") and (child.Visible and (tonumber(child.Name) or child.Name == ViceCityPack.CardName)) then
                local buy = child:FindFirstChild("buy");

                if buy and (buy:IsA("GuiButton") and p66(buy)) then
                    table.insert(v67, buy);
                end;
            end;
        end;

        return v67;
    end);

    local function updateGiftDescription() -- Line: 307
        -- upvalues: description (copy), giftingUserLabel (copy), u61 (copy)
        local v68 = not giftingUserLabel.Visible and u61:GetAttribute("SecondaryMarket") ~= true;
        description.Visible = v68;
    end;

    giftingUserLabel:GetPropertyChangedSignal("Visible"):Connect(updateGiftDescription);
    u61:GetAttributeChangedSignal("SecondaryMarket"):Connect(updateGiftDescription);
    local v69 = not giftingUserLabel.Visible and u61:GetAttribute("SecondaryMarket") ~= true;
    description.Visible = v69;
    local UIScale = u61:FindFirstChild("UIScale");

    if UIScale and not u61.Visible then
        UIScale.Scale = 0;
    end;
end;

function u1.BindGift(p70: userdata) -- Line: 320
    -- upvalues: u1 (copy)
    local closebutton = p70:WaitForChild("topbar"):WaitForChild("closebutton");
    local continue = p70:WaitForChild("continue");
    local ImageLabel = p70:WaitForChild("ImageLabel");
    local RecipientPlaceholder = p70:FindFirstChild("RecipientPlaceholder", true);
    u1.BindButton(closebutton);
    u1.BindButton(continue);

    if RecipientPlaceholder then
        ImageLabel:GetPropertyChangedSignal("Image"):Connect(function() -- Line: 331, Name: renderRecipientPlaceholder
            -- upvalues: RecipientPlaceholder (copy), ImageLabel (copy)
            RecipientPlaceholder.Visible = ImageLabel.Image == "";
        end);
        RecipientPlaceholder.Visible = ImageLabel.Image == "";
    end;
end;

return u1;