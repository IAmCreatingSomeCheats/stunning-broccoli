-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local MarketplaceService = game:GetService("MarketplaceService");
local ContentProvider = game:GetService("ContentProvider");
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local UltraRollReveal = PlayerGui:WaitForChild("UltraRollReveal");
local v1 = {
    Ultra = UltraRollReveal,
    Golden = PlayerGui:WaitForChild("GoldenRollReveal"),
    Astra = PlayerGui:WaitForChild("AstraRollReveal")
};
local UltraRollConfig = require(ReplicatedStorage:WaitForChild("UltraRollConfig"));
local UltraRollAnimation = require(script.Parent:WaitForChild("UltraRollAnimation"));
local StarterPlayerScripts = game:GetService("StarterPlayer"):WaitForChild("StarterPlayerScripts");
local PanelManager = require(StarterPlayerScripts:WaitForChild("PanelManager"));
local NotificationSystem = require(script.Parent:WaitForChild("NotificationSystem"));
local OnUltraRollAnimation = ReplicatedStorage:WaitForChild("OnUltraRollAnimation");
local table_clone_ret = table.clone(UltraRollConfig.Animation);
local u2 = nil;
local u3 = nil;
local u4 = {};
local u5 = {};
local u6 = {};
local u7 = {};
local u8 = {};
local u9 = false;
local u10 = true;
local u11 = {};

local function showLoadFailure() -- Line: 49
    -- upvalues: u9 (ref), NotificationSystem (copy)
    if u9 then
        return;
    end;

    u9 = true;
    NotificationSystem:SendNotification("Your roll is saved. Waiting for its images to load.", 5);
end;

local function contentReady(p12: table) -- Line: 55
    -- upvalues: ContentProvider (copy)
    for _, v in p12 do
        if ContentProvider:GetAssetFetchStatus(v) ~= Enum.AssetFetchStatus.Success then
            return false;
        end;
    end;

    return true;
end;

local function loadContent(u13: table) -- Line: 62
    -- upvalues: contentReady (copy), ContentProvider (copy), u11 (copy), UltraRollConfig (copy), u10 (ref)
    if contentReady(u13) then
        return true;
    end;

    local task_spawn_ret = task.spawn(function() -- Line: 66
        -- upvalues: ContentProvider (ref), u13 (copy)
        local success, result = pcall(function() -- Line: 67
            -- upvalues: ContentProvider (ref), u13 (ref)
            ContentProvider:PreloadAsync(u13);
        end);

        if not success then
            warn("Ultra Roll image preload failed:", result);
        end;
    end);
    u11[task_spawn_ret] = true;
    local v14 = os.clock() + (UltraRollConfig.Animation.AssetLoadTimeoutSeconds or 15);

    while u10 and (os.clock() < v14 and not contentReady(u13)) do
        task.wait(0.1);
    end;

    u11[task_spawn_ret] = nil;

    if coroutine.status(task_spawn_ret) ~= "dead" then
        task.cancel(task_spawn_ret);
    end;

    local v15 = u10 and contentReady(u13);

    return v15;
end;

local function restoreHud() -- Line: 78
    -- upvalues: u2 (ref), PlayerGui (copy)
    if u2 then
        u2();
        u2 = nil;
    end;

    PlayerGui:SetAttribute("UltraRollAnimating", false);
end;

local u17 = MarketplaceService.PromptProductPurchaseFinished:Connect(function(p16: number) -- Line: 84
    -- upvalues: LocalPlayer (copy), PlayerGui (copy)
    if p16 == LocalPlayer.UserId then
        PlayerGui:SetAttribute("ProductPurchasePromptOpen", false);
    end;
end);
local u19 = MarketplaceService.PromptGamePassPurchaseFinished:Connect(function(p18: userdata) -- Line: 87
    -- upvalues: LocalPlayer (copy), PlayerGui (copy)
    if p18 == LocalPlayer then
        PlayerGui:SetAttribute("ProductPurchasePromptOpen", false);
    end;
end);

local function hasUGC(p20) -- Line: 35
    if type(p20.Rewards) ~= "table" then
        return false;
    end;

    if table.find(p20.Rewards, "Free UGC") then
        return true;
    end;

    if type(p20.RewardDetails) ~= "table" then
        return false;
    end;

    for _, v in p20.RewardDetails do
        if type(v) == "table" and type(v.Items) == "table" then
            for _, v2 in v.Items do
                if type(v2) == "table" and v2.Type == "UGC" then
                    return true;
                end;
            end;
        end;
    end;

    return false;
end;

for _, v in { "Ultra", "Golden", "Astra" } do
    local v21 = {};
    local v22 = {};

    for _, descendant in v1[v]:GetDescendants() do
        local v23;

        if descendant:IsA("ImageLabel") then
            v23 = descendant.Image;
        else
            v23 = not (descendant:IsA("StringValue") and (descendant.Parent and descendant.Parent.Name == "RewardAssets")) and "" or descendant.Value;
        end;

        if v23 ~= "" and not v21[v23] then
            v21[v23] = true;
            table.insert(v22, v23);
        end;
    end;

    u4[v] = v22;
end;

u3 = UltraRollAnimation.Init({
    PlayerGui = PlayerGui,
    Gui = UltraRollReveal,
    Guis = v1,
    Config = table_clone_ret,

    CanStart = function(p24) -- Line: 110, Name: CanStart
        -- upvalues: hasUGC (copy), u7 (copy), u6 (copy), u5 (copy), u4 (copy), contentReady (copy), u8 (copy), PlayerGui (copy)
        local v25 = p24.RollType or "Ultra";
        local v26;

        if hasUGC(p24) then
            v26 = p24.Image;
        else
            v26 = nil;
        end;

        if (u7[v25] ~= true or v26 and not u6[v26]) and os.clock() >= (u5[v25] or 0) then
            u5[v25] = os.clock() + 0.25;

            if u4[v25] and contentReady(u4[v25]) then
                u7[v25] = true;
                u8[v25] = false;
            end;

            if v26 then
                u6[v26] = contentReady({ v26 });
            end;
        end;

        local v27;

        if u7[v25] == true and (not v26 or u6[v26] == true) then
            v27 = PlayerGui:GetAttribute("ProductPurchasePromptOpen") ~= true;
        else
            v27 = false;
        end;

        return v27;
    end,

    OnStarted = function(p28) -- Line: 126, Name: OnStarted
        -- upvalues: PlayerGui (copy), u2 (ref), PanelManager (copy), OnUltraRollAnimation (copy)
        PlayerGui:SetAttribute("UltraRollAnimating", true);

        if not u2 then
            u2 = PanelManager:SuspendHud();
        end;

        OnUltraRollAnimation:FireServer(p28.Id, "Started");
    end,

    OnFinished = function(p29) -- Line: 131, Name: OnFinished
        -- upvalues: OnUltraRollAnimation (copy), u3 (ref), u2 (ref), PlayerGui (copy)
        OnUltraRollAnimation:FireServer(p29.Id, "Finished");

        if not u3.IsPlaying() then
            if u2 then
                u2();
                u2 = nil;
            end;

            PlayerGui:SetAttribute("UltraRollAnimating", false);
        end;
    end,

    OnLateGranted = function(p30) -- Line: 136, Name: OnLateGranted
        -- upvalues: NotificationSystem (copy), hasUGC (copy)
        if p30.UGCGranted then
            NotificationSystem:SendNotification("Your Free UGC is ready to claim in the shop.", 4);

            return;
        end;

        if p30.UGCGranted == false and hasUGC(p30) then
            NotificationSystem:SendNotification("Your UGC reward converted to gems because it was already owned or unavailable.", 4);
        end;
    end
});
local u33 = OnUltraRollAnimation.OnClientEvent:Connect(function(p31) -- Line: 146
    -- upvalues: u3 (ref), hasUGC (copy), loadContent (copy), u6 (copy), u9 (ref), NotificationSystem (copy), OnUltraRollAnimation (copy), u8 (copy)
    local v32;

    if type(p31) == "table" and type(p31.Id) == "string" then
        v32 = u3.HasFinished(p31.Id);
    else
        v32 = false;
    end;

    if not (v32 or (type(p31) ~= "table" or (p31.State ~= "Pending" or (type(p31.Rewards) ~= "table" or not (hasUGC(p31) and (type(p31.Image) == "string" and #p31.Image <= 300)))))) then
        if loadContent({ p31.Image }) then
            u6[p31.Image] = true;
        elseif not u9 then
            u9 = true;
            NotificationSystem:SendNotification("Your roll is saved. Waiting for its images to load.", 5);
        end;
    end;

    if u3.Enqueue(p31) and (p31.State == "Pending" and v32) then
        OnUltraRollAnimation:FireServer(p31.Id, "Started");
        OnUltraRollAnimation:FireServer(p31.Id, "Finished");
    end;

    if type(p31) == "table" and (u8[p31.RollType or "Ultra"] and u3.IsPlaying()) then
        if u9 then
            return;
        end;

        u9 = true;
        NotificationSystem:SendNotification("Your roll is saved. Waiting for its images to load.", 5);
    end;
end);
script.Destroying:Connect(function() -- Line: 168
    -- upvalues: u10 (ref), u11 (copy), u33 (copy), u17 (copy), u19 (copy), u3 (ref), u2 (ref), PlayerGui (copy)
    u10 = false;

    for i in u11 do
        if coroutine.status(i) ~= "dead" then
            task.cancel(i);
        end;
    end;

    table.clear(u11);
    u33:Disconnect();
    u17:Disconnect();
    u19:Disconnect();
    u3.Destroy();

    if u2 then
        u2();
        u2 = nil;
    end;

    PlayerGui:SetAttribute("UltraRollAnimating", false);
end);

for _, v in { "Ultra", "Golden", "Astra" } do
    u7[v] = loadContent(u4[v]);
    u8[v] = not u7[v];

    if u8[v] and u3.IsPlaying() then
        if not u9 then
            u9 = true;
            NotificationSystem:SendNotification("Your roll is saved. Waiting for its images to load.", 5);
        end;
    end;
end;