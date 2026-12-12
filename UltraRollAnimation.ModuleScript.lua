-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local PaidRollRewardModel = require(game:GetService("ReplicatedStorage"):WaitForChild("PaidRollRewardModel"));
local v1 = {};
local u2 = {
    Ultra = true,
    Golden = true,
    Astra = true
};

local function finite(p3) -- Line: 44
    local v4;

    if type(p3) == "number" and p3 == p3 then
        v4 = math.abs(p3) < (1 / 0);
    else
        v4 = false;
    end;

    return v4;
end;

local function smooth(p5: number) -- Line: 48
    local math_clamp_ret = math.clamp(p5, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
end;

local function readPayload(p6) -- Line: 53
    -- upvalues: u2 (copy), PaidRollRewardModel (copy)
    if type(p6) ~= "table" then
        return nil;
    end;

    if not (type(p6.Id) == "string" and (#p6.Id ~= 0 and (#p6.Id <= 220 and (p6.State == "Pending" or p6.State == "Granted"))) and (type(p6.Rewards) == "table" and (#p6.Rewards >= 1 and #p6.Rewards <= 10))) then
        return nil;
    end;

    if p6.RollType ~= nil and (type(p6.RollType) ~= "string" or not u2[p6.RollType]) then
        return nil;
    end;

    local v7 = {};
    local v8 = {};

    if p6.RewardDetails ~= nil and (type(p6.RewardDetails) ~= "table" or #p6.RewardDetails ~= #p6.Rewards) then
        return nil;
    end;

    for i, v in p6.Rewards do
        if type(i) ~= "number" or (i % 1 ~= 0 or (i < 1 or (#p6.Rewards < i or (type(v) ~= "string" or (#v == 0 or #v > 240))))) then
            return nil;
        end;

        local v9 = p6.RewardDetails and p6.RewardDetails[i];

        if v9 ~= nil and type(v9) ~= "table" then
            return nil;
        end;

        local v10;

        if v9 then
            v10 = PaidRollRewardModel.ReadItems(v9.Items);
        else
            v10 = PaidRollRewardModel.Legacy(v);
        end;

        if not (v10 and (not v9 or PaidRollRewardModel.Name(v10) == v)) then
            return nil;
        end;

        if v9 and (v9.Id ~= nil and (type(v9.Id) ~= "string" or #v9.Id > 60)) then
            return nil;
        end;

        table.insert(v7, v);
        table.insert(v8, {
            Items = v10
        });
    end;

    if #v7 ~= #p6.Rewards then
        return nil;
    end;

    if p6.AssetId ~= nil then
        local AssetId = p6.AssetId;
        local v11;

        if type(AssetId) == "number" and AssetId == AssetId then
            v11 = math.abs(AssetId) < (1 / 0);
        else
            v11 = false;
        end;

        if not (v11 and (p6.AssetId > 0 and p6.AssetId % 1 == 0)) then
            return nil;
        end;
    end;

    if p6.Image ~= nil and (type(p6.Image) ~= "string" or #p6.Image > 300) then
        return nil;
    end;

    if p6.DoubleGems ~= nil and type(p6.DoubleGems) ~= "boolean" then
        return nil;
    end;

    if p6.UGCGranted ~= nil and type(p6.UGCGranted) ~= "boolean" then
        return nil;
    end;

    if p6.GemsGranted ~= nil then
        local GemsGranted = p6.GemsGranted;
        local v12;

        if type(GemsGranted) == "number" and GemsGranted == GemsGranted then
            v12 = math.abs(GemsGranted) < (1 / 0);
        else
            v12 = false;
        end;

        if not v12 or p6.GemsGranted < 0 then
            return nil;
        end;
    end;

    if p6.FallbackGems ~= nil then
        local FallbackGems = p6.FallbackGems;
        local v13;

        if type(FallbackGems) == "number" and FallbackGems == FallbackGems then
            v13 = math.abs(FallbackGems) < (1 / 0);
        else
            v13 = false;
        end;

        if not v13 or p6.FallbackGems < 0 then
            return nil;
        end;
    end;

    return {
        Id = p6.Id,
        State = p6.State,
        Rewards = v7,
        AssetId = p6.AssetId,
        RollType = p6.RollType or "Ultra",
        Image = p6.Image,
        DoubleGems = p6.DoubleGems,
        UGCGranted = p6.UGCGranted,
        RewardDetails = v8,
        GemsGranted = p6.GemsGranted,
        FallbackGems = p6.FallbackGems
    };
end;

local function setReward(u14: table, u15: table, p16: number) -- Line: 88
    -- upvalues: PaidRollRewardModel (copy)
    local Items = u15.RewardDetails[p16].Items;

    local function icon(p17) -- Line: 92
        -- upvalues: u15 (copy), u14 (copy)
        if p17.Type == "UGC" then
            return u15.Image or "rbxthumb://type=Asset&id=" .. tostring(u15.AssetId or 0) .. "&w=420&h=420";
        end;

        if p17.Type == "Rolls" then
            return u14.RollIcons[p17.RollType];
        end;

        return u14.GemImage;
    end;

    local v18 = false;
    local v19 = false;

    for _, v in Items do
        v18 = v18 or v.Type == "Rolls";
        v19 = v19 or v.Type == "Gems";
    end;

    local v20 = #Items;
    u14.RewardIcon.Visible = v20 == 1;
    u14.Compound.Visible = v20 > 1;
    local RewardIcon = u14.RewardIcon;
    local v21 = Items[1];
    local v22;

    if v21.Type == "UGC" then
        v22 = u15.Image or "rbxthumb://type=Asset&id=" .. tostring(u15.AssetId or 0) .. "&w=420&h=420";
    elseif v21.Type == "Rolls" then
        v22 = u14.RollIcons[v21.RollType];
    else
        v22 = u14.GemImage;
    end;

    RewardIcon.Image = v22;
    local CompoundLayout = u14.CompoundLayout;
    local v23;

    if v20 <= 2 then
        v23 = UDim2.fromScale(0.48, 0.96);
    elseif v20 == 3 then
        v23 = UDim2.fromScale(0.31, 0.96);
    else
        v23 = UDim2.fromScale(0.31, 0.47);
    end;

    CompoundLayout.CellSize = v23;

    for i, v in u14.CompoundIcons do
        v.Visible = i <= v20;

        if Items[i] then
            local v24 = Items[i];
            local v25;

            if v24.Type == "UGC" then
                v25 = u15.Image or "rbxthumb://type=Asset&id=" .. tostring(u15.AssetId or 0) .. "&w=420&h=420";
            elseif v24.Type == "Rolls" then
                v25 = u14.RollIcons[v24.RollType];
            else
                v25 = u14.GemImage;
            end;

            v.Image = v25;
        end;
    end;

    u14.RewardName.Text = PaidRollRewardModel.Name(Items, u15.DoubleGems) .. (v20 == 1 and Items[1].Type == "UGC" and "!" or "");
    u14.RewardDetail.Text = v18 and "BONUS ROLLS PLAY AUTOMATICALLY" or (v19 and u15.DoubleGems and "2x GEMS BONUS" or u14.DetailText);
    u14.Counter.Text = #u15.Rewards <= 1 and "" or "ROLL " .. p16 .. " / " .. #u15.Rewards;
    u14.Revealed = false;
    u14.LastTick = -1;
end;

local function bindScene(p26: userdata, p27: boolean) -- Line: 120
    -- upvalues: PaidRollRewardModel (copy)
    local FullScreenEffects = p26:WaitForChild("InputBlocker"):WaitForChild("FullScreenEffects");
    local SquareStage = FullScreenEffects:WaitForChild("SquareStage");
    local RainbowDice = SquareStage:WaitForChild("RainbowDice");
    local RevealedItem = SquareStage:WaitForChild("RevealedItem");
    local RewardIcon = RevealedItem:WaitForChild("RewardIcon");
    local UltraRollTitle = FullScreenEffects:WaitForChild("UltraRollTitle");
    local CompoundReward = RevealedItem:WaitForChild("CompoundReward");
    local v28 = {
        LastTick = -1,
        Revealed = false,
        Gui = p26,
        Group = FullScreenEffects,
        Stage = SquareStage,
        Backdrop = FullScreenEffects:WaitForChild("RadiantBackdrop"),
        Light = FullScreenEffects:WaitForChild("RisingLight"),
        Flash = FullScreenEffects:WaitForChild("RevealFlash"),
        Title = UltraRollTitle,
        TitleGradient = UltraRollTitle:WaitForChild("UIGradient"),
        Rolling = FullScreenEffects:WaitForChild("Rolling"),
        Counter = FullScreenEffects:WaitForChild("RollCounter"),
        Dice = RainbowDice,
        DiceScale = RainbowDice:WaitForChild("UIScale"),
        Aura = SquareStage:WaitForChild("RainbowAuraBack"),
        AuraFront = SquareStage:WaitForChild("RainbowAuraFront"),
        Stars = {},
        Sparkles = {},
        Reward = RevealedItem,
        RewardScale = RevealedItem:WaitForChild("UIScale"),
        RewardIcon = RewardIcon,
        RewardName = FullScreenEffects:WaitForChild("RewardName"),
        RewardDetail = FullScreenEffects:WaitForChild("RewardDetail")
    };
    local v29;

    if p27 then
        v29 = p26:FindFirstChild("RollTick");
    else
        v29 = nil;
    end;

    v28.Tick = v29;
    local v30;

    if p27 then
        v30 = p26:FindFirstChild("RewardReveal");
    else
        v30 = nil;
    end;

    v28.Reveal = v30;
    v28.Defaults = {};
    v28.GemImage = RewardIcon.Image;
    v28.Compound = CompoundReward;
    v28.CompoundIcons = {};
    v28.CompoundLayout = CompoundReward:WaitForChild("UIGridLayout");
    v28.RollIcons = {};
    v28.DetailText = FullScreenEffects:WaitForChild("RewardDetail").Text;

    for i = 1, PaidRollRewardModel.MaxItems do
        local CompoundIcons = v28.CompoundIcons;
        local v31 = CompoundReward:WaitForChild("Icon" .. i);
        table.insert(CompoundIcons, v31);
        local _ = i;
    end;

    local RewardAssets = p26:FindFirstChild("RewardAssets");

    if RewardAssets then
        for _, child in RewardAssets:GetChildren() do
            if child:IsA("StringValue") then
                v28.RollIcons[child.Name] = child.Value;
            end;
        end;
    end;

    for _, child in SquareStage:GetChildren() do
        if child:IsA("ImageLabel") then
            if child.Name:match("^OrbitingStar%d+$") then
                table.insert(v28.Stars, child);
            end;

            if child.Name:match("^LightSparkle%d+$") then
                table.insert(v28.Sparkles, child);
            end;
        end;
    end;

    table.sort(v28.Stars, function(p32, p33) -- Line: 163
        return p32.Name < p33.Name;
    end);
    table.sort(v28.Sparkles, function(p34, p35) -- Line: 164
        return p34.Name < p35.Name;
    end);

    for _, descendant in p26:GetDescendants() do
        local v36 = {};

        if descendant:IsA("GuiObject") then
            local Size = descendant.Size;
            v36.Position = descendant.Position;
            v36.Size = Size;
            local Visible = descendant.Visible;
            v36.Rotation = descendant.Rotation;
            v36.Visible = Visible;
            v36.ZIndex = descendant.ZIndex;
            v36.BackgroundTransparency = descendant.BackgroundTransparency;
        end;

        if descendant:IsA("ImageLabel") then
            local ImageTransparency = descendant.ImageTransparency;
            v36.Image = descendant.Image;
            v36.ImageTransparency = ImageTransparency;
        end;

        if descendant:IsA("TextLabel") then
            local TextTransparency = descendant.TextTransparency;
            v36.Text = descendant.Text;
            v36.TextTransparency = TextTransparency;
        end;

        if descendant:IsA("CanvasGroup") then
            v36.GroupTransparency = descendant.GroupTransparency;
        end;

        if descendant:IsA("UIScale") then
            v36.Scale = descendant.Scale;
        end;

        if descendant:IsA("UIGradient") then
            v36.Offset = descendant.Offset;
        end;

        if descendant:IsA("UIGridLayout") then
            v36.CellSize = descendant.CellSize;
        end;

        if descendant:IsA("Sound") then
            v36.PlaybackSpeed = descendant.PlaybackSpeed;
        end;

        v28.Defaults[descendant] = v36;
    end;

    return v28;
end;

local function resize(p37, p38: number) -- Line: 190
    return UDim2.new(p37.X.Scale * p38, p37.X.Offset * p38, p37.Y.Scale * p38, p37.Y.Offset * p38);
end;

local function hideRoll(p39: table) -- Line: 194
    p39.Dice.Visible = false;
    p39.Reward.Visible = false;
    p39.RewardName.Visible = false;
    p39.RewardDetail.Visible = false;
    p39.Rolling.Visible = false;
    p39.Aura.ImageTransparency = 1;
    p39.AuraFront.ImageTransparency = 1;

    for _, v in p39.Stars do
        v.ImageTransparency = 1;
    end;

    for _, v in p39.Sparkles do
        v.ImageTransparency = 1;
    end;

    if p39.Tick then
        p39.Tick:Stop();
    end;

    if p39.Reveal then
        p39.Reveal:Stop();
    end;
end;

local function render(p40: table, p41: number, p42: table) -- Line: 209
    local math_clamp_ret = math.clamp(p41, 0, 8);
    local math_clamp_ret2 = math.clamp(math_clamp_ret / 0.65, 0, 1);
    local v43 = math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);
    local math_clamp_ret3 = math.clamp((math_clamp_ret - 7.68) / 0.32, 0, 1);
    local math_clamp_ret4 = math.clamp((math_clamp_ret - 5.85) / 0.4, 0, 1);
    local v44 = math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2);
    local math_clamp_ret5 = math.clamp((math_clamp_ret - (p42.EffectsFadeStartSeconds or 0.8)) / (p42.EffectsFadeDurationSeconds or 1.2), 0, 1);
    local v45 = math_clamp_ret5 * math_clamp_ret5 * (3 - math_clamp_ret5 * 2) * (1 - v44);
    local math_clamp_ret6 = math.clamp((math_clamp_ret - 1.1) / 4.75, 0, 1);
    local v46 = (math.exp(math_clamp_ret6 * 3.8) - 1) * 0.19;
    local v47 = (math_clamp_ret6 * 0.003 + 0.0018) * v43 * (1 - v44);
    local Defaults = p40.Defaults;
    p40.Group.Position = Defaults[p40.Group].Position + UDim2.fromScale(math.sin(math_clamp_ret * 51) * v47, math.sin(math_clamp_ret * 63) * v47);
    p40.Group.GroupTransparency = 1 - (1 - Defaults[p40.Group].GroupTransparency) * v43 * (1 - math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2));
    p40.Light.BackgroundTransparency = 1 - (math_clamp_ret6 * 0.15 + 0.11) * v43 * (1 - v44);
    local Size = Defaults[p40.Backdrop].Size;
    local v48 = math_clamp_ret6 * 0.093 + 1;
    p40.Backdrop.Size = UDim2.new(Size.X.Scale * v48, Size.X.Offset * v48, Size.Y.Scale * v48, Size.Y.Offset * v48);
    p40.Backdrop.Rotation = Defaults[p40.Backdrop].Rotation + math.sin(math_clamp_ret * 0.6) * 2;
    p40.TitleGradient.Offset = Defaults[p40.TitleGradient].Offset + Vector2.new(math.sin(math_clamp_ret * 0.8) * 0.03, 0);
    p40.Title.Rotation = Defaults[p40.Title].Rotation + math.sin(math_clamp_ret * 2) * 1.2;
    local math_clamp_ret7 = math.clamp((math_clamp_ret - 0.22) / 0.65, 0, 1);
    local v49 = math.sin((math_clamp_ret - 0.8) * 20) * 9;
    local math_clamp_ret8 = math.clamp((math_clamp_ret - 1.1) / 0.9, 0, 1);
    local v50 = v49 * (1 - math_clamp_ret8 * math_clamp_ret8 * (3 - math_clamp_ret8 * 2));
    local math_clamp_ret9 = math.clamp((math_clamp_ret - 1.75) / 4.1, 0, 1);

    if math_clamp_ret >= 1.75 then
        v50 = (math.exp(math_clamp_ret9 * 4.2) - 1) * 53;
    end;

    p40.Dice.Position = Defaults[p40.Dice].Position + UDim2.fromScale(math.sin(math_clamp_ret * 19) * 0.009 * (1 - math_clamp_ret9), (1 - ((math_clamp_ret7 - 1) ^ 3 * 2.70158 + 1 + (math_clamp_ret7 - 1) ^ 2 * 1.70158)) * -1.9);
    p40.Dice.Rotation = Defaults[p40.Dice].Rotation + v50;
    p40.DiceScale.Scale = Defaults[p40.DiceScale].Scale * (math.sin(math_clamp_ret * 8) * 0.025 * (1 - v44) + 0.96) * (v44 * 0.75 + 1);
    p40.Dice.ImageTransparency = 1 - (1 - Defaults[p40.Dice].ImageTransparency) * (1 - v44);
    local v51;

    if math_clamp_ret >= 0.22 then
        v51 = v44 < 1;
    else
        v51 = false;
    end;

    p40.Dice.Visible = v51;
    p40.Aura.Rotation = Defaults[p40.Aura].Rotation - math.deg(v46);
    p40.AuraFront.Rotation = Defaults[p40.AuraFront].Rotation + math.deg(v46);
    p40.Aura.ImageTransparency = 1 - v45 * (1 - Defaults[p40.Aura].ImageTransparency);
    p40.AuraFront.ImageTransparency = 1 - v45 * (1 - Defaults[p40.AuraFront].ImageTransparency);

    for i, v in p40.Stars do
        local v52 = Defaults[v];
        local Position = v52.Position;
        local v53 = Position.X.Scale - 0.5;
        local v54 = Position.Y.Scale - 0.5;
        local math_cos_ret = math.cos(v46);
        local math_sin_ret = math.sin(v46);
        local v55 = v53 * math_sin_ret * 0.5769230769230769 + v54 * math_cos_ret;
        local math_clamp_ret10 = math.clamp((v55 / 0.3 + 1) / 2, 0, 1);
        v.Position = UDim2.new(0.5 + (v53 * math_cos_ret - v54 * math_sin_ret * 1.7333333333333334), Position.X.Offset, 0.5 + v55, Position.Y.Offset);
        local Size2 = v52.Size;
        local v56 = math_clamp_ret10 * 0.34 + 0.78;
        v.Size = UDim2.new(Size2.X.Scale * v56, Size2.X.Offset * v56, Size2.Y.Scale * v56, Size2.Y.Offset * v56);
        v.Rotation = v52.Rotation + math.sin(math_clamp_ret * 2 + i) * 18 + math.deg(v46) * 0.25;
        v.ImageTransparency = 1 - v45 * (1 - v52.ImageTransparency);
        v.ZIndex = math_clamp_ret10 > 0.5 and 14 or 7;
    end;

    for i, v in p40.Sparkles do
        local v57 = i * 2.39996 - v46 * 0.24;
        local v58 = i % 4 * 0.085 + 0.32;
        v.Position = UDim2.fromScale(math.cos(v57) * v58 + 0.5, math.sin(v57) * v58 + 0.5);
        local v59 = (math.sin(math_clamp_ret * 4 + i * 2) + 1) / 2;
        local Size2 = Defaults[v].Size;
        local v60 = (v59 * 0.04 + 0.018) / 0.04;
        v.Size = UDim2.new(Size2.X.Scale * v60, Size2.X.Offset * v60, Size2.Y.Scale * v60, Size2.Y.Offset * v60);
        v.Rotation = Defaults[v].Rotation + math_clamp_ret * 15;
        v.ImageTransparency = 1 - v45 * (1 - Defaults[v].ImageTransparency) * (v59 * 0.65 + 0.35);
    end;

    p40.Flash.BackgroundTransparency = 1 - math.sin(v44 * 3.141592653589793) * 0.72;
    p40.Reward.Visible = math_clamp_ret >= 5.92;
    local math_clamp_ret10 = math.clamp((math_clamp_ret - 5.92) / 0.36, 0, 1);
    local v61 = math_clamp_ret10 * math_clamp_ret10 * (3 - math_clamp_ret10 * 2);
    local math_clamp_ret11 = math.clamp((math_clamp_ret - 7.65) / 0.35, 0, 1);
    local v62 = math_clamp_ret11 * math_clamp_ret11 * (3 - math_clamp_ret11 * 2);
    p40.RewardScale.Scale = Defaults[p40.RewardScale].Scale * (v61 * 0.45 + 0.55 + math.sin(v61 * 3.141592653589793) * 0.12) * (1 - v62);
    p40.RewardIcon.Rotation = Defaults[p40.RewardIcon].Rotation + math.sin(math_clamp_ret * 2.4) * 3 * (1 - v62);
    p40.RewardName.Visible = math_clamp_ret >= 6.05;
    p40.RewardDetail.Visible = math_clamp_ret >= 6.05;
    p40.RewardName.TextTransparency = 1 - (1 - Defaults[p40.RewardName].TextTransparency) * (1 - v62);
    p40.RewardDetail.TextTransparency = 1 - (1 - Defaults[p40.RewardDetail].TextTransparency) * (1 - v62);
    local v63;

    if math_clamp_ret >= 0.55 then
        v63 = math_clamp_ret < 5.98;
    else
        v63 = false;
    end;

    p40.Rolling.Visible = v63;
    p40.Rolling.Text = "Rolling" .. string.rep(".", math.floor(math_clamp_ret * 2.6) % 3 + 1);
    p40.Rolling.Rotation = Defaults[p40.Rolling].Rotation + math.sin(math_clamp_ret * 5) * 1.5;

    if math_clamp_ret >= 5.95 and not p40.Revealed then
        p40.Revealed = true;

        if p40.Reveal then
            p40.Reveal:Play();
        end;
    end;

    local math_floor_ret = math.floor(v50 / 180);

    if math_clamp_ret9 > 0 and (v44 == 0 and math_floor_ret ~= p40.LastTick) then
        p40.LastTick = math_floor_ret;

        if p40.Tick then
            p40.Tick.PlaybackSpeed = math_clamp_ret6 * 0.8 + 0.8;
            p40.Tick:Play();
        end;
    end;
end;

function v1.Init(p64: table?) -- Line: 299
    -- upvalues: Players (copy), bindScene (copy), hideRoll (copy), setReward (copy), render (copy), readPayload (copy), RunService (copy)
    local u65 = p64 or {};
    local u66 = u65.Config or {};
    local v67 = u65.PlayerGui or Players.LocalPlayer:WaitForChild("PlayerGui");
    local u68 = u65.Gui or v67:WaitForChild("UltraRollReveal");
    local u69 = {
        Ultra = bindScene(u68, u66.SoundEnabled ~= false)
    };

    for i, v in u65.Guis or {} do
        if i ~= "Ultra" then
            u69[i] = bindScene(v, u66.SoundEnabled ~= false);
        end;
    end;

    local Ultra = u69.Ultra;

    for _, v in u69 do
        v.Gui.Enabled = false;
    end;

    local u70 = u66.DurationSeconds or 8;
    local v71;

    if type(u70) == "number" and u70 == u70 then
        v71 = math.abs(u70) < (1 / 0);
    else
        v71 = false;
    end;

    if v71 then
        if u70 >= 4 then
            v71 = u70 <= 12;
        else
            v71 = false;
        end;
    end;

    assert(v71, "Invalid Ultra Roll duration");
    local u72 = {};
    local u73 = {};
    local u74 = {};
    local u75 = {};
    local u76 = nil;
    local u77 = 0;
    local u78 = 1;
    local u79 = false;
    local u80 = nil;
    local u81 = {};

    local function callback(p82: function?, p83: table) -- Line: 324
        if not p82 then
            return;
        end;

        local success, result = pcall(p82, p83);

        if not success then
            warn("Ultra Roll callback failed:", result);
        end;
    end;

    local function disconnect() -- Line: 330
        -- upvalues: u80 (ref)
        if u80 then
            u80:Disconnect();
            u80 = nil;
        end;
    end;

    local function finish(p84: boolean) -- Line: 334
        -- upvalues: u76 (ref), hideRoll (ref), Ultra (ref), u68 (ref), u73 (copy), u74 (copy), u75 (copy), u65 (copy)
        local v85 = u76;
        hideRoll(Ultra);
        u68.Enabled = false;
        u76 = nil;

        if v85 then
            u73[v85.Id] = nil;

            if p84 then
                u74[v85.Id] = v85;
                table.insert(u75, v85.Id);

                if #u75 > 128 then
                    u74[table.remove(u75, 1)] = nil;
                end;

                local OnFinished = u65.OnFinished;

                if not OnFinished then
                    return;
                end;

                local success, result = pcall(OnFinished, v85);

                if not success then
                    warn("Ultra Roll callback failed:", result);
                end;
            end;
        end;
    end;

    local function resetRoll(p86: table, p87: number) -- Line: 350
        -- upvalues: hideRoll (ref), Ultra (ref), setReward (ref), render (ref), u66 (copy)
        hideRoll(Ultra);
        setReward(Ultra, p86, p87);
        render(Ultra, 0, u66);
    end;

    local function u90() -- Line: 356
        -- upvalues: u79 (ref), u76 (ref), u72 (copy), u73 (copy), u65 (copy), Ultra (ref), u69 (copy), u68 (ref), u77 (ref), u78 (ref), hideRoll (ref), setReward (ref), render (ref), u66 (copy)
        if u79 or (u76 or #u72 == 0) then
            return;
        end;

        local v88 = u73[u72[1]];

        if not v88 then
            table.remove(u72, 1);

            return;
        end;

        if u65.CanStart and not u65.CanStart(v88) then
            return;
        end;

        local v89 = u73[table.remove(u72, 1)];

        if not v89 then
            return;
        end;

        Ultra = u69[v89.RollType or "Ultra"] or u69.Ultra;
        u68 = Ultra.Gui;
        u76 = v89;
        u77 = 0;
        u78 = 1;
        hideRoll(Ultra);
        setReward(Ultra, v89, 1);
        render(Ultra, 0, u66);
        local OnStarted = u65.OnStarted;

        if OnStarted then
            local success, result = pcall(OnStarted, v89);

            if not success then
                warn("Ultra Roll callback failed:", result);
            end;
        end;

        if not u79 then
            u68.Enabled = true;
        end;
    end;

    function u81.Step(p91: number) -- Line: 373
        -- upvalues: u79 (ref), u90 (ref), u76 (ref), u72 (copy), u80 (ref), u68 (ref), hideRoll (ref), Ultra (ref), u73 (copy), u77 (ref), u66 (copy), u70 (copy), finish (copy), u78 (ref), setReward (ref), render (ref)
        if not u79 then
            local v92;

            if type(p91) == "number" and p91 == p91 then
                v92 = math.abs(p91) < (1 / 0);
            else
                v92 = false;
            end;

            if v92 and p91 >= 0 then
                u90();
                local v93 = u76;

                if not v93 then
                    if #u72 == 0 and u80 then
                        u80:Disconnect();
                        u80 = nil;
                    end;

                    return;
                end;

                if u68.Parent == nil then
                    local v94 = u76;
                    hideRoll(Ultra);
                    u68.Enabled = false;
                    u76 = nil;

                    if v94 then
                        u73[v94.Id] = nil;
                    end;

                    return;
                end;

                if not u66.ManualStep then
                    p91 = math.min(p91, 0.25);
                end;

                u77 = u77 + p91;

                if u77 >= u70 * #v93.Rewards then
                    finish(true);
                    u90();

                    return;
                end;

                local v95 = math.floor(u77 / u70) + 1;

                if v95 ~= u78 then
                    u78 = v95;
                    hideRoll(Ultra);
                    setReward(Ultra, v93, u78);
                    render(Ultra, 0, u66);
                end;

                render(Ultra, u77 % u70 / u70 * 8, u66);
            end;
        end;
    end;

    function u81.Enqueue(p96) -- Line: 397
        -- upvalues: u79 (ref), readPayload (ref), u69 (copy), u74 (copy), u65 (copy), u73 (copy), u72 (copy), u90 (ref), u66 (copy), u80 (ref), RunService (ref), u81 (copy)
        if u79 then
            return false;
        end;

        local v97 = readPayload(p96);

        if not (v97 and u69[v97.RollType or "Ultra"]) then
            return false;
        end;

        local v98 = u74[v97.Id];

        if v98 then
            if v98.State == "Pending" and v97.State == "Granted" then
                u74[v97.Id] = v97;
                local OnLateGranted = u65.OnLateGranted;

                if OnLateGranted then
                    local success, result = pcall(OnLateGranted, v97);

                    if not success then
                        warn("Ultra Roll callback failed:", result);
                    end;
                end;
            end;

            return true;
        end;

        local v99 = u73[v97.Id];

        if v99 then
            if v97.State == "Granted" then
                v99.State = "Granted";
            end;

            return true;
        end;

        if #u72 >= 24 then
            return false;
        end;

        u73[v97.Id] = v97;
        table.insert(u72, v97.Id);
        u90();

        if u66.ManualStep ~= true and not u80 then
            u80 = RunService.RenderStepped:Connect(u81.Step);
        end;

        return true;
    end;

    function u81.HasFinished(p100: string) -- Line: 422
        -- upvalues: u74 (copy)
        return u74[p100] ~= nil;
    end;

    function u81.IsPlaying() -- Line: 426
        -- upvalues: u79 (ref), u76 (ref), u72 (copy)
        return not u79 and (u76 ~= nil and true or #u72 > 0);
    end;

    function u81.Destroy() -- Line: 430
        -- upvalues: u79 (ref), u80 (ref), u76 (ref), hideRoll (ref), Ultra (ref), u68 (ref), u73 (copy), u69 (copy), u72 (copy), u74 (copy), u75 (copy)
        if u79 then
            return;
        end;

        u79 = true;

        if u80 then
            u80:Disconnect();
            u80 = nil;
        end;

        local v101 = u76;
        hideRoll(Ultra);
        u68.Enabled = false;
        u76 = nil;

        if v101 then
            u73[v101.Id] = nil;
        end;

        for _, v in u69 do
            for i, v2 in v.Defaults do
                local v102 = i;

                for i2, v3 in v2 do
                    v102[i2] = v3;
                end;
            end;

            v.Gui.Enabled = false;
        end;

        table.clear(u72);
        table.clear(u73);
        table.clear(u74);
        table.clear(u75);
    end;

    return u81;
end;

return v1;