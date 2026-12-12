-- Decompiled with Potassium's decompiler.

local v1 = { {
        Type = "Gems",
        Amount = 1000
    }, {
        Type = "Gems",
        Amount = 50000
    }, {
        Type = "Gems",
        Amount = 5000
    }, {
        Type = "Gems",
        Amount = 5000
    }, {
        Type = "Gems",
        Amount = 5000
    }, {
        Type = "Gems",
        Amount = 5000
    }, {
        Type = "Gems",
        Amount = 50000
    } };
local v2 = { {
        Type = "Gems",
        Amount = 50000
    }, {
        Type = "Gems",
        Amount = 100000
    }, {
        Type = "Gems",
        Amount = 25000
    }, {
        Type = "Gems",
        Amount = 25000
    }, {
        Type = "UltraRoll",
        Amount = 1
    }, {
        Type = "Gems",
        Amount = 100000
    }, {
        Type = "UltraRoll",
        Amount = 1
    } };

for _, v in { v1, v2 } do
    for _, v3 in v do
        table.freeze(v3);
    end;

    table.freeze(v);
end;

return table.freeze({
    Version = 2,
    ClaimCooldownSeconds = 86400,
    ResetAfterCompletionSeconds = 5184000,
    RequestCooldownSeconds = 0.75,
    StateCooldownSeconds = 1,
    ProfileSaveTimeoutSeconds = 8,
    PolicyCacheSeconds = 60,
    PolicyCheckAttempts = 3,
    PolicyRetryDelaySeconds = 1,
    NormalRewards = v1,
    ProRewards = v2,
    NormalAdExcludedDays = table.freeze({
        [2] = true,
        [7] = true
    }),
    EconomyItemSkus = table.freeze({
        Normal = "DailyReward",
        Pro = "ProDailyReward",
        NormalPaidDouble = "DailyRewardDouble",
        ProPaidDouble = "ProDailyRewardDouble",
        NormalAdDouble = "DailyRewardAdDouble",
        DailyUltraRoll = "DailyUltraRoll",
        ProDoubleUltra = "ProDailyUltraRollDouble"
    }),
    ProductKeys = table.freeze({
        ProPass = "Daily Rewards Pro Pass",
        NormalDouble = "2x Daily Reward",
        ProDoubleGems = "2x Pro Daily Gems",
        ProDoubleUltra = "2x Pro Daily Ultra Roll",
        SkipWait = "Skip Daily Reward Wait",
        ProSkipWait = "Skip Pro Daily Reward Wait"
    })
});