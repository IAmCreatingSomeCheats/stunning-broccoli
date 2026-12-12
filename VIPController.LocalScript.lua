-- Decompiled with Potassium's decompiler.

local MarketplaceService = game:GetService("MarketplaceService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local SoundService = game:GetService("SoundService");
local StarterPlayerScripts = game:GetService("StarterPlayer"):WaitForChild("StarterPlayerScripts");
local TweenService = game:GetService("TweenService");
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local PlayerScripts = LocalPlayer:WaitForChild("PlayerScripts");
local PanelManager = require(StarterPlayerScripts:WaitForChild("PanelManager"));
local ShopButtonAnimation = require(PlayerScripts:WaitForChild("ShopButtonAnimation"));
local NotificationSystem = require(StarterPlayerScripts:WaitForChild("NotificationSystem"));
local VIPConfig = require(ReplicatedStorage:WaitForChild("VIPConfig"));
local u1 = RunService:IsStudio();
local SubscriptionId = VIPConfig.SubscriptionId;
local script_Parent = script.Parent;
local Panel = script_Parent:WaitForChild("Panel");
local v2 = ReplicatedStorage:WaitForChild("WatchRewardedVideoAd"):GetAttribute("OldAdSystemEnabled") == true;
local Ads = Panel:WaitForChild("Ads");
local AdsShadow = Panel:WaitForChild("AdsShadow");
Ads.Visible = v2;
AdsShadow.Visible = v2;

if not v2 then
    local Position = Ads.Position;
    local Position2 = AdsShadow.Position;

    for _, v in { "Community", "RollSpeed", "Deposit" } do
        local v3 = Panel:WaitForChild(v);
        local v4 = Panel:WaitForChild(v .. "Shadow");
        local Position3 = v3.Position;
        v3.Position = Position;
        Position = Position3;
        local Position4 = v4.Position;
        v4.Position = Position2;
        Position2 = Position4;
    end;
end;

local Backdrop = script_Parent:WaitForChild("Backdrop");
local Close = Panel.CloseSlot.Close;
local Month = Panel.MonthSlot.Month;
local Lifetime = Panel.LifetimeSlot.Lifetime;
local Subscribe = Panel.SubscribeSlot.Subscribe;
local VIP = PlayerGui:WaitForChild("Sidebar"):WaitForChild("Frame"):WaitForChild("VIPSlot"):WaitForChild("VIP");
local ReturnFromVIP = PlayerGui:WaitForChild("BankUI"):WaitForChild("ReturnFromVIP");
local ButtonGloss = PlayerGui:WaitForChild("Shop"):WaitForChild("ButtonGloss");
local ShopSounds = SoundService:FindFirstChild("ShopSounds");
local Random_new_ret = Random.new();
local TweenInfo_new_ret = TweenInfo.new(0.85, Enum.EasingStyle.Linear);
local u5 = {
    [Month] = {
        Id = VIPConfig.MonthProductId,
        Type = Enum.InfoType.Product
    },
    [Lifetime] = {
        Id = VIPConfig.GamePassId,
        Type = Enum.InfoType.GamePass
    },
    [Subscribe] = {
        Id = SubscriptionId
    }
};
local u6 = nil;
local u7 = 0;
local u8 = 0;
local u9 = false;
local u10 = nil;
local u11 = nil;
local u12 = nil;
local u13 = nil;
local u14 = nil;

local function play(p15) -- Line: 63
    -- upvalues: ShopSounds (copy), SoundService (copy)
    local v16 = ShopSounds and ShopSounds:FindFirstChild(p15);

    if v16 and (v16:IsA("Sound") and (v16.SoundId ~= "" and v16.Volume > 0)) then
        SoundService:PlayLocalSound(v16);
    end;
end;

local function opened() -- Line: 68
    -- upvalues: script_Parent (copy), Panel (copy), PanelManager (copy)
    local v17 = script_Parent.Enabled and Panel.Visible and PanelManager:IsPanelOpen(Panel);

    return v17;
end;

local function owned(p18) -- Line: 72
    -- upvalues: Subscribe (copy), LocalPlayer (copy)
    if p18 == Subscribe then
        return LocalPlayer:GetAttribute("VIPSubscribed") == true;
    end;

    return LocalPlayer:GetAttribute("VIPLifetime") == true;
end;

local function canPurchase(p19) -- Line: 79
    -- upvalues: u6 (ref), Subscribe (copy), LocalPlayer (copy), u5 (copy)
    local v20;

    if u6 == nil then
        local v21;

        if p19 == Subscribe then
            v21 = LocalPlayer:GetAttribute("VIPSubscribed") == true;
        else
            v21 = LocalPlayer:GetAttribute("VIPLifetime") == true;
        end;

        v20 = not v21 and not u5[p19].OffSale;
    else
        v20 = false;
    end;

    return v20;
end;

local function render() -- Line: 83
    -- upvalues: u5 (copy), Subscribe (copy), LocalPlayer (copy), u1 (copy), Lifetime (copy)
    for i, v in u5 do
        local v22;

        if i == Subscribe then
            v22 = LocalPlayer:GetAttribute("VIPSubscribed") == true;
        else
            v22 = LocalPlayer:GetAttribute("VIPLifetime") == true;
        end;

        local Price = i.Price;

        if u1 and i == Subscribe then
            Price.Text = v22 and "Test subscription active" or "Studio test purchase";
        elseif v22 then
            Price.Text = i == Subscribe and "Subscribed" or (i == Lifetime and "Owned" or "Lifetime VIP active");
        elseif v.OffSale then
            Price.Text = "Unavailable";
        elseif v.Price then
            Price.Text = v.Price;
        elseif v.Checked then
            Price.Text = i == Subscribe and "See price in Roblox" or "View price";
        end;

        if i ~= Subscribe then
            local v23;

            if v.Price == nil then
                v23 = false;
            else
                v23 = not v22 and not v.OffSale;
            end;

            i.Robux.Visible = v23;
        end;
    end;
end;

local function robuxPrice(p24) -- Line: 104
    return tostring(p24):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " Robux";
end;

local function refreshPrices() -- Line: 109
    -- upvalues: u9 (ref), u8 (ref), u5 (copy), u1 (copy), Subscribe (copy), MarketplaceService (copy), render (copy)
    if u9 or os.clock() < u8 then
        return;
    end;

    u9 = true;
    local v25 = true;

    for i, v in u5 do
        if not u1 or i ~= Subscribe then
            local v26, v27;

            if i == Subscribe then
                v26, v27 = pcall(MarketplaceService.GetSubscriptionProductInfoAsync, MarketplaceService, v.Id);
            else
                v26, v27 = pcall(MarketplaceService.GetProductInfoAsync, MarketplaceService, v.Id, v.Type);
            end;

            if v26 and type(v27) == "table" then
                if i == Subscribe then
                    if type(v27.DisplayPrice) == "string" and v27.DisplayPrice ~= "" then
                        v.Price = v27.DisplayPrice .. " / month";
                    end;
                else
                    v.OffSale = v27.IsForSale == false;

                    if type(v27.PriceInRobux) == "number" then
                        v.Price = tostring(v27.PriceInRobux):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "") .. " Robux";
                    end;
                end;
            else
                v25 = false;
            end;

            v.Checked = true;
            render();
        end;
    end;

    u8 = os.clock() + (v25 and 60 or 8);
    u9 = false;
end;

local function clearSweep() -- Line: 140
    -- upvalues: u11 (ref), u13 (ref), u12 (ref)
    local v28 = u11;
    u11 = nil;

    if u13 then
        u13:Disconnect();
        u13 = nil;
    end;

    if v28 then
        v28:Cancel();
    end;

    if u12 then
        u12:Destroy();
        u12 = nil;
    end;
end;

local function stopGloss() -- Line: 148
    -- upvalues: u10 (ref), u11 (ref), u13 (ref), u12 (ref)
    if u10 then
        task.cancel(u10);
        u10 = nil;
    end;

    local v29 = u11;
    u11 = nil;

    if u13 then
        u13:Disconnect();
        u13 = nil;
    end;

    if v29 then
        v29:Cancel();
    end;

    if u12 then
        u12:Destroy();
        u12 = nil;
    end;
end;

local function scheduleGloss() -- Line: 153
    -- upvalues: u10 (ref), u11 (ref), script_Parent (copy), Panel (copy), PanelManager (copy), Random_new_ret (copy), Subscribe (copy), u6 (ref), LocalPlayer (copy), u5 (copy), scheduleGloss (copy), ButtonGloss (copy), u12 (ref), TweenService (copy), TweenInfo_new_ret (copy), u13 (ref), RunService (copy)
    if not (u10 or u11) then
        local v30 = script_Parent.Enabled and Panel.Visible and PanelManager:IsPanelOpen(Panel);

        if v30 then
            u10 = task.delay(Random_new_ret:NextNumber(6, 11), function() -- Line: 155
                -- upvalues: u10 (ref), script_Parent (ref), Panel (ref), PanelManager (ref), Subscribe (ref), u6 (ref), LocalPlayer (ref), u5 (ref), scheduleGloss (ref), ButtonGloss (ref), u12 (ref), TweenService (ref), TweenInfo_new_ret (ref), u11 (ref), u13 (ref), RunService (ref)
                u10 = nil;
                local v31 = script_Parent.Enabled and Panel.Visible and PanelManager:IsPanelOpen(Panel);

                if not v31 then
                    return;
                end;

                local v32 = Subscribe;
                local v33;

                if u6 == nil then
                    local v34;

                    if v32 == Subscribe then
                        v34 = LocalPlayer:GetAttribute("VIPSubscribed") == true;
                    else
                        v34 = LocalPlayer:GetAttribute("VIPLifetime") == true;
                    end;

                    v33 = not v34 and not u5[v32].OffSale;
                else
                    v33 = false;
                end;

                if not (v33 and Subscribe.Visible) then
                    scheduleGloss();

                    return;
                end;

                local v35 = ButtonGloss:Clone();
                local v36 = v35:FindFirstChildOfClass("UIGradient");
                local v37 = v35:FindFirstChildOfClass("UICorner");

                if v37 then
                    v37.CornerRadius = Subscribe.Corner.CornerRadius;
                end;

                v36.Offset = Vector2.new(-1.1, 0);
                v35.ZIndex = 7;
                v35.Visible = true;
                v35.Parent = Subscribe;
                u12 = v35;
                local u38 = TweenService:Create(v36, TweenInfo_new_ret, {
                    Offset = Vector2.new(1.1, 0)
                });
                u11 = u38;
                u13 = RunService.RenderStepped:Connect(function() -- Line: 173
                    -- upvalues: script_Parent (ref), Panel (ref), PanelManager (ref), Subscribe (ref), u6 (ref), LocalPlayer (ref), u5 (ref), u11 (ref), u13 (ref), u12 (ref), scheduleGloss (ref)
                    local v39 = script_Parent.Enabled and Panel.Visible and PanelManager:IsPanelOpen(Panel);
                    local v40;

                    if v39 and Subscribe.Visible then
                        local v41 = Subscribe;
                        local v42;

                        if u6 == nil then
                            local v43;

                            if v41 == Subscribe then
                                v43 = LocalPlayer:GetAttribute("VIPSubscribed") == true;
                            else
                                v43 = LocalPlayer:GetAttribute("VIPLifetime") == true;
                            end;

                            v42 = not v43 and not u5[v41].OffSale;
                        else
                            v42 = false;
                        end;

                        if not v42 then
                            v40 = u11;
                            u11 = nil;

                            if u13 then
                                u13:Disconnect();
                                u13 = nil;
                            end;

                            if v40 then
                                v40:Cancel();
                            end;

                            if u12 then
                                u12:Destroy();
                                u12 = nil;
                            end;

                            scheduleGloss();
                        end;
                    else
                        v40 = u11;
                        u11 = nil;

                        if u13 then
                            u13:Disconnect();
                            u13 = nil;
                        end;

                        if v40 then
                            v40:Cancel();
                        end;

                        if u12 then
                            u12:Destroy();
                            u12 = nil;
                        end;

                        scheduleGloss();
                    end;
                end);
                u38.Completed:Once(function() -- Line: 179
                    -- upvalues: u11 (ref), u38 (copy), u13 (ref), u12 (ref), scheduleGloss (ref)
                    if u11 ~= u38 then
                        return;
                    end;

                    local v44 = u11;
                    u11 = nil;

                    if u13 then
                        u13:Disconnect();
                        u13 = nil;
                    end;

                    if v44 then
                        v44:Cancel();
                    end;

                    if u12 then
                        u12:Destroy();
                        u12 = nil;
                    end;

                    scheduleGloss();
                end);
                u38:Play();
            end);
        end;
    end;
end;

local function prompt(u45) -- Line: 188
    -- upvalues: script_Parent (copy), Panel (copy), PanelManager (copy), u6 (ref), u7 (ref), Subscribe (copy), LocalPlayer (copy), u5 (copy), NotificationSystem (copy), u1 (copy), ReplicatedStorage (copy), render (copy), Month (copy), u14 (ref), MarketplaceService (copy), Lifetime (copy)
    local v46 = script_Parent.Enabled and Panel.Visible and PanelManager:IsPanelOpen(Panel);

    if not (v46 and (not u6 and os.clock() >= u7)) then
        return;
    end;

    local v47;

    if u6 == nil then
        local v48;

        if u45 == Subscribe then
            v48 = LocalPlayer:GetAttribute("VIPSubscribed") == true;
        else
            v48 = LocalPlayer:GetAttribute("VIPLifetime") == true;
        end;

        v47 = not v48 and not u5[u45].OffSale;
    else
        v47 = false;
    end;

    if not v47 then
        u7 = os.clock() + 2;
        local v49;

        if u45 == Subscribe then
            v49 = LocalPlayer:GetAttribute("VIPSubscribed") == true;
        else
            v49 = LocalPlayer:GetAttribute("VIPLifetime") == true;
        end;

        NotificationSystem:SendNotification(v49 and "This VIP access is already active." or "This VIP offer is currently unavailable.", 3);

        return;
    end;

    u7 = os.clock() + 2;

    if u1 then
        if u45 ~= Subscribe then
            NotificationSystem:SendNotification("Use Subscribe Monthly to test checkout in Studio.", 3);

            return;
        end;

        local VIPStudioCheckout = ReplicatedStorage:FindFirstChild("VIPStudioCheckout");

        if not (VIPStudioCheckout and VIPStudioCheckout:IsA("RemoteEvent")) then
            NotificationSystem:SendNotification("Studio test checkout is unavailable.", 3);

            return;
        end;

        local u50 = {};
        u6 = u50;
        VIPStudioCheckout:FireServer();
        task.delay(5, function() -- Line: 209
            -- upvalues: u6 (ref), u50 (copy), NotificationSystem (ref)
            if u6 == u50 then
                u6 = nil;
                NotificationSystem:SendNotification("The Studio test did not respond. Try again.", 3);
            end;
        end);

        return;
    end;

    local u51 = {};
    u6 = u51;
    render();
    local u52 = u5[u45];

    if pcall(function() -- Line: 221
        -- upvalues: u45 (copy), Month (ref), u14 (ref), script_Parent (ref), MarketplaceService (ref), LocalPlayer (ref), u52 (copy), Lifetime (ref)
        if u45 == Month then
            u14 = script_Parent:GetAttribute("VIPMonthConfirmation") or 0;
            MarketplaceService:PromptProductPurchase(LocalPlayer, u52.Id);

            return;
        end;

        if u45 == Lifetime then
            MarketplaceService:PromptGamePassPurchase(LocalPlayer, u52.Id);

            return;
        end;

        MarketplaceService:PromptSubscriptionPurchase(LocalPlayer, u52.Id);
    end) then
        task.delay(90, function() -- Line: 238
            -- upvalues: u6 (ref), u51 (copy), render (ref)
            if u6 == u51 then
                u6 = nil;
                render();
            end;
        end);

        return;
    end;

    u6 = nil;

    if u45 == Month then
        u14 = nil;
    end;

    render();
    NotificationSystem:SendNotification("Roblox checkout is unavailable. Please try again.", 3);
end;

local function bind(p53, u54) -- Line: 243
    -- upvalues: ShopButtonAnimation (copy), ShopSounds (copy), SoundService (copy)
    ShopButtonAnimation.Bind(p53, {
        Center = true,
        HoverBrightness = 0.22,

        OnHover = function() -- Line: 247, Name: OnHover
            -- upvalues: ShopSounds (ref), SoundService (ref)
            local v55 = ShopSounds and ShopSounds:FindFirstChild("Hover");

            if v55 and (v55:IsA("Sound") and (v55.SoundId ~= "" and v55.Volume > 0)) then
                SoundService:PlayLocalSound(v55);
            end;
        end,

        OnActivate = function() -- Line: 248, Name: OnActivate
            -- upvalues: ShopSounds (ref), SoundService (ref), u54 (copy)
            local v56 = ShopSounds and ShopSounds:FindFirstChild("Click");

            if v56 and (v56:IsA("Sound") and (v56.SoundId ~= "" and v56.Volume > 0)) then
                SoundService:PlayLocalSound(v56);
            end;

            u54();
        end
    });
end;

bind(Close, function() -- Line: 255, Name: dismiss
    -- upvalues: PanelManager (copy), Panel (copy), ReturnFromVIP (copy)
    if not PanelManager:IsPanelOpen(Panel) then
        return;
    end;

    local v57 = Panel:GetAttribute("FromBank") == true;
    Panel:SetAttribute("FromBank", false);

    if v57 then
        ReturnFromVIP:Fire();

        return;
    end;

    PanelManager:CloseCurrentPanel();
end);
bind(VIP, function() -- Line: 263
    -- upvalues: Panel (copy), PanelManager (copy)
    Panel:SetAttribute("FromBank", false);
    PanelManager:OpenPanel(Panel);
end);

for i in u5 do
    bind(i, function() -- Line: 267
        -- upvalues: prompt (copy), i (copy)
        prompt(i);
    end);
end;

local function closedPrompt() -- Line: 269
    -- upvalues: u6 (ref), render (copy)
    u6 = nil;
    render();
end;

MarketplaceService.PromptProductPurchaseFinished:Connect(function(p58, p59, p60) -- Line: 273
    -- upvalues: LocalPlayer (copy), VIPConfig (copy), u14 (ref), u6 (ref), render (copy)
    if p58 ~= LocalPlayer.UserId or p59 ~= VIPConfig.MonthProductId then
        return;
    end;

    if not p60 then
        u14 = nil;
    end;

    u6 = nil;
    render();
end);
MarketplaceService.PromptGamePassPurchaseFinished:Connect(function(p61, p62) -- Line: 278
    -- upvalues: LocalPlayer (copy), VIPConfig (copy), u6 (ref), render (copy)
    if p61 == LocalPlayer and p62 == VIPConfig.GamePassId then
        u6 = nil;
        render();
    end;
end);
MarketplaceService.PromptSubscriptionPurchaseFinished:Connect(function(p63, p64) -- Line: 281
    -- upvalues: LocalPlayer (copy), SubscriptionId (copy), u6 (ref), render (copy)
    if p63 == LocalPlayer and p64 == SubscriptionId then
        u6 = nil;
        render();
    end;
end);
script_Parent:GetAttributeChangedSignal("VIPMonthConfirmation"):Connect(function() -- Line: 284
    -- upvalues: u14 (ref), script_Parent (copy), ShopSounds (copy), SoundService (copy), NotificationSystem (copy)
    if u14 and u14 < (script_Parent:GetAttribute("VIPMonthConfirmation") or 0) then
        u14 = nil;
        local v65 = ShopSounds and ShopSounds:FindFirstChild("PurchaseSuccess");

        if v65 and (v65:IsA("Sound") and (v65.SoundId ~= "" and v65.Volume > 0)) then
            SoundService:PlayLocalSound(v65);
        end;

        NotificationSystem:SendNotification("One month of VIP added.", 3);
    end;
end);
LocalPlayer:GetAttributeChangedSignal("VIPLifetime"):Connect(render);
LocalPlayer:GetAttributeChangedSignal("VIPSubscribed"):Connect(function() -- Line: 292
    -- upvalues: u1 (copy), u6 (ref), LocalPlayer (copy), ShopSounds (copy), SoundService (copy), NotificationSystem (copy), render (copy)
    if u1 and (u6 and LocalPlayer:GetAttribute("VIPSubscribed") == true) then
        u6 = nil;
        local v66 = ShopSounds and ShopSounds:FindFirstChild("PurchaseSuccess");

        if v66 and (v66:IsA("Sound") and (v66.SoundId ~= "" and v66.Volume > 0)) then
            SoundService:PlayLocalSound(v66);
        end;

        NotificationSystem:SendNotification("Test subscription active for this Studio session.", 3);
    end;

    render();
end);
Panel:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 300
    -- upvalues: Backdrop (copy), Panel (copy), script_Parent (copy), PanelManager (copy), render (copy), scheduleGloss (copy), refreshPrices (copy), u10 (ref), u11 (ref), u13 (ref), u12 (ref)
    Backdrop.Visible = Panel.Visible;
    local v67 = script_Parent.Enabled and Panel.Visible and PanelManager:IsPanelOpen(Panel);

    if v67 then
        render();
        scheduleGloss();
        task.defer(refreshPrices);

        return;
    end;

    if u10 then
        task.cancel(u10);
        u10 = nil;
    end;

    local v68 = u11;
    u11 = nil;

    if u13 then
        u13:Disconnect();
        u13 = nil;
    end;

    if v68 then
        v68:Cancel();
    end;

    if u12 then
        u12:Destroy();
        u12 = nil;
    end;
end);
script_Parent:GetPropertyChangedSignal("Enabled"):Connect(function() -- Line: 310
    -- upvalues: script_Parent (copy), Panel (copy), PanelManager (copy), scheduleGloss (copy), u10 (ref), u11 (ref), u13 (ref), u12 (ref)
    local v69 = script_Parent.Enabled and Panel.Visible and PanelManager:IsPanelOpen(Panel);

    if v69 then
        scheduleGloss();

        return;
    end;

    if u10 then
        task.cancel(u10);
        u10 = nil;
    end;

    local v70 = u11;
    u11 = nil;

    if u13 then
        u13:Disconnect();
        u13 = nil;
    end;

    if v70 then
        v70:Cancel();
    end;

    if u12 then
        u12:Destroy();
        u12 = nil;
    end;
end);
PanelManager:OnPanelClose(function() -- Line: 313
    -- upvalues: PanelManager (copy), Panel (copy), u10 (ref), u11 (ref), u13 (ref), u12 (ref)
    if not PanelManager:IsPanelOpen(Panel) then
        if u10 then
            task.cancel(u10);
            u10 = nil;
        end;

        local v71 = u11;
        u11 = nil;

        if u13 then
            u13:Disconnect();
            u13 = nil;
        end;

        if v71 then
            v71:Cancel();
        end;

        if u12 then
            u12:Destroy();
            u12 = nil;
        end;
    end;
end);
render();