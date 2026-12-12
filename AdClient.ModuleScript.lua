-- Decompiled with Potassium's decompiler.

local AdService = game:GetService("AdService");
local success, result = pcall(require, script.Parent:FindFirstChild("Audio"));
local u1 = (not success or type(result) ~= "table") and {
    playAdCompleteSound = function() -- Line: 7, Name: playAdCompleteSound
    end,

    playClickSound = function() -- Line: 8, Name: playClickSound
    end
} or result;
local Constants = require(script.Parent.Parent:WaitForChild("Shared"):WaitForChild("Constants"));
local REMOTE = Constants.REMOTE;
local u2 = {
    Audio = u1,
    Remotes = nil
};
local u3 = nil;
local u4 = false;
local u5 = {};
local u6 = nil;
u2.onAdCompletedCallbacks = {};
u2.onAdFailedCallbacks = {};

function u2.Fetch() -- Line: 29
    -- upvalues: u4 (ref), u5 (ref), AdService (copy), u3 (ref)
    if u4 then
        table.insert(u5, coroutine.running());

        return coroutine.yield();
    end;

    u4 = true;
    local success2, result2 = pcall(AdService.GetAdAvailabilityNowAsync, AdService, Enum.AdFormat.RewardedVideo);

    if success2 and result2 then
        u3 = result2.AdAvailabilityResult;
    else
        warn(("[SingleAdRewardHUD] GetAdAvailabilityNowAsync error: %s"):format((tostring(result2))));
        u3 = nil;
    end;

    u4 = false;
    local v7 = u5;
    u5 = {};

    for _, v in v7 do
        task.spawn(v, u3);
    end;

    return u3;
end;

function u2.IsAvailable() -- Line: 52
    -- upvalues: u3 (ref)
    return u3 == Enum.AdAvailabilityResult.IsAvailable;
end;

function u2.ShowAd() -- Line: 56
    -- upvalues: u2 (copy), REMOTE (copy), u3 (ref)
    if not u2.IsAvailable() then
        return false;
    end;

    local Remotes = u2.Remotes;

    if not Remotes then
        return false;
    end;

    Remotes[REMOTE.SHOW_AD]:FireServer();
    u3 = nil;

    return true;
end;

function u2.OnAdCompleted(u8: function) -- Line: 71
    -- upvalues: u2 (copy)
    table.insert(u2.onAdCompletedCallbacks, u8);

    return function() -- Line: 73
        -- upvalues: u2 (ref), u8 (copy)
        for i, v in u2.onAdCompletedCallbacks do
            if v == u8 then
                table.remove(u2.onAdCompletedCallbacks, i);

                return;
            end;
        end;
    end;
end;

function u2.OnAdFailed(u9: function) -- Line: 83
    -- upvalues: u2 (copy)
    table.insert(u2.onAdFailedCallbacks, u9);

    return function() -- Line: 85
        -- upvalues: u2 (ref), u9 (copy)
        for i, v in u2.onAdFailedCallbacks do
            if v == u9 then
                table.remove(u2.onAdFailedCallbacks, i);

                return;
            end;
        end;
    end;
end;

function u2.LogTelemetry(p10: string) -- Line: 96
    -- upvalues: u2 (copy), REMOTE (copy)
    local Remotes = u2.Remotes;

    if not Remotes then
        return;
    end;

    Remotes[REMOTE.LOG_TELEMETRY]:FireServer(p10);
end;

function u2.GetPlacementInfo() -- Line: 106
    -- upvalues: u2 (copy), REMOTE (copy)
    local Remotes = u2.Remotes;

    if not Remotes then
        return nil;
    end;

    local v11 = Remotes[REMOTE.GET_PLACEMENT_INFO];
    local success2, result2 = pcall(v11.InvokeServer, v11);

    if success2 and type(result2) == "table" then
        return result2;
    end;

    return nil;
end;

function u2.RegisterOpportunity(u12: userdata?, u13: number?) -- Line: 121
    -- upvalues: u2 (copy), Constants (copy), AdService (copy)
    u2.LogTelemetry(Constants.TELEMETRY_STEP.REGISTER_OPPORTUNITY);

    if u12 and u12:IsA("GuiButton") then
        task.spawn(function() -- Line: 127
            -- upvalues: AdService (ref), u12 (copy), u13 (copy)
            local success2, result2 = pcall(AdService.RegisterAdOpportunityAsync, AdService, u12, u13);

            if not success2 then
                warn((`[SingleAdRewardHUD] RegisterAdOpportunityAsync failed: {result2}`));
            end;
        end);

        return;
    end;

    warn("[SingleAdRewardHUD] RegisterAdOpportunityAsync skipped: the claim button must be a GuiButton");
end;

function u2.Init(p14: userdata) -- Line: 135
    -- upvalues: u2 (copy), REMOTE (copy), u6 (ref)
    u2.Remotes = p14;
    u6 = p14[REMOTE.AD_RESULT].OnClientEvent:Connect(function(p15) -- Line: 139
        -- upvalues: u2 (ref)
        local v16;

        if p15.completed then
            v16 = u2.onAdCompletedCallbacks;
        else
            v16 = u2.onAdFailedCallbacks;
        end;

        for _, v in v16 do
            task.spawn(v, p15);
        end;
    end);
end;

function u2.Shutdown() -- Line: 148
    -- upvalues: u6 (ref), u2 (copy), u1 (ref)
    if u6 then
        u6:Disconnect();
        u6 = nil;
    end;

    table.clear(u2.onAdCompletedCallbacks);
    table.clear(u2.onAdFailedCallbacks);

    if type(u1.cleanup) == "function" then
        u1.cleanup();
    end;
end;

return u2;