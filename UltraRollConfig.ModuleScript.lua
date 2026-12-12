-- Decompiled with Potassium's decompiler.

local PaidRollConfig = require(script.Parent:WaitForChild("PaidRollConfig"));

return table.freeze({
    MaxUGCPriceExclusive = 1990,
    FallbackGems = 500000,
    CatalogCacheSeconds = 30,
    RequestCooldownSeconds = 0.35,
    ProfileSaveTimeoutSeconds = 12,
    RecoveryRetrySeconds = 15,
    AnimationStartTimeoutSeconds = 120,
    AnimationCompletionTimeoutSeconds = 10,
    Animation = table.freeze({
        DurationSeconds = 8,
        AssetLoadTimeoutSeconds = 15,
        EffectsFadeStartSeconds = 0.8,
        EffectsFadeDurationSeconds = 1.2
    }),
    Rewards = PaidRollConfig.Rolls.Ultra.Rewards
});