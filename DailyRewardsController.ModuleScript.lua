-- Decompiled with Potassium's decompiler.

local u1 = {};
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local StarterPlayerScripts = game:GetService("StarterPlayer"):WaitForChild("StarterPlayerScripts");
local RunService = game:GetService("RunService");
local MarketplaceService = game:GetService("MarketplaceService");
local AdService = game:GetService("AdService");
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local PanelManager = require(StarterPlayerScripts:WaitForChild("PanelManager"));
local NotificationSystem = require(StarterPlayerScripts:WaitForChild("NotificationSystem"));
local CartoonyButtonAnims = require(StarterPlayerScripts:WaitForChild("CartoonyButtonAnims"));
local ShopButtonAnimation = require(StarterPlayerScripts:WaitForChild("ShopButtonAnimation"));
local DailyRewardsConfig = require(ReplicatedStorage:WaitForChild("DailyRewardsConfig"));
local DailyRewardsUI = require(ReplicatedStorage:WaitForChild("DailyRewardsUI"));
local DailyRewardsRequest = ReplicatedStorage:WaitForChild("DailyRewardsRequest");
local DailyRewardsChanged = ReplicatedStorage:WaitForChild("DailyRewardsChanged");
local WatchRewardedVideoAd = ReplicatedStorage:WaitForChild("WatchRewardedVideoAd");
local u2 = WatchRewardedVideoAd:GetAttribute("OldAdSystemEnabled") == true;
local u3 = WatchRewardedVideoAd:GetAttribute("DailyRewardsAdsEnabled") == true;
local u4 = {
    RequestCooldown = 0.75,
    RefreshRetryDelay = 5,
    TickInterval = 1,
    NotificationDuration = 4,
    AdPlacementId = 1095923857705215
};
local u5 = false;
local u6 = nil;
local u7 = nil;
local u8 = nil;
local u9 = "Normal";
local u10 = 0;
local u11 = false;
local u12 = false;
local u13 = 0;
local u14 = 0;
local u15 = 0;
local u16 = nil;
local u17 = nil;
local u18 = nil;
local u19 = {};
local u20 = false;
local u21 = false;
local u22 = {
    ProductUnavailable = "This developer product has not been configured yet.",
    ProPassRequired = "Buy Pro Pass to claim its rewards this cycle.",
    AlreadyOwned = "You already have Pro Pass for this cycle.",
    DoubleRequired = "Choose Claim x2 to buy a doubled reward.",
    Cooldown = "Your next daily reward is not ready yet.",
    TooSoon = "Your next daily reward is not ready yet.",
    Complete = "You have claimed every reward in this track.",
    Completed = "You have claimed every reward in this track.",
    Throttled = "Please wait a moment before trying again.",
    RateLimited = "Please wait a moment before trying again.",
    DataUnavailable = "Your data is still loading. Please try again shortly.",
    ProfileUnavailable = "Your data is still loading. Please try again shortly.",
    PaidRandomRestricted = "This purchase is unavailable for your account.",
    PaidRandomItemsRestricted = "This purchase is unavailable for your account.",
    PolicyRestricted = "This purchase is unavailable for your account.",
    SaveFailed = "The Ultra Roll could not be saved yet. Please try again shortly.",
    SavingReward = "The Ultra Roll could not be saved yet. Please try again shortly.",
    SavingPurchase = "The purchase could not be saved yet. Please try again shortly.",
    RewardPending = "Your previous Ultra Roll reward is still being completed. Please use the same claim option.",
    PurchasePending = "Please finish the purchase already open.",
    PurchaseUnavailable = "The purchase could not be opened. Please try again shortly.",
    AlreadyReady = "Your daily reward is ready to claim.",
    Loading = "Your data is still loading. Please try again shortly.",
    Busy = "Your previous reward is still being processed. Please wait a moment.",
    Unavailable = "Daily rewards are temporarily unavailable. Please try again shortly.",
    TooFast = "Please wait a moment before trying again."
};

local function isFinite(p23) -- Line: 105
    local v24;

    if type(p23) == "number" and p23 == p23 then
        v24 = math.abs(p23) < (1 / 0);
    else
        v24 = false;
    end;

    return v24;
end;

local function isCredit(p25) -- Line: 109
    local v26;

    if type(p25) == "number" and p25 == p25 then
        v26 = math.abs(p25) < (1 / 0);
    else
        v26 = false;
    end;

    if v26 then
        if p25 >= 0 then
            v26 = p25 % 1 == 0;
        else
            v26 = false;
        end;
    end;

    return v26;
end;

local function isTrackState(p27: any, p28: number) -- Line: 113
    local v29;

    if type(p27) == "table" then
        local LastClaimedDay = p27.LastClaimedDay;

        if type(LastClaimedDay) == "number" and LastClaimedDay == LastClaimedDay then
            v29 = math.abs(LastClaimedDay) < (1 / 0);
        else
            v29 = false;
        end;

        if v29 then
            if LastClaimedDay >= 0 then
                v29 = LastClaimedDay % 1 == 0;
            else
                v29 = false;
            end;
        end;

        if v29 then
            if p27.LastClaimedDay <= p28 then
                local NextClaimTime = p27.NextClaimTime;

                if type(NextClaimTime) == "number" and NextClaimTime == NextClaimTime then
                    v29 = math.abs(NextClaimTime) < (1 / 0);
                else
                    v29 = false;
                end;

                if v29 then
                    if p27.NextClaimTime >= 0 then
                        local ResetAt = p27.ResetAt;

                        if type(ResetAt) == "number" and ResetAt == ResetAt then
                            v29 = math.abs(ResetAt) < (1 / 0);
                        else
                            v29 = false;
                        end;

                        if v29 then
                            if p27.ResetAt >= 0 and (type(p27.Complete) == "boolean" and type(p27.CanClaim) == "boolean") then
                                local v30, v31;

                                if p27.Cycle == nil then
                                    if p27.DoubleGemCredits == nil then
                                        if p27.DoubleUltraCredits == nil then
                                            v29 = true;
                                        else
                                            v30 = p27.DoubleUltraCredits;

                                            if type(v30) == "number" and v30 == v30 then
                                                v29 = math.abs(v30) < (1 / 0);
                                            else
                                                v29 = false;
                                            end;

                                            if v29 then
                                                if v30 >= 0 then
                                                    v29 = v30 % 1 == 0;
                                                else
                                                    v29 = false;
                                                end;
                                            end;
                                        end;
                                    else
                                        v31 = p27.DoubleGemCredits;

                                        if type(v31) == "number" and v31 == v31 then
                                            v29 = math.abs(v31) < (1 / 0);
                                        else
                                            v29 = false;
                                        end;

                                        if v29 then
                                            if v31 >= 0 then
                                                v29 = v31 % 1 == 0;
                                            else
                                                v29 = false;
                                            end;
                                        end;

                                        if v29 then
                                            if p27.DoubleUltraCredits == nil then
                                                v29 = true;
                                            else
                                                v30 = p27.DoubleUltraCredits;

                                                if type(v30) == "number" and v30 == v30 then
                                                    v29 = math.abs(v30) < (1 / 0);
                                                else
                                                    v29 = false;
                                                end;

                                                if v29 then
                                                    if v30 >= 0 then
                                                        v29 = v30 % 1 == 0;
                                                    else
                                                        v29 = false;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    local Cycle = p27.Cycle;

                                    if type(Cycle) == "number" and Cycle == Cycle then
                                        v29 = math.abs(Cycle) < (1 / 0);
                                    else
                                        v29 = false;
                                    end;

                                    if v29 then
                                        if Cycle >= 0 then
                                            v29 = Cycle % 1 == 0;
                                        else
                                            v29 = false;
                                        end;
                                    end;

                                    if v29 then
                                        if p27.DoubleGemCredits == nil then
                                            if p27.DoubleUltraCredits == nil then
                                                v29 = true;
                                            else
                                                v30 = p27.DoubleUltraCredits;

                                                if type(v30) == "number" and v30 == v30 then
                                                    v29 = math.abs(v30) < (1 / 0);
                                                else
                                                    v29 = false;
                                                end;

                                                if v29 then
                                                    if v30 >= 0 then
                                                        v29 = v30 % 1 == 0;
                                                    else
                                                        v29 = false;
                                                    end;
                                                end;
                                            end;
                                        else
                                            v31 = p27.DoubleGemCredits;

                                            if type(v31) == "number" and v31 == v31 then
                                                v29 = math.abs(v31) < (1 / 0);
                                            else
                                                v29 = false;
                                            end;

                                            if v29 then
                                                if v31 >= 0 then
                                                    v29 = v31 % 1 == 0;
                                                else
                                                    v29 = false;
                                                end;
                                            end;

                                            if v29 then
                                                if p27.DoubleUltraCredits == nil then
                                                    v29 = true;
                                                else
                                                    v30 = p27.DoubleUltraCredits;

                                                    if type(v30) == "number" and v30 == v30 then
                                                        v29 = math.abs(v30) < (1 / 0);
                                                    else
                                                        v29 = false;
                                                    end;

                                                    if v29 then
                                                        if v30 >= 0 then
                                                            v29 = v30 % 1 == 0;
                                                        else
                                                            v29 = false;
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            else
                                v29 = false;
                            end;
                        end;
                    else
                        v29 = false;
                    end;
                end;
            else
                v29 = false;
            end;
        end;
    else
        v29 = false;
    end;

    return v29;
end;

local function isState(p32) -- Line: 124
    -- upvalues: isTrackState (copy), DailyRewardsConfig (copy)
    if type(p32) ~= "table" or not (isTrackState(p32.Normal, #DailyRewardsConfig.NormalRewards) and isTrackState(p32.Pro, #DailyRewardsConfig.ProRewards)) then
        return false;
    end;

    local ServerTime = p32.ServerTime;
    local v33;

    if type(ServerTime) == "number" and ServerTime == ServerTime then
        v33 = math.abs(ServerTime) < (1 / 0);
    else
        v33 = false;
    end;

    if not (v33 and (type(p32.OwnsProPass) == "boolean" and type(p32.CanWatchAd) == "boolean")) then
        return false;
    end;

    if p32.CanUsePaidRandomRewards ~= nil and type(p32.CanUsePaidRandomRewards) ~= "boolean" then
        return false;
    end;

    local v34, v35;

    if p32.ProPassCredits == nil then
        if p32.SkipWaitCredits ~= nil then
            v34 = p32.SkipWaitCredits;

            if type(v34) == "number" and v34 == v34 then
                v35 = math.abs(v34) < (1 / 0);
            else
                v35 = false;
            end;

            if v35 then
                if v34 >= 0 then
                    v35 = v34 % 1 == 0;
                else
                    v35 = false;
                end;
            end;

            if not v35 then
                return false;
            end;
        end;
    else
        local ProPassCredits = p32.ProPassCredits;
        local v36;

        if type(ProPassCredits) == "number" and ProPassCredits == ProPassCredits then
            v36 = math.abs(ProPassCredits) < (1 / 0);
        else
            v36 = false;
        end;

        if v36 then
            if ProPassCredits >= 0 then
                v36 = ProPassCredits % 1 == 0;
            else
                v36 = false;
            end;
        end;

        if not v36 then
            return false;
        end;

        if p32.SkipWaitCredits ~= nil then
            v34 = p32.SkipWaitCredits;

            if type(v34) == "number" and v34 == v34 then
                v35 = math.abs(v34) < (1 / 0);
            else
                v35 = false;
            end;

            if v35 then
                if v34 >= 0 then
                    v35 = v34 % 1 == 0;
                else
                    v35 = false;
                end;
            end;

            if not v35 then
                return false;
            end;
        end;
    end;

    if p32.ProSkipWaitCredits ~= nil then
        local ProSkipWaitCredits = p32.ProSkipWaitCredits;
        local v37;

        if type(ProSkipWaitCredits) == "number" and ProSkipWaitCredits == ProSkipWaitCredits then
            v37 = math.abs(ProSkipWaitCredits) < (1 / 0);
        else
            v37 = false;
        end;

        if v37 then
            if ProSkipWaitCredits >= 0 then
                v37 = ProSkipWaitCredits % 1 == 0;
            else
                v37 = false;
            end;
        end;

        if not v37 then
            return false;
        end;
    end;

    local DoubleCredits = p32.DoubleCredits;
    local v38;

    if DoubleCredits == nil then
        v38 = true;
    elseif type(DoubleCredits) == "table" then
        local NormalGems = DoubleCredits.NormalGems;

        if type(NormalGems) == "number" and NormalGems == NormalGems then
            v38 = math.abs(NormalGems) < (1 / 0);
        else
            v38 = false;
        end;

        if v38 then
            if NormalGems >= 0 then
                v38 = NormalGems % 1 == 0;
            else
                v38 = false;
            end;
        end;

        if v38 then
            local ProGems = DoubleCredits.ProGems;

            if type(ProGems) == "number" and ProGems == ProGems then
                v38 = math.abs(ProGems) < (1 / 0);
            else
                v38 = false;
            end;

            if v38 then
                if ProGems >= 0 then
                    v38 = ProGems % 1 == 0;
                else
                    v38 = false;
                end;
            end;

            if v38 then
                local ProUltra = DoubleCredits.ProUltra;

                if type(ProUltra) == "number" and ProUltra == ProUltra then
                    v38 = math.abs(ProUltra) < (1 / 0);
                else
                    v38 = false;
                end;

                if v38 then
                    if ProUltra >= 0 then
                        v38 = ProUltra % 1 == 0;
                    else
                        v38 = false;
                    end;
                end;
            end;
        end;
    else
        v38 = false;
    end;

    return v38;
end;

local function notify(p39: string) -- Line: 143
    -- upvalues: NotificationSystem (copy)
    NotificationSystem:SendNotification(p39, 4);
end;

local function failureMessage(p40) -- Line: 147
    -- upvalues: u22 (copy)
    if type(p40) == "string" then
        local v41 = u22[p40];

        if v41 then
            return v41;
        end;

        if string.find(p40, " ", 1, true) then
            return p40;
        end;
    end;

    return "Daily rewards could not complete that request. Please try again shortly.";
end;

local function getButton(p42: userdata) -- Line: 160
    local TextButton = p42:FindFirstChild("TextButton");
    local v43;

    if TextButton then
        v43 = TextButton:IsA("GuiButton");
    else
        v43 = TextButton;
    end;

    assert(v43, "Daily reward action is missing its TextButton");

    return TextButton;
end;

local function setButton(p44: userdata, p45: boolean, p46: string?) -- Line: 166
    local TextButton = p44:FindFirstChild("TextButton");
    local v47;

    if TextButton then
        v47 = TextButton:IsA("GuiButton");
    else
        v47 = TextButton;
    end;

    assert(v47, "Daily reward action is missing its TextButton");
    TextButton.Active = p45;
    TextButton.Interactable = p45;

    if p46 then
        local TextLabel = TextButton:FindFirstChild("TextLabel");

        if TextLabel and TextLabel:IsA("TextLabel") then
            TextLabel.Text = p46;
        end;
    end;
end;

local function serverTime() -- Line: 178
    -- upvalues: u8 (ref), u10 (ref)
    local v48 = u8;

    if v48 then
        return v48.ServerTime + os.clock() - u10;
    end;

    return os.time();
end;

local function formatCooldown(p49: number) -- Line: 183
    local math_ceil_ret = math.ceil(p49);
    local math_max_ret = math.max(0, math_ceil_ret);
    local math_floor_ret = math.floor(math_max_ret / 3600);
    local v50 = math.floor(math_max_ret / 60) % 60;

    return string.format("%02d:%02d:%02d", math_floor_ret, v50, math_max_ret % 60);
end;

local function isVisible() -- Line: 190
    -- upvalues: u6 (ref), PanelManager (copy)
    local v51;

    if u6 == nil then
        v51 = false;
    else
        v51 = u6.Visible and PanelManager:IsPanelOpen(u6);
    end;

    return v51;
end;

local function unregisterAd() -- Line: 194
    -- upvalues: u20 (ref), u21 (ref), u7 (ref), AdService (copy)
    u20 = false;

    if u21 and u7 then
        u21 = false;
        pcall(function() -- Line: 198
            -- upvalues: AdService (ref), u7 (ref)
            AdService:UnregisterAdOpportunity(u7.Claim2x:WaitForChild("TextButton"));
        end);
    end;
end;

local function nextRewardIsUltra(p52: table, p53: string) -- Line: 204
    -- upvalues: DailyRewardsConfig (copy)
    local v54;

    if p53 == "Pro" then
        v54 = DailyRewardsConfig.ProRewards;
    else
        v54 = DailyRewardsConfig.NormalRewards;
    end;

    local v55 = v54[p52[p53].LastClaimedDay + 1];
    local v56;

    if type(v55) == "table" then
        v56 = v55.Type == "UltraRoll";
    else
        v56 = false;
    end;

    return v56;
end;

local function doubleCredit(p57: table, p58: string) -- Line: 210
    -- upvalues: DailyRewardsConfig (copy)
    local v59;

    if p58 == "Pro" then
        v59 = DailyRewardsConfig.ProRewards;
    else
        v59 = DailyRewardsConfig.NormalRewards;
    end;

    local v60 = v59[p57[p58].LastClaimedDay + 1];
    local v61;

    if type(v60) == "table" then
        v61 = v60.Type == "UltraRoll";
    else
        v61 = false;
    end;

    local v62 = p57[p58];
    local DoubleCredits = p57.DoubleCredits;

    if not DoubleCredits then
        return v61 and (v62.DoubleUltraCredits or 0) or (v62.DoubleGemCredits or 0);
    end;

    if p58 == "Normal" then
        return DoubleCredits.NormalGems;
    end;

    if v61 then
        return DoubleCredits.ProUltra;
    end;

    return DoubleCredits.ProGems;
end;

local function canClaimVIPDouble(p63: table, p64: string) -- Line: 220
    -- upvalues: u3 (copy), u2 (copy), LocalPlayer (copy)
    local v65 = u3 and u2;

    if v65 then
        if p64 == "Normal" then
            v65 = p63.CanWatchAd and LocalPlayer:GetAttribute("VIPBenefits") == true;
        else
            v65 = false;
        end;
    end;

    return v65;
end;

local function render() -- Line: 225
    -- upvalues: u6 (ref), u7 (ref), u8 (ref), u9 (ref), u10 (ref), DailyRewardsUI (copy), u11 (ref), u18 (ref), DailyRewardsConfig (copy), u3 (copy), u2 (copy), LocalPlayer (copy), u20 (ref), u16 (ref), u17 (ref), PanelManager (copy), u21 (ref), AdService (copy)
    if not (u6 and u7) then
        return;
    end;

    local v66 = u8;

    if not v66 then
        u7.ProPass.Visible = false;
        local TextButton = u7.ProPass:FindFirstChild("TextButton");
        local v67;

        if TextButton then
            v67 = TextButton:IsA("GuiButton");
        else
            v67 = TextButton;
        end;

        assert(v67, "Daily reward action is missing its TextButton");
        TextButton.Active = false;
        TextButton.Interactable = false;
        local TextButton2 = u7.Claim:FindFirstChild("TextButton");
        local v68;

        if TextButton2 then
            v68 = TextButton2:IsA("GuiButton");
        else
            v68 = TextButton2;
        end;

        assert(v68, "Daily reward action is missing its TextButton");
        TextButton2.Active = false;
        TextButton2.Interactable = false;
        local TextLabel = TextButton2:FindFirstChild("TextLabel");

        if TextLabel and TextLabel:IsA("TextLabel") then
            TextLabel.Text = "Loading…";
        end;

        local TextButton3 = u7.Claim2x:FindFirstChild("TextButton");
        local v69;

        if TextButton3 then
            v69 = TextButton3:IsA("GuiButton");
        else
            v69 = TextButton3;
        end;

        assert(v69, "Daily reward action is missing its TextButton");
        TextButton3.Active = false;
        TextButton3.Interactable = false;
        u7.Claim2x.Visible = false;

        return;
    end;

    local v70 = v66.CanUsePaidRandomRewards == true;

    if not v70 then
        u9 = "Normal";
    end;

    u7.ProPass.Visible = v70;
    local table_clone_ret = table.clone(v66);
    local v71 = u8;
    local v72;

    if v71 then
        v72 = v71.ServerTime + os.clock() - u10;
    else
        v72 = os.time();
    end;

    table_clone_ret.ServerTime = v72;
    DailyRewardsUI.Update(u6, table_clone_ret, u9);
    local v73 = v66[u9];
    u7.Claim2x.Visible = not v73.Complete;
    local v74 = u9 == "Normal" and true or v66.OwnsProPass;
    local v75;

    if u9 == "Pro" then
        v75 = not v66.OwnsProPass;
    else
        v75 = false;
    end;

    local CanClaim = v73.CanClaim;

    if CanClaim then
        if v74 then
            CanClaim = not v73.Complete;
        else
            CanClaim = v74;
        end;
    end;

    local v76 = v74 and not v73.CanClaim and not v73.Complete;
    local v77 = u11 or u18 ~= nil;
    local v78;

    if u9 == "Normal" then
        v78 = true;
    else
        local v79 = u9;
        local v80;

        if v79 == "Pro" then
            v80 = DailyRewardsConfig.ProRewards;
        else
            v80 = DailyRewardsConfig.NormalRewards;
        end;

        local v81 = v80[v66[v79].LastClaimedDay + 1];
        local v82;

        if type(v81) == "table" then
            v82 = v81.Type == "UltraRoll";
        else
            v82 = false;
        end;

        v78 = not v82 or v70;
    end;

    local v83 = "Claim";

    if v73.Complete then
        v83 = "Completed";
    elseif v76 then
        local math_ceil_ret = math.ceil(v73.NextClaimTime - table_clone_ret.ServerTime);
        local math_max_ret = math.max(0, math_ceil_ret);
        local math_floor_ret = math.floor(math_max_ret / 3600);
        local v84 = math.floor(math_max_ret / 60) % 60;
        v83 = "Claimed\n" .. string.format("%02d:%02d:%02d", math_floor_ret, v84, math_max_ret % 60);
    end;

    local v85;

    if u9 == "Pro" then
        v85 = v66.ProSkipWaitCredits or 0;
    else
        v85 = v66.SkipWaitCredits or 0;
    end;

    local v86 = "Claim x2";
    local v87;

    if v76 then
        v87 = v85 > 0 and "Skip Wait (Credit)" or "Skip Wait";
    else
        local v88 = u9;
        local v89 = u3 and u2;

        if v89 then
            if v88 == "Normal" then
                v89 = v66.CanWatchAd and LocalPlayer:GetAttribute("VIPBenefits") == true;
            else
                v89 = false;
            end;
        end;

        if v89 then
            v87 = "Claim x2 (VIP)";
        else
            local v90 = u9;
            local v91;

            if v90 == "Pro" then
                v91 = DailyRewardsConfig.ProRewards;
            else
                v91 = DailyRewardsConfig.NormalRewards;
            end;

            local v92 = v91[v66[v90].LastClaimedDay + 1];
            local v93;

            if type(v92) == "table" then
                v93 = v92.Type == "UltraRoll";
            else
                v93 = false;
            end;

            local v94 = v66[v90];
            local DoubleCredits = v66.DoubleCredits;
            local v95;

            if DoubleCredits then
                if v90 == "Normal" then
                    v95 = DoubleCredits.NormalGems;
                elseif v93 then
                    v95 = DoubleCredits.ProUltra;
                else
                    v95 = DoubleCredits.ProGems;
                end;
            elseif v93 then
                v95 = v94.DoubleUltraCredits or 0;
            else
                v95 = v94.DoubleGemCredits or 0;
            end;

            v87 = v95 > 0 and "Claim x2 (Credit)" or (u9 == "Normal" and (u20 and (not u2 or LocalPlayer:GetAttribute("VIPActive") ~= true)) and "Claim x2 (Ad)" or v86);
        end;
    end;

    if u16 and u17 == u9 then
        if u16 == "Claim" then
            v83 = "Claiming…";
        elseif u16 == "Double" then
            v87 = "Claiming…";
        elseif u16 == "SkipWait" then
            v87 = "Opening…";
        end;
    end;

    local v96 = v75 and not v73.Complete or CanClaim and v78;
    local v97 = u9 == "Pro" and "Cancel" or "Pro Pass";
    local TextButton = u7.ProPass:FindFirstChild("TextButton");
    local v98;

    if TextButton then
        v98 = TextButton:IsA("GuiButton");
    else
        v98 = TextButton;
    end;

    assert(v98, "Daily reward action is missing its TextButton");
    TextButton.Active = v70;
    TextButton.Interactable = v70;

    if v97 then
        local TextLabel = TextButton:FindFirstChild("TextLabel");

        if TextLabel and TextLabel:IsA("TextLabel") then
            TextLabel.Text = v97;
        end;
    end;

    local v99;

    if v96 then
        v99 = not v77;
    else
        v99 = v96;
    end;

    local TextButton2 = u7.Claim:FindFirstChild("TextButton");
    local v100;

    if TextButton2 then
        v100 = TextButton2:IsA("GuiButton");
    else
        v100 = TextButton2;
    end;

    assert(v100, "Daily reward action is missing its TextButton");
    TextButton2.Active = v99;
    TextButton2.Interactable = v99;

    if v83 then
        local TextLabel = TextButton2:FindFirstChild("TextLabel");

        if TextLabel and TextLabel:IsA("TextLabel") then
            TextLabel.Text = v83;
        end;
    end;

    if v96 or v76 then
        v76 = not v77;
    end;

    local TextButton3 = u7.Claim2x:FindFirstChild("TextButton");
    local v101;

    if TextButton3 then
        v101 = TextButton3:IsA("GuiButton");
    else
        v101 = TextButton3;
    end;

    assert(v101, "Daily reward action is missing its TextButton");
    TextButton3.Active = v76;
    TextButton3.Interactable = v76;

    if v87 then
        local TextLabel = TextButton3:FindFirstChild("TextLabel");

        if TextLabel and TextLabel:IsA("TextLabel") then
            TextLabel.Text = v87;
        end;
    end;

    if CanClaim and u9 ~= "Pro" then
        local v102;

        if u6 == nil then
            v102 = false;
        else
            v102 = u6.Visible and PanelManager:IsPanelOpen(u6);
        end;

        if not v102 then
            u20 = false;

            if u21 and u7 then
                u21 = false;
                pcall(function() -- Line: 198
                    -- upvalues: AdService (ref), u7 (ref)
                    AdService:UnregisterAdOpportunity(u7.Claim2x:WaitForChild("TextButton"));
                end);
            end;
        end;
    else
        u20 = false;

        if u21 and u7 then
            u21 = false;
            pcall(function() -- Line: 198
                -- upvalues: AdService (ref), u7 (ref)
                AdService:UnregisterAdOpportunity(u7.Claim2x:WaitForChild("TextButton"));
            end);
        end;
    end;
end;

local function acceptState(p103) -- Line: 287
    -- upvalues: isState (copy), u8 (ref), u10 (ref), u13 (ref), render (copy), NotificationSystem (copy), u4 (copy)
    if type(p103) == "table" and p103.State ~= nil then
        p103 = p103.State;
    end;

    if not isState(p103) then
        return false;
    end;

    if u8 and p103.ServerTime < u8.ServerTime then
        return true;
    end;

    if u8 then
        for _, v in { "Normal", "Pro" } do
            local v104 = u8[v];
            local v105 = p103[v];

            if v104.Cycle and (v105.Cycle and (v105.Cycle < v104.Cycle or v105.Cycle == v104.Cycle and v105.LastClaimedDay < v104.LastClaimedDay)) then
                return true;
            end;
        end;
    end;

    local v106 = u8;
    u8 = p103;
    u10 = os.clock();
    u13 = 0;
    render();

    if v106 then
        for _, v in { "Normal", "Pro" } do
            local v107 = v106[v];
            local v108 = p103[v];

            if v107.Cycle == v108.Cycle and v108.LastClaimedDay > v107.LastClaimedDay then
                NotificationSystem:SendNotification(v == "Pro" and "Pro reward claimed! Come back tomorrow for more!" or "Daily reward claimed! Come back tomorrow for more!", u4.NotificationDuration);
            end;
        end;

        if not v106.OwnsProPass and p103.OwnsProPass then
            NotificationSystem:SendNotification("Pro Pass unlocked for this reward cycle!", u4.NotificationDuration);
        end;
    end;

    return true;
end;

local function refreshState(p109: boolean) -- Line: 327
    -- upvalues: u12 (ref), u8 (ref), u14 (ref), DailyRewardsConfig (copy), DailyRewardsRequest (copy), u9 (ref), acceptState (copy), u13 (ref), NotificationSystem (copy), u4 (copy)
    if u12 then
        return false;
    end;

    if u8 and os.clock() < u14 then
        return true;
    end;

    u12 = true;
    u14 = os.clock() + DailyRewardsConfig.StateCooldownSeconds + 0.1;
    local success, result = pcall(function() -- Line: 336
        -- upvalues: DailyRewardsRequest (ref), u9 (ref)
        return DailyRewardsRequest:InvokeServer("State", u9);
    end);
    u12 = false;

    if success then
        success = acceptState(result);
    end;

    if not success then
        u13 = os.clock() + 5;

        if p109 then
            NotificationSystem:SendNotification("Daily rewards could not load. Please try again shortly.", u4.NotificationDuration);
        end;
    end;

    return success;
end;

local function prepareAd() -- Line: 350
    -- upvalues: u3 (copy), u20 (ref), u21 (ref), u7 (ref), AdService (copy), u8 (ref), u2 (copy), LocalPlayer (copy), u9 (ref), DailyRewardsConfig (copy), u6 (ref), PanelManager (copy), render (copy)
    if not u3 then
        return;
    end;

    u20 = false;

    if u21 and u7 then
        u21 = false;
        pcall(function() -- Line: 198
            -- upvalues: AdService (ref), u7 (ref)
            AdService:UnregisterAdOpportunity(u7.Claim2x:WaitForChild("TextButton"));
        end);
    end;

    local v110 = u8;

    if u2 and LocalPlayer:GetAttribute("VIPActive") == true then
        return;
    end;

    if not (v110 and (u9 == "Normal" and (v110.Normal.CanClaim and v110.CanWatchAd))) then
        return;
    end;

    local v111 = DailyRewardsConfig.NormalRewards[v110.Normal.LastClaimedDay + 1];
    local v112;

    if type(v111) == "table" then
        v112 = v111.Type == "UltraRoll";
    else
        v112 = false;
    end;

    local Normal = v110.Normal;
    local DoubleCredits = v110.DoubleCredits;
    local v113;

    if DoubleCredits then
        v113 = DoubleCredits.NormalGems;
    elseif v112 then
        v113 = Normal.DoubleUltraCredits or 0;
    else
        v113 = Normal.DoubleGemCredits or 0;
    end;

    if v113 > 0 then
        return;
    end;

    local v114;

    if u6 == nil then
        v114 = false;
    else
        v114 = u6.Visible and PanelManager:IsPanelOpen(u6);
    end;

    if not v114 then
        return;
    end;

    local LastClaimedDay = v110.Normal.LastClaimedDay;
    local Cycle = v110.Normal.Cycle;
    local success, result = pcall(function() -- Line: 362
        -- upvalues: AdService (ref)
        return AdService:GetAdAvailabilityNowAsync(Enum.AdFormat.RewardedVideo);
    end);
    local v115 = u8;

    if not (success and (type(result) == "table" and (result.AdAvailabilityResult == Enum.AdAvailabilityResult.IsAvailable and (not u2 or LocalPlayer:GetAttribute("VIPActive") ~= true))) and (v115 and u9 == "Normal")) then
        return;
    end;

    local v116;

    if u6 == nil then
        v116 = false;
    else
        v116 = u6.Visible and PanelManager:IsPanelOpen(u6);
    end;

    if not (v116 and (v115.Normal.LastClaimedDay == LastClaimedDay and (v115.Normal.Cycle == Cycle and (v115.Normal.CanClaim and v115.CanWatchAd)))) then
        return;
    end;

    local TextButton = u7.Claim2x:WaitForChild("TextButton");
    u20 = true;
    local success2 = pcall(function() -- Line: 376
        -- upvalues: AdService (ref), TextButton (copy)
        AdService:RegisterAdOpportunityAsync(TextButton, 1095923857705215);
    end);

    if u9 == "Normal" then
        local v117;

        if u6 == nil then
            v117 = false;
        else
            v117 = u6.Visible and PanelManager:IsPanelOpen(u6);
        end;

        if v117 and u20 then
            u21 = success2;
        else
            pcall(function() -- Line: 382
                -- upvalues: AdService (ref), TextButton (copy)
                AdService:UnregisterAdOpportunity(TextButton);
            end);
        end;
    else
        pcall(function() -- Line: 382
            -- upvalues: AdService (ref), TextButton (copy)
            AdService:UnregisterAdOpportunity(TextButton);
        end);
    end;

    render();
end;

local function perform(u118: string, u119: any, p120: string) -- Line: 387
    -- upvalues: u9 (ref), u8 (ref), u11 (ref), u18 (ref), u15 (ref), u16 (ref), u17 (ref), render (copy), PlayerGui (copy), DailyRewardsRequest (copy), acceptState (copy), u19 (copy), u22 (copy), NotificationSystem (copy), u4 (copy), refreshState (copy)
    if u9 == "Pro" and (not u8 or u8.CanUsePaidRandomRewards ~= true) then
        return;
    end;

    if u11 or (u18 or os.clock() < u15) then
        return;
    end;

    u15 = os.clock() + 0.75;
    local os_clock_ret = os.clock();
    u11 = true;
    u16 = p120;
    u17 = u9;
    local u121 = u9;
    render();

    if u118 == "Purchase" then
        PlayerGui:SetAttribute("ProductPurchasePromptOpen", true);
    end;

    local success, result = pcall(function() -- Line: 400
        -- upvalues: DailyRewardsRequest (ref), u118 (copy), u121 (copy), u119 (copy)
        return DailyRewardsRequest:InvokeServer(u118, u121, u119);
    end);
    u11 = false;
    u16 = nil;
    u17 = nil;

    if success and (type(result) == "table" and type(result.Success) == "boolean") then
        acceptState(result.State);

        if result.Success then
            if u118 == "Purchase" then
                local ProductId = result.ProductId;
                local v122;

                if type(ProductId) == "number" and ProductId == ProductId then
                    v122 = math.abs(ProductId) < (1 / 0);
                else
                    v122 = false;
                end;

                if v122 and result.ProductId > 0 then
                    local v123 = u19[result.ProductId];

                    if not v123 or v123 < os_clock_ret then
                        u18 = result.ProductId;
                    end;
                end;
            end;
        else
            local v124 = result.Reason or result.Message;
            NotificationSystem:SendNotification(type(v124) ~= "string" and "Daily rewards could not complete that request. Please try again shortly." or (u22[v124] or (not string.find(v124, " ", 1, true) and "Daily rewards could not complete that request. Please try again shortly." or v124)), u4.NotificationDuration);
        end;
    else
        NotificationSystem:SendNotification("Daily rewards could not complete that request. Please try again shortly.", u4.NotificationDuration);
    end;

    if u118 == "Purchase" and not (success and (type(result) == "table" and result.Success == true)) then
        PlayerGui:SetAttribute("ProductPurchasePromptOpen", false);
    end;

    if not (success and (type(result) == "table" and result.State ~= nil)) then
        refreshState(false);
    end;

    render();
end;

local function claimOrSkipWait() -- Line: 431
    -- upvalues: u8 (ref), u9 (ref), perform (copy), u3 (copy), u2 (copy), LocalPlayer (copy), DailyRewardsConfig (copy), u20 (ref), u11 (ref), u18 (ref), u15 (ref), u16 (ref), u17 (ref), u21 (ref), u7 (ref), AdService (copy), render (copy), WatchRewardedVideoAd (copy), NotificationSystem (copy), u4 (copy), refreshState (copy)
    local v125 = u8;

    if not v125 or v125[u9].Complete then
        return;
    end;

    if u9 == "Pro" and not v125.OwnsProPass then
        perform("Purchase", "ProPass", "Double");

        return;
    end;

    if not v125[u9].CanClaim then
        perform("Purchase", "SkipWait", "SkipWait");

        return;
    end;

    local v126 = u9;
    local v127 = u3 and u2;

    if v127 then
        if v126 == "Normal" then
            v127 = v125.CanWatchAd and LocalPlayer:GetAttribute("VIPBenefits") == true;
        else
            v127 = false;
        end;
    end;

    if not v127 then
        local v128 = u9;
        local v129;

        if v128 == "Pro" then
            v129 = DailyRewardsConfig.ProRewards;
        else
            v129 = DailyRewardsConfig.NormalRewards;
        end;

        local v130 = v129[v125[v128].LastClaimedDay + 1];
        local v131;

        if type(v130) == "table" then
            v131 = v130.Type == "UltraRoll";
        else
            v131 = false;
        end;

        local v132 = v125[v128];
        local DoubleCredits = v125.DoubleCredits;
        local v133;

        if DoubleCredits then
            if v128 == "Normal" then
                v133 = DoubleCredits.NormalGems;
            elseif v131 then
                v133 = DoubleCredits.ProUltra;
            else
                v133 = DoubleCredits.ProGems;
            end;
        elseif v131 then
            v133 = v132.DoubleUltraCredits or 0;
        else
            v133 = v132.DoubleGemCredits or 0;
        end;

        if v133 > 0 then
            perform("Claim", true, "Double");

            return;
        end;
    end;

    if not (u3 and (u9 == "Normal" and (v127 or u20 and (not u2 or LocalPlayer:GetAttribute("VIPActive") ~= true)))) then
        perform("Purchase", "Double", "Double");

        return;
    end;

    if u11 or (u18 or os.clock() < u15) then
        return;
    end;

    u15 = os.clock() + 0.75;
    u11 = true;
    u16 = "Double";
    u17 = "Normal";
    u20 = false;

    if u21 and u7 then
        u21 = false;
        pcall(function() -- Line: 198
            -- upvalues: AdService (ref), u7 (ref)
            AdService:UnregisterAdOpportunity(u7.Claim2x:WaitForChild("TextButton"));
        end);
    end;

    render();
    local success, result = pcall(function() -- Line: 458
        -- upvalues: WatchRewardedVideoAd (ref)
        return WatchRewardedVideoAd:InvokeServer(false, 1095923857705215);
    end);
    u11 = false;
    u16 = nil;
    u17 = nil;

    if v127 and (not success or result == true) then
        NotificationSystem:SendNotification("The VIP reward could not be claimed. Please try again shortly.", u4.NotificationDuration);
    elseif success and (result == nil or type(result) == "boolean") then
        if result == true then
            NotificationSystem:SendNotification("The ad was not completed. You can still purchase Claim x2.", u4.NotificationDuration);
        end;
    else
        NotificationSystem:SendNotification("The ad could not be shown. You can still purchase Claim x2.", u4.NotificationDuration);
    end;

    refreshState(false);
    render();
end;

function u1.Open(p134: string?) -- Line: 478
    -- upvalues: u5 (ref), u6 (ref), u9 (ref), u20 (ref), u21 (ref), u7 (ref), AdService (copy), render (copy), PanelManager (copy), prepareAd (copy)
    if not (u5 and u6) then
        return;
    end;

    u9 = p134 or "Normal";
    u20 = false;

    if u21 and u7 then
        u21 = false;
        pcall(function() -- Line: 198
            -- upvalues: AdService (ref), u7 (ref)
            AdService:UnregisterAdOpportunity(u7.Claim2x:WaitForChild("TextButton"));
        end);
    end;

    render();
    PanelManager:OpenPanel(u6);
    local v135;

    if u6 == nil then
        v135 = false;
    else
        v135 = u6.Visible and PanelManager:IsPanelOpen(u6);
    end;

    if v135 then
        prepareAd();
    end;
end;

function u1.Start(p136: boolean?) -- Line: 491
    -- upvalues: u5 (ref), u1 (copy), u6 (ref), PlayerGui (copy), u7 (ref), DailyRewardsUI (copy), DailyRewardsConfig (copy), render (copy), PanelManager (copy), refreshState (copy), ShopButtonAnimation (copy), u3 (copy), unregisterAd (copy), u2 (copy), LocalPlayer (copy), u20 (ref), u21 (ref), AdService (copy), prepareAd (copy), CartoonyButtonAnims (copy), u8 (ref), u9 (ref), perform (copy), claimOrSkipWait (copy), DailyRewardsChanged (copy), acceptState (copy), u13 (ref), MarketplaceService (copy), u19 (copy), u18 (ref), RunService (copy), u12 (ref), u11 (ref), u10 (ref)
    if u5 then
        return u1;
    end;

    u5 = true;
    u6 = PlayerGui:WaitForChild("DailyRewards"):WaitForChild("DailyRewardsFrame");
    u7 = DailyRewardsUI.Apply(u6, DailyRewardsConfig);
    u6.Visible = false;
    render();
    PanelManager:BindOpenFunctionToPanel(u6, function() -- Line: 500
        -- upvalues: refreshState (ref)
        refreshState(true);
    end);
    local v137 = u7.Close:FindFirstChild("ButtonScale") or u7.Close:FindFirstChildWhichIsA("UIScale");

    if not v137 then
        v137 = Instance.new("UIScale");
        v137.Parent = u7.Close;
    end;

    v137.Name = "ButtonScale";
    ShopButtonAnimation.Bind(u7.Close);
    u7.Close.Activated:Connect(function() -- Line: 510
        -- upvalues: u6 (ref), PanelManager (ref)
        local v138;

        if u6 == nil then
            v138 = false;
        else
            v138 = u6.Visible and PanelManager:IsPanelOpen(u6);
        end;

        if v138 then
            PanelManager:CloseCurrentPanel();
        end;
    end);

    if u3 then
        PanelManager:OnPanelClose(unregisterAd);

        if u2 then
            LocalPlayer:GetAttributeChangedSignal("VIPActive"):Connect(function() -- Line: 518
                -- upvalues: u6 (ref), PanelManager (ref), u20 (ref), u21 (ref), u7 (ref), AdService (ref), render (ref), prepareAd (ref)
                local v139;

                if u6 == nil then
                    v139 = false;
                else
                    v139 = u6.Visible and PanelManager:IsPanelOpen(u6);
                end;

                if v139 then
                    u20 = false;

                    if u21 and u7 then
                        u21 = false;
                        pcall(function() -- Line: 198
                            -- upvalues: AdService (ref), u7 (ref)
                            AdService:UnregisterAdOpportunity(u7.Claim2x:WaitForChild("TextButton"));
                        end);
                    end;

                    render();
                    prepareAd();
                end;
            end);
            LocalPlayer:GetAttributeChangedSignal("VIPBenefits"):Connect(function() -- Line: 525
                -- upvalues: u6 (ref), PanelManager (ref), render (ref)
                local v140;

                if u6 == nil then
                    v140 = false;
                else
                    v140 = u6.Visible and PanelManager:IsPanelOpen(u6);
                end;

                if v140 then
                    render();
                end;
            end);
        end;
    end;

    CartoonyButtonAnims.BindAnimation(u7.ProPass, function() -- Line: 530
        -- upvalues: u8 (ref), u9 (ref), u20 (ref), u21 (ref), u7 (ref), AdService (ref), render (ref), prepareAd (ref)
        if not u8 or u8.CanUsePaidRandomRewards ~= true then
            return;
        end;

        u9 = u9 == "Normal" and "Pro" or "Normal";
        u20 = false;

        if u21 and u7 then
            u21 = false;
            pcall(function() -- Line: 198
                -- upvalues: AdService (ref), u7 (ref)
                AdService:UnregisterAdOpportunity(u7.Claim2x:WaitForChild("TextButton"));
            end);
        end;

        render();

        if u9 == "Normal" then
            prepareAd();
        end;
    end);
    CartoonyButtonAnims.BindAnimation(u7.Claim, function() -- Line: 539
        -- upvalues: u8 (ref), u9 (ref), perform (ref)
        local v141 = u8;

        if not v141 or v141[u9].Complete then
            return;
        end;

        if u9 == "Pro" and not v141.OwnsProPass then
            perform("Purchase", "ProPass", "Claim");

            return;
        end;

        if v141[u9].CanClaim then
            perform("Claim", false, "Claim");
        end;
    end);
    CartoonyButtonAnims.BindAnimation(u7.Claim2x, claimOrSkipWait);
    local DailyRewardsButton = PlayerGui:WaitForChild("SpinUI"):WaitForChild("RollButton"):WaitForChild("DailyRewardsButton");
    ShopButtonAnimation.BindBright(DailyRewardsButton:WaitForChild("TextButton"), u1.Open);
    DailyRewardsChanged.OnClientEvent:Connect(function(p142) -- Line: 553
        -- upvalues: acceptState (ref), u13 (ref)
        if not acceptState(p142) then
            u13 = os.clock() + 5;
        end;
    end);
    MarketplaceService.PromptProductPurchaseFinished:Connect(function(p143: number, p144: number, p145: boolean) -- Line: 558
        -- upvalues: LocalPlayer (ref), u19 (ref), u18 (ref), refreshState (ref), render (ref)
        if p143 ~= LocalPlayer.UserId then
            return;
        end;

        for i, v in u19 do
            if os.clock() - v > 30 then
                u19[i] = nil;
            end;
        end;

        u19[p144] = os.clock();

        if p144 == u18 then
            u18 = nil;
            refreshState(false);
            render();
        end;
    end);
    local u146 = 0;
    RunService.Heartbeat:Connect(function(p147: number) -- Line: 576
        -- upvalues: u6 (ref), PanelManager (ref), u146 (ref), render (ref), u12 (ref), u11 (ref), u13 (ref), u8 (ref), u10 (ref), DailyRewardsConfig (ref), refreshState (ref), prepareAd (ref)
        local v148;

        if u6 == nil then
            v148 = false;
        else
            v148 = u6.Visible and PanelManager:IsPanelOpen(u6);
        end;

        if not v148 then
            u146 = 0;

            return;
        end;

        u146 = u146 + p147;

        if u146 < 1 then
            return;
        end;

        u146 = u146 % 1;
        render();

        if u12 or (u11 or os.clock() < u13) then
            return;
        end;

        local v149 = u8;
        local v150 = u8;
        local v151;

        if v150 then
            v151 = v150.ServerTime + os.clock() - u10;
        else
            v151 = os.time();
        end;

        local v152 = v149 == nil and true or os.clock() - u10 >= DailyRewardsConfig.PolicyCacheSeconds;

        if v149 then
            for _, v in { v149.Normal, v149.Pro } do
                if v.Complete and (v.ResetAt > 0 and v.ResetAt <= v151) or not (v.Complete or (v.CanClaim or (v.NextClaimTime > v151 or v ~= v149.Normal and not v149.OwnsProPass))) then
                    v152 = true;
                    break;
                end;
            end;
        end;

        if v152 and refreshState(false) then
            prepareAd();
        end;
    end);
    refreshState(true);
    local v153 = u8;

    if p136 and (v153 and not PanelManager.isOnePanelOpen) then
        if v153.Normal.Complete then
            if v153.OwnsProPass and not v153.Pro.Complete then
                u1.Open("Pro");
            end;
        else
            u1.Open();
        end;
    end;

    return u1;
end;

return u1;