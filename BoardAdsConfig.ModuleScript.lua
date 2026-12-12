-- Decompiled with Potassium's decompiler.

local PurchaseIds = require(game:GetService("ReplicatedStorage"):WaitForChild("PurchaseIds"));

return {
    BoardName = "StaticAdBoard",
    DataStoreName = "BoardAds",
    MessagingTopic = "BoardAdsChanged_v1",
    RefreshSeconds = 60,
    ActionCooldown = 0.75,
    PreviewCooldown = 2,
    PurchaseCooldown = 1,
    ClientActionTimeoutSeconds = 15,
    ReadyRetrySeconds = 3,
    InteractionDistance = 55,
    AssetCacheSeconds = 300,
    MaxCachedAssets = 100,
    MaxAssetId = 9007199254740991,
    BudgetReserve = 5,
    BudgetWaitSeconds = 5,
    ProfileSaveWaitSeconds = 8,
    SlotWriteCooldown = 6,
    ReceiptRetrySeconds = 30,
    Slots = {
        {
            ProductId = PurchaseIds["Ad Board Slot 1"]
        },
        {
            ProductId = PurchaseIds["Ad Board Slot 2"]
        },
        {
            ProductId = PurchaseIds["Ad Board Slot 3"]
        }
    },
    AllowedAssetTypes = {
        [8] = true,
        [41] = true,
        [42] = true,
        [43] = true,
        [44] = true,
        [45] = true,
        [46] = true,
        [47] = true,
        [64] = true,
        [65] = true,
        [66] = true,
        [67] = true,
        [68] = true,
        [69] = true,
        [70] = true,
        [71] = true,
        [72] = true
    }
};