-- Decompiled with Potassium's decompiler.

local u1 = {
    REMOTES_FOLDER_NAME = "SingleAdReward_Remotes",
    TAG_PREFIX = "SingleAdReward_",
    ATTRIBUTE = {
        RUNTIME_KEY = "RuntimeKey",
        LOADED = "Loaded",
        ACTIVE = "Active",
        SYSTEM_SERIAL = "SystemSerial",
        DEV_PRODUCT_ID = "DevProductId",
        PLACEMENT_ID = "PlacementId",
        CLAIM_LIMIT = "ClaimLimit",
        RESET_IN_DAYS = "ResetInDays",
        COOLDOWN = "Cooldown",
        MULTI_REWARD_LIST = "MultiRewardList",
        USE_TOPBAR_PLUS = "UseTopbarPlus",
        COOLDOWN_ENDS_AT = "CooldownEndsAt"
    },
    CONFIG_KEY = {
        HUD_ENABLED = "HUD_Rewards",
        MULTI_REWARD = "HUD_Multi_Reward"
    },
    BUCKET = {
        MAIN = "A",
        MULTI = "B"
    },
    ANALYTICS_EVENT_NAME = "HUD",
    REMOTE = {
        SHOW_AD = "ShowAd",
        AD_RESULT = "AdResult",
        LOG_TELEMETRY = "LogTelemetry",
        GET_PLACEMENT_INFO = "GetPlacementInfo"
    },
    RESULT_REASON = {
        REWARD_ASSIGNED = "RewardAssigned",
        CLAIM_LIMIT_REACHED = "ClaimLimitReached",
        COOLDOWN = "Cooldown",
        RATE_LIMITED = "RateLimited",
        NOT_READY = "NotReady",
        DISABLED = "Disabled"
    },
    TELEMETRY_STEP = {
        BOOT = "Boot",
        REGISTER_OPPORTUNITY = "RegisterOpportunity",
        BUTTON_OPPORTUNITY = "ButtonOpportunity",
        AD_STARTED = "AdStarted",
        AD_COMPLETE = "AdComplete",
        AD_INCOMPLETE = "AdIncomplete"
    },
    SECONDS_PER_MINUTE = 60,
    SECONDS_PER_HOUR = 3600,
    SECONDS_PER_DAY = 86400
};

function u1.claimWindow(p2: number, p3: number) -- Line: 80
    -- upvalues: u1 (copy)
    if p2 <= 0 then
        return nil, nil;
    end;

    local v4 = math.min(p2, 365) * u1.SECONDS_PER_DAY;
    local v5 = math.floor(p3 / v4) * v4;

    return v5, v5 + v4;
end;

u1.TEXT = {
    WATCH_AD = {
        key = "WatchAd",
        source = "Watch Ad"
    },
    UNAVAILABLE = {
        key = "Unavailable",
        source = "Unavailable"
    },
    CLAIMED = {
        key = "Claimed",
        source = "Claimed"
    },
    NEXT_REWARD_TIMER = {
        key = "NextRewardTimer",
        source = "Next Reward: {time}"
    },
    REWARD_FALLBACK_NAME = {
        key = "RewardFallbackName",
        source = "Reward"
    }
};

function u1.fillText(p6: string, u7: table?) -- Line: 105
    return p6:gsub("{(%w+)}", function(p8) -- Line: 106
        -- upvalues: u7 (copy)
        local v9 = u7 and u7[p8];

        if v9 == nil then
            return nil;
        end;

        return tostring(v9);
    end);
end;

u1.UI = {
    REWARDS_CONTAINER = {
        name = "RewardsContainer",
        className = "Frame"
    },
    CONTENT_STACK = {
        name = "ContentStack",
        className = "Frame"
    },
    ACTIONS = {
        name = "Actions",
        className = "Frame"
    },
    PRIMARY_BUTTON = {
        name = "PrimaryButton",
        className = "TextButton"
    },
    TITLE_BODY = {
        name = "TitleBody",
        className = "Frame"
    },
    HEADING = {
        name = "Heading",
        className = "TextLabel"
    },
    DESCRIPTION = {
        name = "Description",
        className = "TextLabel"
    },
    MEDIA = {
        name = "Media",
        className = "Frame"
    },
    PRODUCT_IMAGE = {
        name = "ProductImage",
        className = "ImageLabel"
    },
    CLOSE_BUTTON = {
        name = "CloseAffordance",
        className = "TextButton"
    },
    HUD_BUTTON_GUI = {
        name = "HUDButton",
        className = "ScreenGui"
    },
    HUD_WRAPPER = {
        name = "AdRewardsIconWrapper",
        className = "Frame"
    },
    HUD_BUTTON = {
        name = "Button",
        className = "ImageButton"
    },
    HUD_ICON = {
        name = "Icon",
        className = "ImageLabel"
    },
    HUD_DEFAULT_ICON = {
        name = "Default",
        className = "TextLabel"
    },
    NOTIFICATION = {
        name = "Notification",
        className = "Frame"
    },
    HIGHLIGHTER = {
        name = "Highlighter",
        className = "Frame"
    },
    HUD_BUTTON_SCALE = {
        name = "Scale",
        className = "UIScale"
    }
};
local u10 = {};

for _, v in u1.UI do
    u10[v.name] = true;
end;

function u1.findPart(p11: userdata?, p12: table, p13: string) -- Line: 193
    -- upvalues: u10 (copy)
    if not p11 then
        return nil;
    end;

    local v14 = p11:FindFirstChild(p12.name);

    if not v14 then
        for _, child in p11:GetChildren() do
            if child:IsA(p12.className) and not u10[child.Name] then
                if v14 then
                    return nil;
                end;

                v14 = child;
            end;
        end;
    end;

    if v14 and v14:IsA(p13) then
        return v14;
    end;

    return nil;
end;

return u1;