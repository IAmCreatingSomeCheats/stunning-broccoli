-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local StarterPlayer = game:GetService("StarterPlayer");
local v1 = {};
local u2 = nil;

function v1.Init() -- Line: 8
    -- upvalues: u2 (ref), Players (copy), StarterPlayer (copy), ReplicatedStorage (copy)
    if u2 then
        return u2;
    end;

    local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
    local RollWinNotices = PlayerGui:WaitForChild("RollWinNotices");
    local StarterPlayerScripts = StarterPlayer:WaitForChild("StarterPlayerScripts");
    local PanelManager = require(StarterPlayerScripts:WaitForChild("PanelManager"));
    local ShopButtonAnimation = require(StarterPlayerScripts:WaitForChild("ShopButtonAnimation"));
    local u3 = {
        FreeRoll = RollWinNotices:WaitForChild("FreeUGCClaimNotice"),
        Verification = RollWinNotices:WaitForChild("FreeUGCNotice"),
        Selection = RollWinNotices:WaitForChild("FreeUGCSelectionNotice"),
        UltraRoll = RollWinNotices:WaitForChild("UltraUGCNotice"),
        GoldenRoll = RollWinNotices:WaitForChild("GoldenUGCNotice"),
        AstraRoll = RollWinNotices:WaitForChild("AstraUGCNotice")
    };
    local u4 = {};
    local u5 = {};
    local u6 = {};
    local u7 = nil;
    local u8 = false;
    local u9 = nil;

    local function schedule() -- Line: 29
        -- upvalues: u8 (ref), u9 (ref)
        if u8 then
            return;
        end;

        u8 = true;
        task.defer(function() -- Line: 32
            -- upvalues: u9 (ref), u8 (ref)
            u9();
            u8 = false;
        end);
    end;

    u9 = function() -- Line: 37
        -- upvalues: u7 (ref), PanelManager (copy), PlayerGui (copy), u4 (copy)
        if u7 and PanelManager:IsPanelOpen(u7) then
            return;
        end;

        u7 = nil;

        if PlayerGui:GetAttribute("UltraRollAnimating") == true or PanelManager.isOnePanelOpen then
            return;
        end;

        local table_remove_ret = table.remove(u4, 1);

        if not table_remove_ret then
            return;
        end;

        local Panel = table_remove_ret.Panel;
        local Selection = table_remove_ret.Selection;

        if Selection and type(Selection.AssetId) == "number" then
            Panel.RewardCard.ItemImage.Image = "rbxthumb://type=Asset&id=" .. Selection.AssetId .. "&w=420&h=420";
            Panel.RewardCard.Nameplate.ItemName.Text = type(Selection.Name) == "string" and Selection.Name ~= "" and Selection.Name or tostring(Selection.AssetId);
        end;

        u7 = Panel;
        PanelManager:OpenPanel(Panel);
    end;

    for i, v in u3 do
        ShopButtonAnimation.Bind(v.Close);
        ShopButtonAnimation.Bind(v.Action);
        v.Close.Activated:Connect(function() -- Line: 57
            -- upvalues: PanelManager (copy), v (copy)
            if PanelManager:IsPanelOpen(v) then
                PanelManager:CloseCurrentPanel();
            end;
        end);
        v.Action.Activated:Connect(function() -- Line: 60
            -- upvalues: PanelManager (copy), v (copy), i (copy), u2 (ref), PlayerGui (copy)
            if not PanelManager:IsPanelOpen(v) then
                return;
            end;

            if i == "Verification" then
                PanelManager:CloseCurrentPanel();

                return;
            end;

            if i == "Selection" then
                if u2.OpenPicker then
                    u2.OpenPicker();
                end;
            else
                PanelManager:OpenPanel(PlayerGui:WaitForChild("Shop"):WaitForChild("shopFrame"));
            end;
        end);
    end;

    local function panelChanged() -- Line: 72
        -- upvalues: u7 (ref), PanelManager (copy), RollWinNotices (copy), u8 (ref), u9 (ref)
        if u7 and not PanelManager:IsPanelOpen(u7) then
            u7 = nil;
        end;

        RollWinNotices.Backdrop.Visible = u7 ~= nil;

        if u8 then
            return;
        end;

        u8 = true;
        task.defer(function() -- Line: 32
            -- upvalues: u9 (ref), u8 (ref)
            u9();
            u8 = false;
        end);
    end;

    PanelManager.PanelStateChanged:Connect(panelChanged);
    PanelManager:OnPanelClose(panelChanged);
    PlayerGui:GetAttributeChangedSignal("UltraRollAnimating"):Connect(schedule);

    local function show(p10, p11, p12, p13) -- Line: 82
        -- upvalues: u3 (copy), u5 (copy), u6 (copy), u4 (copy), u8 (ref), u9 (ref)
        local v14 = p10 == "FreeRoll" and (p12 == "Verification" and u3.Verification or p12 == "Selection" and u3.Selection) or u3[p10];

        if not v14 then
            return;
        end;

        if type(p13) == "string" then
            local v15 = p13 .. ":" .. tostring(p12);

            if u5[v15] then
                return;
            end;

            u5[v15] = true;
            table.insert(u6, v15);

            if #u6 > 128 then
                u5[table.remove(u6, 1)] = nil;
            end;
        end;

        if #u4 >= 30 then
            return;
        end;

        table.insert(u4, {
            Panel = v14,
            Selection = p11
        });

        if u8 then
            return;
        end;

        u8 = true;
        task.defer(function() -- Line: 32
            -- upvalues: u9 (ref), u8 (ref)
            u9();
            u8 = false;
        end);
    end;

    local OnFreeUGCReceived = ReplicatedStorage:WaitForChild("OnFreeUGCReceived");
    OnFreeUGCReceived.OnClientEvent:Connect(show);
    OnFreeUGCReceived:FireServer("Ready");
    u2 = {
        Show = show
    };

    return u2;
end;

return v1;