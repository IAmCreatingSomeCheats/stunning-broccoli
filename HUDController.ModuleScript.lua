-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local MarketplaceService = game:GetService("MarketplaceService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Workspace = game:GetService("Workspace");
local Constants = require(script.Parent.Parent:WaitForChild("Shared"):WaitForChild("Constants"));
local RESULT_REASON = Constants.RESULT_REASON;
local TELEMETRY_STEP = Constants.TELEMETRY_STEP;
local TEXT = Constants.TEXT;
local SECONDS_PER_MINUTE = Constants.SECONDS_PER_MINUTE;
local SECONDS_PER_HOUR = Constants.SECONDS_PER_HOUR;
local UI = Constants.UI;
local findPart = Constants.findPart;
local u1 = { 30, 90, 270 };
local u2 = {
    [Enum.AdAvailabilityResult.DeviceIneligible] = true,
    [Enum.AdAvailabilityResult.ExperienceIneligible] = true,
    [Enum.AdAvailabilityResult.PlayerIneligible] = true,
    [Enum.AdAvailabilityResult.PublisherIneligible] = true
};
local UDim_new_ret = UDim.new(1, 0);
local TweenInfo_new_ret = TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
local TweenInfo_new_ret3 = TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local Font_new_ret = Font.new("rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal);
local Font_new_ret2 = Font.new("rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal);
local u3 = {};

local function fetchProductInfo(p4: number) -- Line: 91
    -- upvalues: u3 (copy), MarketplaceService (copy)
    local v5 = u3[p4];

    if v5 then
        return v5;
    end;

    local success, result = pcall(MarketplaceService.GetProductInfoAsync, MarketplaceService, p4, Enum.InfoType.Product);

    if not (success and result) then
        return nil;
    end;

    local v6 = {
        name = result.Name or "",
        description = result.Description or "",
        icon = (not result.IconImageAssetId or result.IconImageAssetId <= 0) and "" or `rbxassetid://{result.IconImageAssetId}`
    };
    u3[p4] = v6;

    return v6;
end;

local function formatTimer(p7: number) -- Line: 110
    -- upvalues: SECONDS_PER_HOUR (copy), SECONDS_PER_MINUTE (copy)
    local v8 = p7 - os.clock();
    local math_ceil_ret = math.ceil(v8);
    local math_max_ret = math.max(0, math_ceil_ret);
    local math_floor_ret = math.floor(math_max_ret / SECONDS_PER_HOUR);
    local math_floor_ret2 = math.floor(math_max_ret % SECONDS_PER_HOUR / SECONDS_PER_MINUTE);
    local v9 = math_max_ret % SECONDS_PER_MINUTE;

    if math_floor_ret > 0 then
        return string.format("%02d:%02d:%02d", math_floor_ret, math_floor_ret2, v9);
    end;

    return string.format("%02d:%02d", math_floor_ret2, v9);
end;

local function secondsUntil(p10: number) -- Line: 122
    -- upvalues: Workspace (copy)
    local v11 = p10 - Workspace:GetServerTimeNow();

    return math.max(0, v11);
end;

local function isTextObject(p12: userdata?) -- Line: 126
    local v13;

    if p12 == nil then
        v13 = false;
    else
        v13 = p12:IsA("TextLabel") or (p12:IsA("TextButton") or p12:IsA("TextBox"));
    end;

    return v13;
end;

local function isImageObject(p14: userdata?) -- Line: 130
    local v15;

    if p14 == nil then
        v15 = false;
    else
        v15 = p14:IsA("ImageLabel") or p14:IsA("ImageButton");
    end;

    return v15;
end;

local function loadOptionalModule(p16: string, p17: string) -- Line: 135
    local v18 = script.Parent:FindFirstChild(p16);

    if not (v18 and v18:IsA("ModuleScript")) then
        return nil;
    end;

    local success, result = pcall(require, v18);

    if success and (type(result) == "table" and type(result[p17]) == "function") then
        return result;
    end;

    return nil;
end;

local function getTopbarPlusIcon() -- Line: 148
    -- upvalues: ReplicatedStorage (copy)
    local TopbarPlusReference = ReplicatedStorage:FindFirstChild("TopbarPlusReference");
    local v19 = TopbarPlusReference and TopbarPlusReference:IsA("ObjectValue") and TopbarPlusReference.Value;

    if not (v19 and v19:IsA("ModuleScript")) then
        return nil;
    end;

    local success, result = pcall(require, v19);

    if success and (type(result) == "table" and type(result.new) == "function") then
        return result;
    end;

    return nil;
end;

return {
    start = function(u20: userdata, u21: any, u22: boolean?) -- Line: 163, Name: start
        -- upvalues: findPart (copy), UI (copy), Constants (copy), loadOptionalModule (copy), Workspace (copy), fetchProductInfo (copy), TEXT (copy), u2 (copy), TELEMETRY_STEP (copy), formatTimer (copy), RESULT_REASON (copy), Font_new_ret2 (copy), Font_new_ret (copy), TweenService (copy), TweenInfo_new_ret (copy), TweenInfo_new_ret2 (copy), getTopbarPlusIcon (copy), UDim_new_ret (copy), TweenInfo_new_ret3 (copy), u1 (copy), Players (copy)
        local function debugPrint(p23: string) -- Line: 164
            -- upvalues: u22 (copy)
            if u22 then
                print((`[SingleAdRewardHUD/HUD] {p23}`));
            end;
        end;

        local u24 = findPart(u20, UI.REWARDS_CONTAINER, "GuiObject");
        local v25 = findPart(u24, UI.CONTENT_STACK, "GuiObject");
        local u26 = findPart(findPart(v25, UI.ACTIONS, "GuiObject"), UI.PRIMARY_BUTTON, "GuiObject");
        local v27 = findPart(v25, UI.TITLE_BODY, "GuiObject");
        local u28 = findPart(v27, UI.HEADING, "GuiObject");
        local u29 = findPart(v27, UI.DESCRIPTION, "GuiObject");
        local u30 = findPart(findPart(v25, UI.MEDIA, "GuiObject"), UI.PRODUCT_IMAGE, "GuiObject");
        local v31 = findPart(u24, UI.CLOSE_BUTTON, "GuiObject");
        local u32 = findPart(u20, UI.HUD_BUTTON_GUI, "ScreenGui");
        local u33 = findPart(u32, UI.HUD_WRAPPER, "GuiObject");
        local u34 = findPart(u33, UI.HUD_BUTTON, "GuiObject");
        local u35 = findPart(u34, UI.HUD_ICON, "GuiObject");
        local u36 = findPart(u34, UI.HUD_DEFAULT_ICON, "GuiObject");
        local u37 = tonumber(u20:GetAttribute(Constants.ATTRIBUTE.PLACEMENT_ID));

        if u37 == 0 then
            u37 = nil;
        end;

        local u38 = {};
        local u39 = false;

        local function track(p40: userdata) -- Line: 198
            -- upvalues: u38 (copy)
            table.insert(u38, p40);

            return p40;
        end;

        local v41 = {};
        local v42;

        if v31 then
            v42 = v31:FindFirstChildOfClass("TextLabel");
        else
            v42 = v31;
        end;

        v41[1], v41[2], v41[3] = u35, u36, v42;

        for _, v in v41 do
            local v43;

            if v == nil then
                v43 = false;
            else
                v43 = v:IsA("TextLabel") or (v:IsA("TextButton") or v:IsA("TextBox"));
            end;

            if v43 then
                v.AutoLocalize = false;
            end;
        end;

        local u44 = loadOptionalModule("ButtonStates", "apply") or {
            apply = function() -- Line: 210, Name: apply
            end
        };
        local u45 = loadOptionalModule("Localization", "get");

        local function localize(p46: any, p47: table?) -- Line: 213
            -- upvalues: u45 (copy), Constants (ref)
            if u45 then
                return u45.get(p46, p47);
            end;

            return Constants.fillText(p46.source, p47);
        end;

        local u48 = loadOptionalModule("HUDStack", "place");
        local u49;

        if u48 then
            u49 = u48.place;
        else
            u49 = u48;
        end;

        local u50 = {
            connected = false,
            eligible = false,
            pending = false,
            claimable = false,
            cooldownEndsAt = 0,
            cooldownThread = nil
        };
        u44.apply(u26, "Unavailable");

        if u20:IsA("ScreenGui") then
            u20.Enabled = true;
        end;

        if u24 then
            u24.Visible = false;
        end;

        local u51;

        if u24 then
            u51 = u24:FindFirstChildOfClass("UIScale");
        end;

        if u24 and not u51 then
            u51 = Instance.new("UIScale");
            u51.Parent = u24;
        end;

        local u52 = not u51 and 1 or u51.Scale;
        local u53;

        if u24 == nil or u24.Size.X.Scale ~= 0 then
            u53 = false;
        else
            u53 = u24.Size.Y.Scale == 0;
        end;

        local u54 = u52;
        local u55;

        if u26 then
            u55 = u26:FindFirstChildOfClass("TextLabel");
        else
            u55 = u26;
        end;

        if u55 then
            u55.AutoLocalize = false;
        else
            local v56;

            if u26 == nil then
                v56 = false;
            else
                v56 = u26:IsA("TextLabel") or (u26:IsA("TextButton") or u26:IsA("TextBox"));
            end;

            if v56 then
                u26.AutoLocalize = false;
            end;
        end;

        local function updateContainerScale() -- Line: 262
            -- upvalues: Workspace (ref), u51 (ref), u53 (copy), u24 (copy), u52 (copy), u54 (ref)
            local CurrentCamera = Workspace.CurrentCamera;

            if not (CurrentCamera and (u51 and u53)) then
                return;
            end;

            local ViewportSize = CurrentCamera.ViewportSize;
            local v57 = Vector2.new(u24.Size.X.Offset, u24.Size.Y.Offset) * u52;
            local v58;

            if ViewportSize.X >= v57.X + 40 then
                v58 = ViewportSize.Y >= v57.Y + 40;
            else
                v58 = false;
            end;

            local v59 = u52 * (v58 and 1 or 0.65);

            if v59 ~= u54 then
                u54 = v59;
                u51.Scale = v59;
            end;
        end;

        updateContainerScale();
        local u60 = nil;

        local function hookCamera() -- Line: 280
            -- upvalues: u60 (ref), Workspace (ref), updateContainerScale (copy), u38 (copy)
            if u60 then
                u60:Disconnect();
            end;

            local CurrentCamera = Workspace.CurrentCamera;
            local v61;

            if CurrentCamera then
                v61 = CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateContainerScale);
                table.insert(u38, v61);
            else
                v61 = nil;
            end;

            u60 = v61;
            updateContainerScale();
        end;

        if u60 then
            u60:Disconnect();
        end;

        local CurrentCamera = Workspace.CurrentCamera;

        if CurrentCamera then
            local v62 = CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateContainerScale);
            table.insert(u38, v62);
            u60 = v62;
        else
            u60 = nil;
        end;

        updateContainerScale();
        local v63 = Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(hookCamera);
        table.insert(u38, v63);

        if u32 then
            u32.Enabled = false;
        end;

        local u64 = nil;
        local u65 = "";
        local u66 = 0;

        local function styleTopbarIcon(p67: table) -- Line: 299
            -- upvalues: u36 (copy), u35 (copy), u65 (ref)
            local v68 = u36;
            local v69;

            if v68 == nil then
                v69 = false;
            else
                v69 = v68:IsA("TextLabel") or (v68:IsA("TextButton") or v68:IsA("TextBox"));
            end;

            local v70;

            if v69 then
                v70 = u36;
            else
                local v71 = u35;
                local v72;

                if v71 == nil then
                    v72 = false;
                else
                    v72 = v71:IsA("TextLabel") or (v71:IsA("TextButton") or v71:IsA("TextBox"));
                end;

                if v72 then
                    v70 = u35;
                else
                    v70 = nil;
                end;
            end;

            if u65 == "" then
                if v70 then
                    p67:setImage("");
                    p67:setLabel(v70.Text);
                    p67:modifyTheme({ "IconLabel", "FontFace", v70.FontFace });
                    p67:modifyTheme({ "IconLabel", "AutoLocalize", false });
                end;

                return;
            end;

            p67:setImage(u65);
            p67:setLabel("");
        end;

        local function refreshHudIcon() -- Line: 315
            -- upvalues: u64 (ref), styleTopbarIcon (copy), u35 (copy), u36 (copy), u65 (ref)
            if u64 then
                styleTopbarIcon(u64);
            end;

            local v73 = u35;
            local v74;

            if v73 == nil then
                v74 = false;
            else
                v74 = v73:IsA("ImageLabel") or v73:IsA("ImageButton");
            end;

            if not v74 then
                return;
            end;

            local v75;

            if u36 == nil then
                v75 = false;
            else
                v75 = u36:IsA("GuiObject");
            end;

            local v76 = u65 ~= "";
            u35.Image = u65;
            u35.Visible = v76 or not v75;

            if v75 then
                u36.Visible = not v76;
            end;
        end;

        if u64 then
            styleTopbarIcon(u64);
        end;

        local v77;

        if u35 == nil then
            v77 = false;
        else
            v77 = u35:IsA("ImageLabel") or u35:IsA("ImageButton");
        end;

        if v77 then
            local v78;

            if u36 == nil then
                v78 = false;
            else
                v78 = u36:IsA("GuiObject");
            end;

            local v79 = u65 ~= "";
            u35.Image = u65;
            u35.Visible = v79 or not v78;

            if v78 then
                u36.Visible = not v79;
            end;
        end;

        local function updateProductDisplay(u80: number) -- Line: 332
            -- upvalues: u66 (ref), fetchProductInfo (ref), u65 (ref), u64 (ref), styleTopbarIcon (copy), u35 (copy), u36 (copy), u28 (copy), TEXT (ref), u45 (copy), Constants (ref), u29 (copy), u30 (copy)
            u66 = u80;
            task.spawn(function() -- Line: 335
                -- upvalues: fetchProductInfo (ref), u80 (copy), u66 (ref), u65 (ref), u64 (ref), styleTopbarIcon (ref), u35 (ref), u36 (ref), u28 (ref), TEXT (ref), u45 (ref), Constants (ref), u29 (ref), u30 (ref)
                local v81 = fetchProductInfo(u80);

                if u80 ~= u66 then
                    return;
                end;

                u65 = not v81 and "" or v81.icon;

                if u64 then
                    styleTopbarIcon(u64);
                end;

                local v82 = u35;
                local v83;

                if v82 == nil then
                    v83 = false;
                else
                    v83 = v82:IsA("ImageLabel") or v82:IsA("ImageButton");
                end;

                if v83 then
                    local v84;

                    if u36 == nil then
                        v84 = false;
                    else
                        v84 = u36:IsA("GuiObject");
                    end;

                    local v85 = u65 ~= "";
                    u35.Image = u65;
                    u35.Visible = v85 or not v84;

                    if v84 then
                        u36.Visible = not v85;
                    end;
                end;

                if not v81 then
                    return;
                end;

                local v86 = u28;
                local v87;

                if v86 == nil then
                    v87 = false;
                else
                    v87 = v86:IsA("TextLabel") or (v86:IsA("TextButton") or v86:IsA("TextBox"));
                end;

                if v87 then
                    local v88;

                    if v81.name == "" then
                        local REWARD_FALLBACK_NAME = TEXT.REWARD_FALLBACK_NAME;

                        if u45 then
                            v88 = u45.get(REWARD_FALLBACK_NAME, nil);
                        else
                            v88 = Constants.fillText(REWARD_FALLBACK_NAME.source, nil);
                        end;
                    else
                        v88 = v81.name;
                    end;

                    u28.Text = v88;
                end;

                local v89 = u29;
                local v90;

                if v89 == nil then
                    v90 = false;
                else
                    v90 = v89:IsA("TextLabel") or (v89:IsA("TextButton") or v89:IsA("TextBox"));
                end;

                if v90 then
                    u29.Text = v81.description;
                end;

                local v91 = u30;
                local v92;

                if v91 == nil then
                    v92 = false;
                else
                    v92 = v91:IsA("ImageLabel") or v91:IsA("ImageButton");
                end;

                if v92 and v81.icon ~= "" then
                    u30.Image = v81.icon;
                end;
            end);
        end;

        task.spawn(function() -- Line: 358
            -- upvalues: u21 (copy), u66 (ref), fetchProductInfo (ref), u65 (ref), u64 (ref), styleTopbarIcon (copy), u35 (copy), u36 (copy), u28 (copy), TEXT (ref), u45 (copy), Constants (ref), u29 (copy), u30 (copy)
            local PlacementInfo = u21.GetPlacementInfo();

            if PlacementInfo then
                PlacementInfo = PlacementInfo.assignedProductId or PlacementInfo.devProductId;
            end;

            if PlacementInfo and PlacementInfo ~= 0 then
                u66 = PlacementInfo;
                task.spawn(function() -- Line: 335
                    -- upvalues: fetchProductInfo (ref), PlacementInfo (copy), u66 (ref), u65 (ref), u64 (ref), styleTopbarIcon (ref), u35 (ref), u36 (ref), u28 (ref), TEXT (ref), u45 (ref), Constants (ref), u29 (ref), u30 (ref)
                    local v93 = fetchProductInfo(PlacementInfo);

                    if PlacementInfo ~= u66 then
                        return;
                    end;

                    u65 = not v93 and "" or v93.icon;

                    if u64 then
                        styleTopbarIcon(u64);
                    end;

                    local v94 = u35;
                    local v95;

                    if v94 == nil then
                        v95 = false;
                    else
                        v95 = v94:IsA("ImageLabel") or v94:IsA("ImageButton");
                    end;

                    if v95 then
                        local v96;

                        if u36 == nil then
                            v96 = false;
                        else
                            v96 = u36:IsA("GuiObject");
                        end;

                        local v97 = u65 ~= "";
                        u35.Image = u65;
                        u35.Visible = v97 or not v96;

                        if v96 then
                            u36.Visible = not v97;
                        end;
                    end;

                    if not v93 then
                        return;
                    end;

                    local v98 = u28;
                    local v99;

                    if v98 == nil then
                        v99 = false;
                    else
                        v99 = v98:IsA("TextLabel") or (v98:IsA("TextButton") or v98:IsA("TextBox"));
                    end;

                    if v99 then
                        local v100;

                        if v93.name == "" then
                            local REWARD_FALLBACK_NAME = TEXT.REWARD_FALLBACK_NAME;

                            if u45 then
                                v100 = u45.get(REWARD_FALLBACK_NAME, nil);
                            else
                                v100 = Constants.fillText(REWARD_FALLBACK_NAME.source, nil);
                            end;
                        else
                            v100 = v93.name;
                        end;

                        u28.Text = v100;
                    end;

                    local v101 = u29;
                    local v102;

                    if v101 == nil then
                        v102 = false;
                    else
                        v102 = v101:IsA("TextLabel") or (v101:IsA("TextButton") or v101:IsA("TextBox"));
                    end;

                    if v102 then
                        u29.Text = v93.description;
                    end;

                    local v103 = u30;
                    local v104;

                    if v103 == nil then
                        v104 = false;
                    else
                        v104 = v103:IsA("ImageLabel") or v103:IsA("ImageButton");
                    end;

                    if v104 and v93.icon ~= "" then
                        u30.Image = v93.icon;
                    end;
                end);
            end;
        end);
        local u105 = 0;
        local u106 = 0;
        local u107 = false;
        local u108 = false;
        local u109 = nil;

        local function tryLogOpportunity() -- Line: 374
            -- upvalues: u24 (copy), u50 (copy), u21 (copy), u106 (ref), u105 (ref), u26 (copy), u37 (ref), u22 (copy)
            if not (u24 and u24.Visible) then
                return;
            end;

            if not (u50.claimable and (u21.IsAvailable() and u106 ~= u105)) then
                return;
            end;

            u106 = u105;
            u21.RegisterOpportunity(u26, u37);
            local v110 = ("telemetry: RegisterOpportunity (ad #%d)"):format(u105);

            if u22 then
                print((`[SingleAdRewardHUD/HUD] {v110}`));
            end;
        end;

        local function tryBecomeAvailable() -- Line: 387
            -- upvalues: u50 (copy), u21 (copy), u44 (copy), u26 (copy), tryLogOpportunity (copy)
            if not (u50.connected and (u50.eligible and (not u50.pending and u50.cooldownEndsAt <= os.clock()))) then
                return;
            end;

            if u21.IsAvailable() then
                if not u50.claimable then
                    u50.claimable = true;
                    u44.apply(u26, "WatchAd");
                end;

                tryLogOpportunity();

                return;
            end;

            u50.claimable = false;
            u44.apply(u26, "Unavailable");
        end;

        local function fetchAd() -- Line: 404
            -- upvalues: u39 (ref), u21 (copy), u22 (copy), u2 (ref), u108 (ref), TELEMETRY_STEP (ref), u107 (ref), u105 (ref), u109 (ref), tryBecomeAvailable (copy)
            if u39 then
                return nil;
            end;

            local v111 = u21.Fetch();
            local v112 = `ad check: {not v111 and "error" or v111.Name}`;

            if u22 then
                print((`[SingleAdRewardHUD/HUD] {v112}`));
            end;

            if v111 and not (u2[v111] or u108) then
                u108 = true;
                u21.LogTelemetry(TELEMETRY_STEP.BOOT);

                if u22 then
                    print("[SingleAdRewardHUD/HUD] telemetry: Boot");
                end;
            end;

            local v113 = u21.IsAvailable();

            if v113 and not u107 then
                u105 = u105 + 1;
            end;

            u107 = v113;

            if v113 then
                u109();
            end;

            tryBecomeAvailable();

            return v111;
        end;

        local function startCooldownTimer() -- Line: 428
            -- upvalues: u50 (copy), TEXT (ref), formatTimer (ref), u45 (copy), Constants (ref), u55 (copy), u26 (copy), u20 (copy), tryBecomeAvailable (copy)
            if u50.cooldownThread then
                task.cancel(u50.cooldownThread);
            end;

            u50.cooldownThread = task.spawn(function() -- Line: 432
                -- upvalues: u50 (ref), TEXT (ref), formatTimer (ref), u45 (ref), Constants (ref), u55 (ref), u26 (ref), u20 (ref), tryBecomeAvailable (ref)
                while u50.cooldownEndsAt > os.clock() do
                    local NEXT_REWARD_TIMER = TEXT.NEXT_REWARD_TIMER;
                    local v114 = {
                        time = formatTimer(u50.cooldownEndsAt)
                    };
                    local v115;

                    if u45 then
                        v115 = u45.get(NEXT_REWARD_TIMER, v114);
                    else
                        v115 = Constants.fillText(NEXT_REWARD_TIMER.source, v114);
                    end;

                    if u55 then
                        u55.Text = v115;
                    else
                        local v116 = u26;
                        local v117;

                        if v116 == nil then
                            v117 = false;
                        else
                            v117 = v116:IsA("TextLabel") or (v116:IsA("TextButton") or v116:IsA("TextBox"));
                        end;

                        if v117 then
                            u26.Text = v115;
                        end;
                    end;

                    task.wait(1);
                end;

                u50.cooldownThread = nil;
                u20:SetAttribute(Constants.ATTRIBUTE.COOLDOWN_ENDS_AT, nil);
                u50.eligible = true;
                tryBecomeAvailable();
            end);
        end;

        local function enterCooldown(p118: number) -- Line: 449
            -- upvalues: u50 (copy), u20 (copy), Constants (ref), Workspace (ref), u44 (copy), u26 (copy), TEXT (ref), formatTimer (ref), u45 (copy), u55 (copy), tryBecomeAvailable (copy)
            u50.claimable = false;
            u50.cooldownEndsAt = os.clock() + p118;
            u20:SetAttribute(Constants.ATTRIBUTE.COOLDOWN_ENDS_AT, Workspace:GetServerTimeNow() + p118);
            u44.apply(u26, "Cooldown");

            if u50.cooldownThread then
                task.cancel(u50.cooldownThread);
            end;

            u50.cooldownThread = task.spawn(function() -- Line: 432
                -- upvalues: u50 (ref), TEXT (ref), formatTimer (ref), u45 (ref), Constants (ref), u55 (ref), u26 (ref), u20 (ref), tryBecomeAvailable (ref)
                while u50.cooldownEndsAt > os.clock() do
                    local NEXT_REWARD_TIMER = TEXT.NEXT_REWARD_TIMER;
                    local v119 = {
                        time = formatTimer(u50.cooldownEndsAt)
                    };
                    local v120;

                    if u45 then
                        v120 = u45.get(NEXT_REWARD_TIMER, v119);
                    else
                        v120 = Constants.fillText(NEXT_REWARD_TIMER.source, v119);
                    end;

                    if u55 then
                        u55.Text = v120;
                    else
                        local v121 = u26;
                        local v122;

                        if v121 == nil then
                            v122 = false;
                        else
                            v122 = v121:IsA("TextLabel") or (v121:IsA("TextButton") or v121:IsA("TextBox"));
                        end;

                        if v122 then
                            u26.Text = v120;
                        end;
                    end;

                    task.wait(1);
                end;

                u50.cooldownThread = nil;
                u20:SetAttribute(Constants.ATTRIBUTE.COOLDOWN_ENDS_AT, nil);
                u50.eligible = true;
                tryBecomeAvailable();
            end);
        end;

        local function onClaimActivated() -- Line: 459
            -- upvalues: u26 (copy), u50 (copy), u21 (copy), u44 (copy), u107 (ref)
            if not u26.Active then
                return;
            end;

            if not u50.connected then
                return;
            end;

            if u50.pending then
                return;
            end;

            if not u50.claimable then
                return;
            end;

            if not u21.IsAvailable() then
                u50.claimable = false;
                u44.apply(u26, "Unavailable");

                return;
            end;

            u50.pending = true;
            u44.apply(u26, "Claimed");
            u21.Audio.playClickSound();

            if u21.ShowAd() then
                u107 = false;

                return;
            end;

            u50.pending = false;
            u50.claimable = false;
            u44.apply(u26, "Unavailable");
        end;

        if u26 and u26:IsA("GuiButton") then
            u26.Activated:Connect(onClaimActivated);
        end;

        u21.OnAdCompleted(function(p123) -- Line: 496
            -- upvalues: u22 (copy), u21 (copy), u50 (copy), Workspace (ref), enterCooldown (copy), u44 (copy), u26 (copy), fetchAd (copy)
            if u22 then
                print("[SingleAdRewardHUD/HUD] server result: ad completed");
            end;

            u21.Audio.playAdCompleteSound();
            u50.pending = false;
            u50.claimable = false;

            if p123.claimsMax and (p123.claimsMax > 0 and (p123.claimsUsed and (p123.claimsUsed >= p123.claimsMax and p123.windowResetsAt))) then
                local v124 = p123.windowResetsAt - Workspace:GetServerTimeNow();
                enterCooldown((math.max(0, v124)));
            elseif p123.cooldownEndsAt then
                local v125 = p123.cooldownEndsAt - Workspace:GetServerTimeNow();
                enterCooldown((math.max(0, v125)));
            else
                u44.apply(u26, "Claimed");
            end;

            task.delay(2, fetchAd);
        end);
        u21.OnAdFailed(function(p126) -- Line: 521
            -- upvalues: u22 (copy), RESULT_REASON (ref), u66 (ref), fetchProductInfo (ref), u65 (ref), u64 (ref), styleTopbarIcon (copy), u35 (copy), u36 (copy), u28 (copy), TEXT (ref), u45 (copy), Constants (ref), u29 (copy), u30 (copy), fetchAd (copy), u21 (copy), Workspace (ref), enterCooldown (copy), u50 (copy), u44 (copy), u26 (copy)
            local v127 = `server result: {p126.reason or p126.result}`;

            if u22 then
                print((`[SingleAdRewardHUD/HUD] {v127}`));
            end;

            if p126.reason == RESULT_REASON.REWARD_ASSIGNED then
                if p126.assignedProductId then
                    local assignedProductId = p126.assignedProductId;
                    u66 = assignedProductId;
                    task.spawn(function() -- Line: 335
                        -- upvalues: fetchProductInfo (ref), assignedProductId (copy), u66 (ref), u65 (ref), u64 (ref), styleTopbarIcon (ref), u35 (ref), u36 (ref), u28 (ref), TEXT (ref), u45 (ref), Constants (ref), u29 (ref), u30 (ref)
                        local v128 = fetchProductInfo(assignedProductId);

                        if assignedProductId ~= u66 then
                            return;
                        end;

                        u65 = not v128 and "" or v128.icon;

                        if u64 then
                            styleTopbarIcon(u64);
                        end;

                        local v129 = u35;
                        local v130;

                        if v129 == nil then
                            v130 = false;
                        else
                            v130 = v129:IsA("ImageLabel") or v129:IsA("ImageButton");
                        end;

                        if v130 then
                            local v131;

                            if u36 == nil then
                                v131 = false;
                            else
                                v131 = u36:IsA("GuiObject");
                            end;

                            local v132 = u65 ~= "";
                            u35.Image = u65;
                            u35.Visible = v132 or not v131;

                            if v131 then
                                u36.Visible = not v132;
                            end;
                        end;

                        if not v128 then
                            return;
                        end;

                        local v133 = u28;
                        local v134;

                        if v133 == nil then
                            v134 = false;
                        else
                            v134 = v133:IsA("TextLabel") or (v133:IsA("TextButton") or v133:IsA("TextBox"));
                        end;

                        if v134 then
                            local v135;

                            if v128.name == "" then
                                local REWARD_FALLBACK_NAME = TEXT.REWARD_FALLBACK_NAME;

                                if u45 then
                                    v135 = u45.get(REWARD_FALLBACK_NAME, nil);
                                else
                                    v135 = Constants.fillText(REWARD_FALLBACK_NAME.source, nil);
                                end;
                            else
                                v135 = v128.name;
                            end;

                            u28.Text = v135;
                        end;

                        local v136 = u29;
                        local v137;

                        if v136 == nil then
                            v137 = false;
                        else
                            v137 = v136:IsA("TextLabel") or (v136:IsA("TextButton") or v136:IsA("TextBox"));
                        end;

                        if v137 then
                            u29.Text = v128.description;
                        end;

                        local v138 = u30;
                        local v139;

                        if v138 == nil then
                            v139 = false;
                        else
                            v139 = v138:IsA("ImageLabel") or v138:IsA("ImageButton");
                        end;

                        if v139 and v128.icon ~= "" then
                            u30.Image = v128.icon;
                        end;
                    end);
                end;

                return;
            end;

            task.delay(2, fetchAd);

            if p126.reason == RESULT_REASON.CLAIM_LIMIT_REACHED then
                task.spawn(function() -- Line: 532
                    -- upvalues: u21 (ref), Workspace (ref), enterCooldown (ref), u50 (ref)
                    local PlacementInfo = u21.GetPlacementInfo();

                    if PlacementInfo and PlacementInfo.windowResetsAt then
                        local v140 = PlacementInfo.windowResetsAt - Workspace:GetServerTimeNow();
                        enterCooldown((math.max(0, v140)));
                    end;

                    u50.pending = false;
                end);

                return;
            end;

            if p126.reason == RESULT_REASON.COOLDOWN then
                if p126.secondsLeft and p126.secondsLeft > 0 then
                    enterCooldown(p126.secondsLeft);
                end;

                u50.pending = false;

                return;
            end;

            u50.pending = false;
            u50.claimable = false;
            u44.apply(u26, "Unavailable");
        end);
        local u141;

        if u34 then
            u141 = u34:FindFirstChild(UI.NOTIFICATION.name);
        else
            u141 = u34;
        end;

        if not (u141 and u141:IsA("GuiObject")) then
            u141 = nil;
        end;

        local u142 = true;

        if u141 then
            u141.Visible = true;
        end;

        local u143 = findPart(u33, UI.HIGHLIGHTER, "GuiObject");

        if u34 and u143 then
            u34.MouseEnter:Connect(function() -- Line: 563
                -- upvalues: u143 (copy)
                u143.Visible = true;
            end);
            u34.MouseLeave:Connect(function() -- Line: 566
                -- upvalues: u143 (copy)
                u143.Visible = false;
            end);
        end;

        local function setHudSelected(p144: boolean) -- Line: 571
            -- upvalues: u35 (copy), u36 (copy), Font_new_ret2 (ref), Font_new_ret (ref)
            for _, v in { u35, u36 } do
                if v and (v:IsA("TextLabel") or v:IsA("TextButton")) then
                    local v145;

                    if p144 then
                        v145 = Font_new_ret2;
                    else
                        v145 = Font_new_ret;
                    end;

                    v.FontFace = v145;
                end;
            end;
        end;

        local function dismissNotification() -- Line: 580
            -- upvalues: u142 (ref), u141 (copy)
            if u142 then
                u142 = false;

                if u141 then
                    u141.Visible = false;
                end;
            end;
        end;

        local function openPanel() -- Line: 590
            -- upvalues: u24 (copy), u51 (ref), updateContainerScale (copy), u54 (ref), TweenService (ref), TweenInfo_new_ret (ref), u21 (copy), fetchAd (copy), tryLogOpportunity (copy)
            if not (u24 and u51) then
                return;
            end;

            updateContainerScale();
            u51.Scale = u54 * 0.85;
            u24.Visible = true;
            TweenService:Create(u51, TweenInfo_new_ret, {
                Scale = u54
            }):Play();

            if not u21.IsAvailable() then
                task.spawn(fetchAd);
            end;

            tryLogOpportunity();
        end;

        local function closePanel() -- Line: 605
            -- upvalues: u24 (copy), u51 (ref), u64 (ref), setHudSelected (copy), TweenService (ref), TweenInfo_new_ret2 (ref), u54 (ref)
            if not (u24 and (u51 and u24.Visible)) then
                return;
            end;

            if u64 and u64.isSelected then
                u64:deselect();

                return;
            end;

            setHudSelected(false);
            local v146 = TweenService:Create(u51, TweenInfo_new_ret2, {
                Scale = u54 * 0.85
            });
            v146:Play();
            v146.Completed:Connect(function() -- Line: 617
                -- upvalues: u24 (ref)
                u24.Visible = false;
            end);
        end;

        if v31 and v31:IsA("GuiButton") then
            v31.Activated:Connect(closePanel);
        end;

        if u34 and u34:IsA("GuiButton") then
            u34.Activated:Connect(function() -- Line: 629
                -- upvalues: u24 (copy), closePanel (copy), setHudSelected (copy), u142 (ref), u141 (copy), openPanel (copy)
                if u24 and u24.Visible then
                    closePanel();
                    setHudSelected(false);

                    return;
                end;

                if u142 then
                    u142 = false;

                    if u141 then
                        u141.Visible = false;
                    end;
                end;

                setHudSelected(true);
                openPanel();
            end);
        end;

        local function tryCreateTopbarIcon() -- Line: 642
            -- upvalues: u20 (copy), Constants (ref), u48 (copy), u33 (copy), getTopbarPlusIcon (ref), UDim_new_ret (ref), styleTopbarIcon (copy), u142 (ref), u141 (copy), openPanel (copy), closePanel (copy), u64 (ref)
            if u20:GetAttribute(Constants.ATTRIBUTE.USE_TOPBAR_PLUS) ~= true then
                return false;
            end;

            if not (u48 and (u33 and u48.isDefault(u33))) then
                return false;
            end;

            local v147 = getTopbarPlusIcon();

            if not v147 then
                return false;
            end;

            local u148 = v147.new();
            local success, result = pcall(function() -- Line: 654
                -- upvalues: u148 (copy), u20 (ref), UDim_new_ret (ref), styleTopbarIcon (ref), u142 (ref), u141 (ref), openPanel (ref), closePanel (ref)
                u148:setName(u20.Name);
                u148:setImageScale(0.8);
                u148:modifyTheme({ "IconImageCorner", "CornerRadius", UDim_new_ret });
                styleTopbarIcon(u148);
                u148:bindEvent("selected", function() -- Line: 660
                    -- upvalues: u142 (ref), u141 (ref), openPanel (ref)
                    if u142 then
                        u142 = false;

                        if u141 then
                            u141.Visible = false;
                        end;
                    end;

                    openPanel();
                end);
                u148:bindEvent("deselected", closePanel);

                if u142 then
                    u148:notify(u148.selected);
                end;
            end);

            if success then
                u64 = u148;
                u48.release(u33);

                return true;
            end;

            warn("[SingleAdRewardHUD] TopbarPlus icon setup failed, using HUD button:", result);
            u148:destroy();

            return false;
        end;

        local u149 = false;

        local function logButtonOpportunity(p150: string) -- Line: 682
            -- upvalues: u21 (copy), TELEMETRY_STEP (ref), u22 (copy)
            u21.LogTelemetry(TELEMETRY_STEP.BUTTON_OPPORTUNITY);
            local v151 = `telemetry: ButtonOpportunity ({p150})`;

            if u22 then
                print((`[SingleAdRewardHUD/HUD] {v151}`));
            end;
        end;

        u109 = function() -- Line: 686
            -- upvalues: u149 (ref), tryCreateTopbarIcon (copy), u22 (copy), u21 (copy), TELEMETRY_STEP (ref), u32 (copy), u34 (copy), findPart (ref), UI (ref), TweenService (ref), TweenInfo_new_ret3 (ref), u49 (copy), u33 (copy)
            if u149 then
                return;
            end;

            u149 = true;

            if not tryCreateTopbarIcon() then
                if u32 and u34 then
                    if u22 then
                        print("[SingleAdRewardHUD/HUD] access point: HUD button");
                    end;

                    local v152 = findPart(u34, UI.HUD_BUTTON_SCALE, "UIScale");

                    if not v152 then
                        v152 = Instance.new("UIScale");
                        v152.Name = UI.HUD_BUTTON_SCALE.name;
                        v152.Parent = u34;
                    end;

                    v152.Scale = 0;
                    u32.Enabled = true;
                    TweenService:Create(v152, TweenInfo_new_ret3, {
                        Scale = 1
                    }):Play();

                    if u49 and u33 then
                        task.spawn(u49, u33);
                    end;

                    u21.LogTelemetry(TELEMETRY_STEP.BUTTON_OPPORTUNITY);

                    if u22 then
                        print("[SingleAdRewardHUD/HUD] telemetry: ButtonOpportunity (hud)");
                    end;
                end;

                return;
            end;

            if u22 then
                print("[SingleAdRewardHUD/HUD] access point: TopbarPlus icon");
            end;

            u21.LogTelemetry(TELEMETRY_STEP.BUTTON_OPPORTUNITY);

            if u22 then
                print("[SingleAdRewardHUD/HUD] telemetry: ButtonOpportunity (topbar)");
            end;
        end;

        task.delay(5, function() -- Line: 716
            -- upvalues: u39 (ref), u21 (copy), u22 (copy), fetchAd (copy), u1 (ref), u2 (ref)
            if u39 then
                return;
            end;

            local PlacementInfo = u21.GetPlacementInfo();

            if PlacementInfo and PlacementInfo.enabled == false then
                if u22 then
                    print("[SingleAdRewardHUD/HUD] HUD off for this player (HUD_Rewards = false)");
                end;

                return;
            end;

            local v153 = fetchAd();

            for _, v in u1 do
                if u39 or (v153 == Enum.AdAvailabilityResult.IsAvailable or v153 and u2[v153]) then
                    return;
                end;

                task.wait(v);
                v153 = fetchAd();
            end;
        end);

        local function checkEligibility() -- Line: 737
            -- upvalues: u50 (copy), u21 (copy), u39 (ref), u44 (copy), u26 (copy), u66 (ref), fetchProductInfo (ref), u65 (ref), u64 (ref), styleTopbarIcon (copy), u35 (copy), u36 (copy), u28 (copy), TEXT (ref), u45 (copy), Constants (ref), u29 (copy), u30 (copy), Workspace (ref), enterCooldown (copy), tryBecomeAvailable (copy)
            if u50.connected and u50.claimable then
                return;
            end;

            if u50.pending then
                return;
            end;

            if u50.cooldownEndsAt > os.clock() then
                return;
            end;

            task.spawn(function() -- Line: 748
                -- upvalues: u21 (ref), u39 (ref), u44 (ref), u26 (ref), u66 (ref), fetchProductInfo (ref), u65 (ref), u64 (ref), styleTopbarIcon (ref), u35 (ref), u36 (ref), u28 (ref), TEXT (ref), u45 (ref), Constants (ref), u29 (ref), u30 (ref), u50 (ref), Workspace (ref), enterCooldown (ref), tryBecomeAvailable (ref)
                local PlacementInfo = u21.GetPlacementInfo();

                if u39 then
                    return;
                end;

                if not PlacementInfo then
                    u44.apply(u26, "Unavailable");

                    return;
                end;

                local u154 = PlacementInfo.assignedProductId or PlacementInfo.devProductId;

                if u154 and u154 ~= 0 then
                    u66 = u154;
                    task.spawn(function() -- Line: 335
                        -- upvalues: fetchProductInfo (ref), u154 (copy), u66 (ref), u65 (ref), u64 (ref), styleTopbarIcon (ref), u35 (ref), u36 (ref), u28 (ref), TEXT (ref), u45 (ref), Constants (ref), u29 (ref), u30 (ref)
                        local v155 = fetchProductInfo(u154);

                        if u154 ~= u66 then
                            return;
                        end;

                        u65 = not v155 and "" or v155.icon;

                        if u64 then
                            styleTopbarIcon(u64);
                        end;

                        local v156 = u35;
                        local v157;

                        if v156 == nil then
                            v157 = false;
                        else
                            v157 = v156:IsA("ImageLabel") or v156:IsA("ImageButton");
                        end;

                        if v157 then
                            local v158;

                            if u36 == nil then
                                v158 = false;
                            else
                                v158 = u36:IsA("GuiObject");
                            end;

                            local v159 = u65 ~= "";
                            u35.Image = u65;
                            u35.Visible = v159 or not v158;

                            if v158 then
                                u36.Visible = not v159;
                            end;
                        end;

                        if not v155 then
                            return;
                        end;

                        local v160 = u28;
                        local v161;

                        if v160 == nil then
                            v161 = false;
                        else
                            v161 = v160:IsA("TextLabel") or (v160:IsA("TextButton") or v160:IsA("TextBox"));
                        end;

                        if v161 then
                            local v162;

                            if v155.name == "" then
                                local REWARD_FALLBACK_NAME = TEXT.REWARD_FALLBACK_NAME;

                                if u45 then
                                    v162 = u45.get(REWARD_FALLBACK_NAME, nil);
                                else
                                    v162 = Constants.fillText(REWARD_FALLBACK_NAME.source, nil);
                                end;
                            else
                                v162 = v155.name;
                            end;

                            u28.Text = v162;
                        end;

                        local v163 = u29;
                        local v164;

                        if v163 == nil then
                            v164 = false;
                        else
                            v164 = v163:IsA("TextLabel") or (v163:IsA("TextButton") or v163:IsA("TextBox"));
                        end;

                        if v164 then
                            u29.Text = v155.description;
                        end;

                        local v165 = u30;
                        local v166;

                        if v165 == nil then
                            v166 = false;
                        else
                            v166 = v165:IsA("ImageLabel") or v165:IsA("ImageButton");
                        end;

                        if v166 and v155.icon ~= "" then
                            u30.Image = v155.icon;
                        end;
                    end);
                end;

                u50.connected = true;

                if PlacementInfo.claimsMax and (PlacementInfo.claimsMax > 0 and (PlacementInfo.claimsUsed and (PlacementInfo.claimsUsed >= PlacementInfo.claimsMax and PlacementInfo.windowResetsAt))) then
                    local v167 = PlacementInfo.windowResetsAt - Workspace:GetServerTimeNow();
                    enterCooldown((math.max(0, v167)));

                    return;
                end;

                if PlacementInfo.secondsLeft and PlacementInfo.secondsLeft > 0 then
                    enterCooldown(PlacementInfo.secondsLeft);

                    return;
                end;

                if PlacementInfo.eligible then
                    u50.eligible = true;
                    tryBecomeAvailable();

                    return;
                end;

                u50.eligible = false;
                u44.apply(u26, "Unavailable");
            end);
        end;

        if u24 then
            u24:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 795
                -- upvalues: u24 (copy), checkEligibility (copy)
                if u24.Visible then
                    checkEligibility();
                end;
            end);
        end;

        local function cleanup() -- Line: 803
            -- upvalues: u39 (ref), u38 (copy), u50 (copy), u64 (ref), u21 (copy), u22 (copy)
            if u39 then
                return;
            end;

            u39 = true;

            for _, v in u38 do
                v:Disconnect();
            end;

            table.clear(u38);

            if u50.cooldownThread then
                task.cancel(u50.cooldownThread);
                u50.cooldownThread = nil;
            end;

            if u64 then
                u64:destroy();
                u64 = nil;
            end;

            u21.Shutdown();

            if u22 then
                print("[SingleAdRewardHUD/HUD] cleaned up: placement left PlayerGui");
            end;
        end;

        local v168 = u20.AncestryChanged:Connect(function() -- Line: 823
            -- upvalues: u20 (copy), Players (ref), cleanup (copy)
            if not u20:IsDescendantOf(Players.LocalPlayer.PlayerGui) then
                cleanup();
            end;
        end);
        table.insert(u38, v168);
    end
};