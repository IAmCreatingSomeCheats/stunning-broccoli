-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local PurchaseIds = require(game:GetService("ReplicatedStorage"):WaitForChild("PurchaseIds"));
local v1 = RunService:IsStudio() and 60 or nil;

return {
    RequiredGroupId = 934682899,
    RequiredGroupName = "Untitled Whales",
    RequiredFollowUserId = 1262264622,
    RequiredFollowUsername = "pall510",
    ActionCooldown = 0.75,
    TimeBoostMultiplier = 2,
    GroupCheckCooldown = 3,
    SwitchConfirmationSeconds = 30,
    StateRefreshSeconds = 5,
    LuckDurationSeconds = 86400,
    GemAmount = 50000,
    TimeBoostProductId = PurchaseIds["2x Milestone Time"],
    Order = { "Gems", "AutoRoll", "Luck" },
    Rewards = {
        Gems = {
            Name = "50K Gems",
            Image = "rbxassetid://76772799844916",
            PlaySeconds = v1 or 1800
        },
        AutoRoll = {
            Name = "Auto Roll",
            Image = "rbxassetid://73609370880430",
            PlaySeconds = v1 or 2700
        },
        Luck = {
            Name = "2x Luck",
            Image = "rbxassetid://118553151377502",
            PlaySeconds = v1 or 1800
        }
    }
};