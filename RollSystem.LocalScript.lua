-- Decompiled with Potassium's decompiler.

local GamepassOwnership = require(game:GetService("ReplicatedStorage"):WaitForChild("GamepassOwnership"));
local PurchaseIds = require(game:GetService("ReplicatedStorage"):WaitForChild("PurchaseIds"));
local ReplicatedStorage = game:GetService("ReplicatedStorage");
require(ReplicatedStorage:WaitForChild("CatalogPreloader")).WaitUntilReleased();
local MarketplaceService = game:GetService("MarketplaceService");
local PolicyService = game:GetService("PolicyService");
local TweenService = game:GetService("TweenService");
local TweenInfo_new_ret = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local LocalPlayer = game:GetService("Players").LocalPlayer;
local PlayerGui = LocalPlayer.PlayerGui;
local RollEvent = ReplicatedStorage:WaitForChild("RollEvent");
local SpinUI = PlayerGui:WaitForChild("SpinUI");
local RollButton = SpinUI:WaitForChild("RollButton");
local TextLabel = RollButton:WaitForChild("TextButton"):WaitForChild("TextLabel");
local StarterPlayerScripts = game:GetService("StarterPlayer"):WaitForChild("StarterPlayerScripts");
local CartoonyButtonAnims = require(StarterPlayerScripts:WaitForChild("CartoonyButtonAnims"));
local ShopButtonAnimation = require(StarterPlayerScripts:WaitForChild("ShopButtonAnimation"));
local PurchaseRollLuck = ReplicatedStorage:WaitForChild("PurchaseRollLuck");
local retryPcall = require(ReplicatedStorage:WaitForChild("retryPcall"));
local PanelManager = require(StarterPlayerScripts:WaitForChild("PanelManager"));
local NotificationSystem = require(StarterPlayerScripts:WaitForChild("NotificationSystem"));
local ProgressRewards = require(ReplicatedStorage:WaitForChild("ProgressRewards"));
local SideBar = SpinUI:WaitForChild("SideBar");
local RollLuck = SideBar:WaitForChild("RollLuck");
local RollSpeed = SideBar:WaitForChild("RollSpeed");
local AutoRoll = SideBar:WaitForChild("AutoRoll");
local TextLabel2 = AutoRoll:WaitForChild("TextButton"):WaitForChild("TextLabel");
local OnGamepassPurchased = ReplicatedStorage:WaitForChild("OnGamepassPurchased");
local WatchRewardedVideoAd = ReplicatedStorage:WaitForChild("WatchRewardedVideoAd");
local v1 = WatchRewardedVideoAd:GetAttribute("OldAdSystemEnabled") == true;
ReplicatedStorage:WaitForChild("OnFreeUGCReceived");
local RollProgress = RollButton:WaitForChild("RollProgress");
local FreeRollVisuals = require(script.Parent:WaitForChild("FreeRollVisuals"));
local InfoButton = RollButton:WaitForChild("InfoButton");
local FreeRollChances = PlayerGui:WaitForChild("RollChances"):WaitForChild("FreeRollChances");
local GetChances = ReplicatedStorage:WaitForChild("GetChances");
local normalluck = FreeRollChances:WaitForChild("normalluck");
local gamepassluck = FreeRollChances:WaitForChild("gamepassluck");
local FormatNumber = require(ReplicatedStorage:WaitForChild("FormatNumber"));
local u2 = false;
local u3 = false;
local u4 = false;
local u5 = 0;
local u6 = nil;
local u7 = false;
local u8 = 0;
local u9 = 0;
local u10 = false;
local u11 = 1;
local u12 = 0;

local function setProgressHudShown(p13) -- Line: 57
    -- upvalues: TweenService (copy), RollProgress (copy), TweenInfo_new_ret (copy)
    TweenService:Create(RollProgress, TweenInfo_new_ret, {
        GroupTransparency = p13 and 0 or 1
    }):Play();
end;

PanelManager.PanelStateChanged:Connect(function(p14) -- Line: 61
    -- upvalues: SpinUI (copy), FreeRollVisuals (copy)
    SpinUI:SetAttribute("RollRewardHidden", p14);

    if p14 then
        FreeRollVisuals.CancelFollow();
    end;
end);
FreeRollChances:WaitForChild("topbar"):WaitForChild("closebutton").Activated:Connect(function() -- Line: 66
    -- upvalues: PanelManager (copy)
    PanelManager:CloseCurrentPanel();
end);
local u15 = false;
ShopButtonAnimation.BindBright(InfoButton:WaitForChild("TextButton"), function() -- Line: 71
    -- upvalues: PanelManager (copy), FreeRollChances (copy), u15 (ref), GetChances (copy), u11 (ref), normalluck (copy), gamepassluck (copy)
    PanelManager:OpenPanel(FreeRollChances);
    local UIScale = FreeRollChances:WaitForChild("UIScale");

    if u15 then
        return;
    end;

    u15 = true;

    while true do
        task.wait(1);

        if UIScale.Scale < 1 then
            break;
        end;

        local v16, v17 = GetChances:InvokeServer(u11);

        for _, child in pairs(normalluck:GetChildren()) do
            if child.Name == "delete" then
                child:Destroy();
            end;
        end;

        for _, child in pairs(gamepassluck:GetChildren()) do
            if child.Name == "delete" then
                child:Destroy();
            end;
        end;

        for i, v in pairs(v16) do
            local v18 = normalluck:WaitForChild("sample"):Clone();
            v18.Text = i .. " - " .. v .. "%";
            v18.Name = "delete";
            v18.Parent = normalluck;
            v18.Visible = true;
        end;

        for i, v in pairs(v17) do
            local v19 = gamepassluck:WaitForChild("sample"):Clone();
            v19.Text = i .. " - " .. v .. "%";
            v19.Name = "delete";
            v19.Parent = gamepassluck;
            v19.Visible = true;
        end;
    end;

    u15 = false;
end);
local v20 = require(StarterPlayerScripts:WaitForChild("RollWinNoticeController")).Init();
local ProgressBar = RollProgress:WaitForChild("ProgressBar");
local ProgressLabel = RollProgress:WaitForChild("ProgressLabel");
local RewardLabel = RollProgress:WaitForChild("RewardLabel");

local function UpdateProgressRolls() -- Line: 119
    -- upvalues: u12 (ref), ProgressRewards (copy), RollProgress (copy), RewardLabel (copy), FormatNumber (copy), ProgressLabel (copy), TweenService (copy), ProgressBar (copy), TweenInfo_new_ret (copy)
    if u12 + 1 >= ProgressRewards.MaxProgress then
        RollProgress.Visible = false;

        return;
    end;

    RollProgress.Visible = true;
    u12 = u12 + 1;
    local v21 = (1 / 0);

    for i, _ in pairs(ProgressRewards.Rewards) do
        if u12 < i and i < v21 then
            v21 = i;
        end;
    end;

    local v22 = ProgressRewards.Rewards[v21];

    if v22 then
        RewardLabel.Text = FormatNumber(v22);
        ProgressLabel.Text = u12 .. "/" .. v21;
        TweenService:Create(ProgressBar, TweenInfo_new_ret, {
            Size = UDim2.fromScale(u12 / v21, 1)
        }):Play();
    end;
end;

local function PresentReward(p23) -- Line: 145
    -- upvalues: NotificationSystem (copy), UpdateProgressRolls (copy)
    if p23 ~= "Free UGC" and p23 ~= "3 Skill Points" then
        NotificationSystem:SendGems((tonumber(p23:match("%d+"))));
    end;

    UpdateProgressRolls();
end;

local function StartRolling(p24) -- Line: 153
    -- upvalues: u7 (ref), PlayerGui (copy), u9 (ref), SpinUI (copy), TextLabel (copy), TweenService (copy), RollProgress (copy), TweenInfo_new_ret (copy), u3 (ref), u10 (ref), FreeRollVisuals (copy), u5 (ref), RollEvent (copy), u6 (ref), NotificationSystem (copy), UpdateProgressRolls (copy), u8 (ref)
    if u7 or PlayerGui:GetAttribute("UltraRollAnimating") == true then
        return;
    end;

    u7 = true;
    u9 = u9 + 1;
    local u25 = u9;
    SpinUI:SetAttribute("FreeRollInProgress", true);
    TextLabel.Text = "Rolling...";
    TweenService:Create(RollProgress, TweenInfo_new_ret, {
        GroupTransparency = 0
    }):Play();

    while true do
        if u3 and u10 then
            u10 = false;
            FreeRollVisuals.FollowNextRoll();
        elseif p24 and not u3 then
            FreeRollVisuals.FollowNextRoll();
        end;

        p24 = false;
        local v26 = u5;
        local success, result = pcall(function() -- Line: 171
            -- upvalues: RollEvent (ref)
            return RollEvent:InvokeServer();
        end);

        if success and result ~= nil then
            if result ~= "Free UGC" and result ~= "3 Skill Points" then
                NotificationSystem:SendGems((tonumber(result:match("%d+"))));
            end;

            UpdateProgressRolls();
            task.wait(0.5);
            u8 = u8 + 1;
            SpinUI:SetAttribute("PresentedFreeRolls", u8);
        else
            warn("RollEvent invoke failed:", result);
            FreeRollVisuals.CancelFollow();

            if v26 == u5 and PlayerGui:GetAttribute("UltraRollAnimating") ~= true then
                u6(false);
            end;

            task.wait(3);
        end;

        if u3 == false or PlayerGui:GetAttribute("UltraRollAnimating") == true then
            TextLabel.Text = "Roll";
            u7 = false;
            SpinUI:SetAttribute("FreeRollInProgress", false);
            task.delay(3, function() -- Line: 193
                -- upvalues: u9 (ref), u25 (copy), u7 (ref), TweenService (ref), RollProgress (ref), TweenInfo_new_ret (ref)
                if u9 == u25 and not u7 then
                    TweenService:Create(RollProgress, TweenInfo_new_ret, {
                        GroupTransparency = 1
                    }):Play();
                end;
            end);

            return;
        end;
    end;
end;

u6 = function(p27: boolean, p28: boolean?) -- Line: 200
    -- upvalues: u10 (ref), u4 (ref), u3 (ref), LocalPlayer (copy), PlayerGui (copy), u2 (ref), TextLabel2 (copy), StartRolling (copy)
    if p27 then
        if p28 and not u4 then
            u10 = true;
        end;
    else
        u10 = false;
    end;

    u4 = p27;

    if p27 then
        if LocalPlayer:GetAttribute("TutorialCompleted") == nil then
            p27 = false;
        else
            p27 = PlayerGui:GetAttribute("UltraRollAnimating") ~= true;
        end;
    end;

    u3 = p27;

    if u2 then
        TextLabel2.Text = u3 and "Auto Roll: On" or "Auto Roll: Off";
    end;

    if u3 then
        StartRolling();
    end;
end;

PlayerGui:GetAttributeChangedSignal("UltraRollAnimating"):Connect(function() -- Line: 215
    -- upvalues: PlayerGui (copy), u5 (ref), FreeRollVisuals (copy), u6 (ref), u4 (ref)
    if PlayerGui:GetAttribute("UltraRollAnimating") == true then
        u5 = u5 + 1;
        FreeRollVisuals.CancelFollow();
    end;

    u6(u4);
end);
LocalPlayer:GetAttributeChangedSignal("TutorialCompleted"):Connect(function() -- Line: 223
    -- upvalues: u6 (ref), u4 (ref)
    u6(u4);
end);
u12 = ReplicatedStorage:WaitForChild("GetProgressRolls"):InvokeServer();
ShopButtonAnimation.BindBright(RollButton:WaitForChild("TextButton"), function() -- Line: 229
    -- upvalues: StartRolling (copy)
    StartRolling(true);
end);
CartoonyButtonAnims.BindAnimation(AutoRoll, function() -- Line: 233
    -- upvalues: u2 (ref), LocalPlayer (copy), u6 (ref), u4 (ref), MarketplaceService (copy), PurchaseIds (copy)
    if u2 or LocalPlayer:GetAttribute("MilestoneAutoRoll") == true then
        u6(not u4, true);

        return;
    end;

    MarketplaceService:PromptGamePassPurchase(LocalPlayer, PurchaseIds["Auto Roll"]);
end);
local u29 = false;

local function renderDoubleSpeed() -- Line: 242
    -- upvalues: u29 (ref), LocalPlayer (copy), RollSpeed (copy)
    local v30 = u29 or LocalPlayer:GetAttribute("VIPActive") == true;
    RollSpeed.Visible = not v30;
    RollSpeed.Active = not v30;
end;

LocalPlayer:GetAttributeChangedSignal("VIPActive"):Connect(renderDoubleSpeed);
local v31 = u29 or LocalPlayer:GetAttribute("VIPActive") == true;
RollSpeed.Visible = not v31;
RollSpeed.Active = not v31;
CartoonyButtonAnims.BindAnimation(RollSpeed, function() -- Line: 250
    -- upvalues: u29 (ref), LocalPlayer (copy), MarketplaceService (copy), PurchaseIds (copy)
    if not u29 and LocalPlayer:GetAttribute("VIPActive") ~= true then
        MarketplaceService:PromptGamePassPurchase(LocalPlayer, PurchaseIds["2x Roll Speed"]);
    end;
end);

local function restoreMilestoneAutoRoll() -- Line: 256
    -- upvalues: LocalPlayer (copy), u2 (ref), u6 (ref), u4 (ref)
    if LocalPlayer:GetAttribute("MilestoneAutoRoll") == true then
        u2 = true;
        u6(u4);
    end;
end;

LocalPlayer:GetAttributeChangedSignal("MilestoneAutoRoll"):Connect(restoreMilestoneAutoRoll);

if LocalPlayer:GetAttribute("MilestoneAutoRoll") == true then
    u2 = true;
    u6(u4);
end;

local function UpdateRollLuckButton(p32) -- Line: 265
    -- upvalues: u11 (ref), RollLuck (copy)
    u11 = p32;

    if p32 ~= 16 then
        RollLuck:WaitForChild("TextButton"):WaitForChild("TextLabel").Text = p32 * 2 .. "x ROLL LUCK";

        return;
    end;

    RollLuck.Visible = false;
    RollLuck.Active = false;
end;

PurchaseRollLuck.OnClientEvent:Connect(function(p33) -- Line: 275
    -- upvalues: u11 (ref), RollLuck (copy)
    u11 = p33;

    if p33 ~= 16 then
        RollLuck:WaitForChild("TextButton"):WaitForChild("TextLabel").Text = p33 * 2 .. "x ROLL LUCK";

        return;
    end;

    RollLuck.Visible = false;
    RollLuck.Active = false;
end);
OnGamepassPurchased.OnClientEvent:Connect(function(p34) -- Line: 279
    -- upvalues: PurchaseIds (copy), u2 (ref), u6 (ref), u4 (ref), u29 (ref), LocalPlayer (copy), RollSpeed (copy)
    if p34 ~= PurchaseIds["Auto Roll"] then
        if p34 == PurchaseIds["2x Roll Speed"] then
            u29 = true;
            local v35 = u29 or LocalPlayer:GetAttribute("VIPActive") == true;
            RollSpeed.Visible = not v35;
            RollSpeed.Active = not v35;
        end;

        return;
    end;

    u2 = true;
    u6(u4);
end);
task.spawn(function() -- Line: 289
    -- upvalues: PurchaseIds (copy), retryPcall (copy), GamepassOwnership (copy), LocalPlayer (copy), u11 (ref), RollLuck (copy), u29 (ref), RollSpeed (copy), u2 (ref), u6 (ref)
    local v36 = 1;

    for _, v in ipairs({
        PurchaseIds["2x Roll Luck"],
        PurchaseIds["4x Roll Luck"],
        PurchaseIds["8x Roll Luck"],
        PurchaseIds["16x Roll Luck"]
    }) do
        local v37, v38 = retryPcall(function() -- Line: 292
            -- upvalues: GamepassOwnership (ref), LocalPlayer (ref), v (copy)
            return GamepassOwnership.OwnsUserId(LocalPlayer.UserId, v);
        end, 3);

        if not (v37 and v38) then
            break;
        end;

        v36 = v36 * 2;
    end;

    u11 = v36;

    if v36 == 16 then
        RollLuck.Visible = false;
        RollLuck.Active = false;
    else
        RollLuck:WaitForChild("TextButton"):WaitForChild("TextLabel").Text = v36 * 2 .. "x ROLL LUCK";
    end;

    local v39, v40 = retryPcall(function() -- Line: 305
        -- upvalues: GamepassOwnership (ref), LocalPlayer (ref), PurchaseIds (ref)
        return GamepassOwnership.OwnsUserId(LocalPlayer.UserId, PurchaseIds["2x Roll Speed"]);
    end, 3);

    if v39 and v40 then
        u29 = true;
        local v41 = u29 or LocalPlayer:GetAttribute("VIPActive") == true;
        RollSpeed.Visible = not v41;
        RollSpeed.Active = not v41;
    end;

    local v42, v43 = retryPcall(function() -- Line: 313
        -- upvalues: GamepassOwnership (ref), LocalPlayer (ref), PurchaseIds (ref)
        return GamepassOwnership.OwnsUserId(LocalPlayer.UserId, PurchaseIds["Auto Roll"]);
    end, 3);

    if v42 and v43 then
        u2 = true;
        u6(true);
    end;
end);
local UltraRoll = SideBar:WaitForChild("UltraRoll");
local u46 = require(StarterPlayerScripts:WaitForChild("UltraRollController")).Init({
    PaidRollsAllowed = false,
    SpinUI = SpinUI,
    PanelManager = PanelManager,
    PurchaseIds = PurchaseIds,
    MarketplaceService = MarketplaceService,
    ApplySelectionPreview = FreeRollVisuals.SetSelectionPreview,

    Notify = function(p44) -- Line: 331, Name: Notify
        -- upvalues: NotificationSystem (copy)
        NotificationSystem:SendNotification(p44, 4);
    end,

    BindSidebar = function(p45) -- Line: 334, Name: BindSidebar
        -- upvalues: StarterPlayerScripts (copy), UltraRoll (copy), CartoonyButtonAnims (copy)
        require(StarterPlayerScripts:WaitForChild("PaidRollSidebar")).Bind(UltraRoll, CartoonyButtonAnims.BindAnimation, p45);
    end
});

function v20.OpenPicker() -- Line: 338
    -- upvalues: u46 (copy)
    u46.OpenPicker(false);
end;

ShopButtonAnimation.BindBright(RollButton:WaitForChild("SwapUGCButton"):WaitForChild("TextButton"), function() -- Line: 340
    -- upvalues: u46 (copy)
    u46.OpenPicker(false);
end);
local v47, v48 = retryPcall(function() -- Line: 344
    -- upvalues: PolicyService (copy), LocalPlayer (copy)
    return PolicyService:GetPolicyInfoForPlayerAsync(LocalPlayer);
end, 3);

if v47 and (v48 and v48.ArePaidRandomItemsRestricted) then
    SideBar:WaitForChild("UltraRoll").Visible = false;
    RollLuck.Visible = false;
elseif v47 and (type(v48) == "table" and v48.ArePaidRandomItemsRestricted == false) then
    u46.SetPaidRollsAllowed(true);
    local u49 = false;
    CartoonyButtonAnims.BindAnimation(RollLuck, function() -- Line: 356
        -- upvalues: u49 (ref), PurchaseIds (copy), retryPcall (copy), GamepassOwnership (copy), LocalPlayer (copy), MarketplaceService (copy), RollLuck (copy)
        if u49 then
            return;
        end;

        u49 = true;

        for _, v in ipairs({
            PurchaseIds["2x Roll Luck"],
            PurchaseIds["4x Roll Luck"],
            PurchaseIds["8x Roll Luck"],
            PurchaseIds["16x Roll Luck"]
        }) do
            local v50, v51 = retryPcall(function() -- Line: 361
                -- upvalues: GamepassOwnership (ref), LocalPlayer (ref), v (copy)
                return GamepassOwnership.OwnsUserId(LocalPlayer.UserId, v);
            end, 3);

            if not (v50 and v51) then
                MarketplaceService:PromptGamePassPurchase(LocalPlayer, v);
                u49 = false;

                return;
            end;
        end;

        u49 = false;
        RollLuck.Visible = false;
    end);
else
    SideBar:WaitForChild("UltraRoll").Visible = false;
    RollLuck.Visible = false;
end;

local luckEvent = RollButton:WaitForChild("TextButton"):WaitForChild("luckEvent");

local function renderLuckBoost() -- Line: 382
    -- upvalues: LocalPlayer (copy), luckEvent (copy)
    local Attribute = LocalPlayer:GetAttribute("RollLuckMultiplier");
    local v52 = LocalPlayer:GetAttribute("LuckBoostActive") == true;

    if v52 then
        v52 = type(Attribute) == "number";
    end;

    luckEvent.Visible = v52;

    if luckEvent.Visible then
        luckEvent.Text = string.format("%gx luck event active", Attribute);
    end;
end;

LocalPlayer:GetAttributeChangedSignal("RollLuckMultiplier"):Connect(renderLuckBoost);
LocalPlayer:GetAttributeChangedSignal("LuckBoostActive"):Connect(renderLuckBoost);
local Attribute = LocalPlayer:GetAttribute("RollLuckMultiplier");
local v53 = LocalPlayer:GetAttribute("LuckBoostActive") == true and type(Attribute) == "number";
luckEvent.Visible = v53;

if luckEvent.Visible then
    luckEvent.Text = string.format("%gx luck event active", Attribute);
end;

PanelManager:OpenPanel((PlayerGui:WaitForChild("Shop"):WaitForChild("shopFrame")));

while task.wait(0.5) do
    if PanelManager.isOnePanelOpen == false then
        task.wait(1);

        if PanelManager.isOnePanelOpen == false then
            break;
        end;
    end;
end;

require(StarterPlayerScripts:WaitForChild("DailyRewardsController")).Start(true);
PlayerGui:SetAttribute("JoinRewardPanelsReady", true);

if not v1 then
    return;
end;

local AdService = game:GetService("AdService");
local u54 = SideBar:WaitForChild("10KGemsAdReward");
local u55 = nil;
local u56 = false;
local u57 = 0;
local u58 = u54.TextButton:FindFirstChildWhichIsA("TextLabel");
local u59;

if u58 then
    u59 = u58.Text;
else
    u59 = u58;
end;

u54.Visible = false;

local function checkGemReward() -- Line: 422
    -- upvalues: u55 (ref), u56 (ref), u57 (ref), LocalPlayer (copy), AdService (copy), WatchRewardedVideoAd (copy), u54 (copy)
    if u55 or (u56 or os.clock() < u57) then
        return;
    end;

    local v60 = LocalPlayer:GetAttribute("VIPBenefits") == true;

    if LocalPlayer:GetAttribute("VIPActive") == true and not v60 then
        return;
    end;

    local v61 = {};
    u55 = v61;
    u57 = os.clock() + 61;

    if not v60 then
        local v62;
        v60, v62 = pcall(AdService.GetAdAvailabilityNowAsync, AdService, Enum.AdFormat.RewardedVideo);

        if v60 then
            if type(v62) == "table" then
                v60 = v62.AdAvailabilityResult == Enum.AdAvailabilityResult.IsAvailable;
            else
                v60 = false;
            end;
        end;
    end;

    if u55 ~= v61 then
        return;
    end;

    if v60 then
        local success, result = pcall(WatchRewardedVideoAd.InvokeServer, WatchRewardedVideoAd, false, 292586335538177);

        if u55 ~= v61 then
            return;
        end;

        if success then
            success = result == true;
        end;

        u54.Visible = success;
    else
        u54.Visible = false;
    end;

    u55 = nil;
end;

CartoonyButtonAnims.BindAnimation(u54, function() -- Line: 446
    -- upvalues: u56 (ref), u54 (copy), LocalPlayer (copy), AdService (copy), WatchRewardedVideoAd (copy), u57 (ref)
    if u56 or not u54.Visible then
        return;
    end;

    local v63 = LocalPlayer:GetAttribute("VIPBenefits") == true;

    if LocalPlayer:GetAttribute("VIPActive") == true and not v63 then
        return;
    end;

    u56 = true;
    u54.Visible = false;

    if not v63 then
        pcall(AdService.RegisterAdOpportunityAsync, AdService, u54, 292586335538177);
    end;

    local success, result = pcall(WatchRewardedVideoAd.InvokeServer, WatchRewardedVideoAd, true, 292586335538177);
    u56 = false;
    u57 = os.clock() + (success and result ~= true and 3600 or 61);
end);

local function refreshReward() -- Line: 460
    -- upvalues: u55 (ref), u57 (ref), u54 (copy), u58 (copy), LocalPlayer (copy), u59 (copy), checkGemReward (copy)
    u55 = nil;
    u57 = 0;
    u54.Visible = false;

    if u58 then
        u58.Text = LocalPlayer:GetAttribute("VIPBenefits") == true and "Free 10K Gems" or u59;
    end;

    checkGemReward();
end;

for _, v in { "VIPActive", "VIPBenefits" } do
    LocalPlayer:GetAttributeChangedSignal(v):Connect(refreshReward);
end;

u55 = nil;
u57 = 0;
u54.Visible = false;

if u58 then
    u58.Text = LocalPlayer:GetAttribute("VIPBenefits") == true and "Free 10K Gems" or u59;
end;

checkGemReward();

while task.wait(61) do
    checkGemReward();
end;