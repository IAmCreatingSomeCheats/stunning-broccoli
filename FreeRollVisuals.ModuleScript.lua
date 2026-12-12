-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local SoundService = game:GetService("SoundService");
local RollDiceMotion = require(script.Parent:WaitForChild("RollDiceMotion"));
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local SpinUI = PlayerGui:WaitForChild("SpinUI");
local FreeRollDie = ReplicatedStorage:WaitForChild("FreeRollDie");
local RollRewardTemplate = SpinUI:WaitForChild("RollRewardTemplate");
local OnFreeRollPresentation = ReplicatedStorage:WaitForChild("OnFreeRollPresentation");
local Dash = SoundService:WaitForChild("Dash");
local u1 = { "3 Gems", "5 Gems", "100 Gems" };
local u2 = {};
local u3 = false;
local u4 = nil;
local u5 = 0;
local Image = RollRewardTemplate.UGC.Image;
local u6 = FreeRollDie:GetAttribute("HalfSize") or FreeRollDie:GetExtentsSize().Y / 2;
local v7 = {};

local function destroy(p8) -- Line: 31
    -- upvalues: u2 (copy)
    u2[p8.UserId] = nil;

    if p8.Billboard then
        p8.Billboard:Destroy();
    end;

    if p8.Die then
        p8.Die:Destroy();
    end;
end;

local function getRewardIcon(p9, p10) -- Line: 37
    if p10 == "Free UGC" then
        return p9.UGC;
    end;

    if p10 == "3 Skill Points" then
        return p9.SkillPoints;
    end;

    return p9.Gem;
end;

local function setUGCImage(p11, p12) -- Line: 43
    if type(p12) == "number" and p12 > 0 then
        p11.UGC.Image = "rbxthumb://type=Asset&id=" .. string.format("%.0f", p12) .. "&w=420&h=420";
    end;
end;

local function createVisual(p13) -- Line: 49
    -- upvalues: FreeRollDie (copy), RollRewardTemplate (copy), PlayerGui (copy), LocalPlayer (copy), Image (ref)
    local v14 = FreeRollDie:Clone();
    local v15 = RollRewardTemplate:Clone();
    v15.Name = "FreeRollReward";
    v15.Adornee = v14.PrimaryPart;
    v15.Enabled = false;
    v15.Parent = PlayerGui;
    p13.Die = v14;
    p13.Billboard = v15;
    p13.Label = v15.Reward;
    p13.Gem = v15.Gem;
    p13.UGC = v15.UGC;
    p13.SkillPoints = v15.SkillPoints;

    if p13.UserId == LocalPlayer.UserId then
        p13.UGC.Image = Image;
    end;

    local AssetId = p13.AssetId;

    if type(AssetId) == "number" and AssetId > 0 then
        p13.UGC.Image = "rbxthumb://type=Asset&id=" .. string.format("%.0f", AssetId) .. "&w=420&h=420";
    end;
end;

local function showReward(p16, p17, p18) -- Line: 66
    -- upvalues: LocalPlayer (copy), Dash (copy)
    if p16.VisibleIcon then
        p16.VisibleIcon.Visible = false;
        p16.VisibleIcon.UIScale.Scale = 1;
    end;

    local v19;

    if p17 == "Free UGC" then
        v19 = p16.UGC;
    elseif p17 == "3 Skill Points" then
        v19 = p16.SkillPoints;
    else
        v19 = p16.Gem;
    end;

    p16.VisibleIcon = v19;
    p16.ShownAt = p18;
    p16.Label.Text = p17;
    v19.Visible = true;

    if p16.UserId == LocalPlayer.UserId then
        Dash:Play();
    end;
end;

local function nextPreview(p20) -- Line: 79
    -- upvalues: u1 (copy)
    local Random2 = p20.Random;
    local v21 = Random2:NextInteger(1, 20);

    if v21 == 1 then
        return "Free UGC";
    end;

    if v21 < 4 then
        return "100K Gems";
    end;

    if v21 < 14 then
        return "3 Skill Points";
    end;

    local v22 = Random2:NextInteger(1, 2);

    if p20.PreviousGem <= v22 then
        v22 = v22 + 1;
    end;

    p20.PreviousGem = v22;

    return u1[v22];
end;

local function update() -- Line: 91
    -- upvalues: SpinUI (copy), PlayerGui (copy), u2 (copy), RollDiceMotion (copy), createVisual (copy), LocalPlayer (copy), Dash (copy), u1 (copy), u6 (copy), u4 (ref)
    local ServerTimeNow = workspace:GetServerTimeNow();
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local Enabled = SpinUI.Enabled;

    if Enabled then
        if SpinUI:GetAttribute("RollRewardHidden") == true then
            Enabled = false;
        else
            Enabled = PlayerGui:GetAttribute("UltraRollAnimating") ~= true;
        end;
    end;

    for _, v in u2 do
        local v23 = ServerTimeNow - v.StartTime;
        local v24 = v.FinishTime and v.FinishTime <= ServerTimeNow;

        if v.Duration + 120 < v23 or v24 and (not v.Result or v.FinishTime + 3.5 <= ServerTimeNow) then
            u2[v.UserId] = nil;

            if v.Billboard then
                v.Billboard:Destroy();
            end;

            if v.Die then
                v.Die:Destroy();
            end;
        else
            local v25 = v.Die and 105 or 85;
            local v26;

            if workspace_CurrentCamera then
                v26 = (workspace_CurrentCamera.CFrame.Position - v.Landing).Magnitude <= v25;
            else
                v26 = workspace_CurrentCamera;
            end;

            local Character = v.Player.Character;

            if v26 and (Character and (not v.ThrowStarted and v23 < 0.55)) then
                v.ThrowStarted = true;
                RollDiceMotion.beginThrow(Character, v.StartTime);
            end;

            if v26 then
                v26 = RollDiceMotion.ReleaseTime <= v23;
            end;

            if v26 then
                if not v.Die then
                    createVisual(v);
                end;

                local v27;

                if v24 then
                    if v.ResultShown then
                        v27 = v;
                    else
                        v.ResultShown = true;
                        local ResultAssetId = v.ResultAssetId;

                        if type(ResultAssetId) == "number" and ResultAssetId > 0 then
                            v.UGC.Image = "rbxthumb://type=Asset&id=" .. string.format("%.0f", ResultAssetId) .. "&w=420&h=420";
                        end;

                        local Result = v.Result;
                        local FinishTime = v.FinishTime;

                        if v.VisibleIcon then
                            v.VisibleIcon.Visible = false;
                            v.VisibleIcon.UIScale.Scale = 1;
                        end;

                        local v28;

                        if Result == "Free UGC" then
                            v28 = v.UGC;
                        elseif Result == "3 Skill Points" then
                            v28 = v.SkillPoints;
                        else
                            v28 = v.Gem;
                        end;

                        v.VisibleIcon = v28;
                        v.ShownAt = FinishTime;
                        v.Label.Text = Result;
                        v28.Visible = true;

                        if v.UserId == LocalPlayer.UserId then
                            Dash:Play();
                            v27 = v;
                        else
                            v27 = v;
                        end;
                    end;
                else
                    local math_floor_ret = math.floor((v23 - RollDiceMotion.ReleaseTime) / 0.2);

                    if v.PreviewIndex < math_floor_ret then
                        v27 = v;
                        local v29 = nil;

                        for i = v.PreviewIndex + 1, math_floor_ret do
                            local Random2 = v27.Random;
                            local v30 = Random2:NextInteger(1, 20);
                            local v31;

                            if v30 == 1 then
                                v31 = i;
                                v29 = "Free UGC";
                            elseif v30 < 4 then
                                v31 = i;
                                v29 = "100K Gems";
                            elseif v30 < 14 then
                                v31 = i;
                                v29 = "3 Skill Points";
                            else
                                local v32 = Random2:NextInteger(1, 2);

                                if v27.PreviousGem <= v32 then
                                    v32 = v32 + 1;
                                end;

                                v27.PreviousGem = v32;
                                v29 = u1[v32];
                                v31 = i;
                            end;
                        end;

                        v27.PreviewIndex = math_floor_ret;
                        local v33 = v27.StartTime + RollDiceMotion.ReleaseTime + math_floor_ret * 0.2;

                        if v27.VisibleIcon then
                            v27.VisibleIcon.Visible = false;
                            v27.VisibleIcon.UIScale.Scale = 1;
                        end;

                        local v34;

                        if v29 == "Free UGC" then
                            v34 = v27.UGC;
                        elseif v29 == "3 Skill Points" then
                            v34 = v27.SkillPoints;
                        else
                            v34 = v27.Gem;
                        end;

                        v27.VisibleIcon = v34;
                        v27.ShownAt = v33;
                        v27.Label.Text = v29;
                        v34.Visible = true;

                        if v27.UserId == LocalPlayer.UserId then
                            Dash:Play();
                        end;
                    else
                        v27 = v;
                    end;
                end;

                if v27.VisibleIcon then
                    local math_clamp_ret = math.clamp((ServerTimeNow - v27.ShownAt) / (v24 and 0.42 or 0.2), 0, 1);
                    v27.VisibleIcon.UIScale.Scale = math.sin(math_clamp_ret * 3.141592653589793) * (v24 and 0.25 or 0.15) + 1;
                end;

                if not v27.Settled then
                    if v24 then
                        v23 = v27.Duration;
                    end;

                    v27.Die:PivotTo(RollDiceMotion.pose(v27.Origin, v27.Landing, v27.Facing, v23, v27.Duration, u6, v27.GroundNormal));
                    v27.Settled = v27.Duration <= v23;
                end;

                if not v27.Die.Parent then
                    v27.Die.Parent = workspace;
                end;

                v27.Billboard.Enabled = Enabled;
            elseif v.Die then
                v.Die.Parent = nil;
                v.Billboard.Enabled = false;
            end;
        end;
    end;

    if not next(u2) then
        u4:Disconnect();
        u4 = nil;
    end;
end;

local function start(p35, p36, p37) -- Line: 153
    -- upvalues: Players (copy), u2 (copy), LocalPlayer (copy), u3 (ref), u5 (ref), SpinUI (copy), PlayerGui (copy), RollDiceMotion (copy), u4 (ref), RunService (copy), update (copy)
    local PlayerByUserId = Players:GetPlayerByUserId(p35);

    if not (PlayerByUserId and (typeof(p37.Landing) == "Vector3" and (typeof(p37.Origin) == "Vector3" and (typeof(p37.Facing) == "Vector3" and (typeof(p37.GroundNormal) == "Vector3" and (type(p37.StartTime) == "number" and (type(p37.Duration) == "number" and (p37.Duration > 0 and type(p37.Seed) == "number")))))))) then
        return;
    end;

    local v38 = u2[p35];

    if v38 then
        u2[v38.UserId] = nil;

        if v38.Billboard then
            v38.Billboard:Destroy();
        end;

        if v38.Die then
            v38.Die:Destroy();
        end;
    end;

    local v39 = {
        PreviewIndex = -1,
        UserId = p35,
        Player = PlayerByUserId,
        Id = p36,
        Origin = p37.Origin,
        Landing = p37.Landing,
        Facing = p37.Facing,
        GroundNormal = p37.GroundNormal,
        StartTime = p37.StartTime,
        Duration = p37.Duration,
        AssetId = p37.AssetId,
        Random = Random.new(p37.Seed)
    };
    v39.PreviousGem = v39.Random:NextInteger(1, 3);
    u2[p35] = v39;

    if PlayerByUserId == LocalPlayer and u3 then
        u3 = false;

        if workspace:GetServerTimeNow() <= u5 and (SpinUI.Enabled and (SpinUI:GetAttribute("RollRewardHidden") ~= true and PlayerGui:GetAttribute("UltraRollAnimating") ~= true)) then
            RollDiceMotion.beginCamera(p37.Facing, p37.StartTime);
        end;
    end;

    if not u4 then
        u4 = RunService.PreRender:Connect(update);
    end;
end;

OnFreeRollPresentation.OnClientEvent:Connect(function(p40, p41, p42, p43) -- Line: 189
    -- upvalues: start (copy), u2 (copy)
    if type(p41) ~= "number" or (type(p42) ~= "number" or type(p43) ~= "table") then
        return;
    end;

    if p40 == "Start" then
        start(p41, p42, p43);

        return;
    end;

    if p40 == "Finish" then
        local v44 = u2[p41];

        if not (v44 and (v44.Id == p42 and type(p43.FinishTime) == "number")) then
            return;
        end;

        v44.FinishTime = p43.FinishTime;
        local v45;

        if type(p43.Reward) == "string" then
            v45 = p43.Reward;
        else
            v45 = nil;
        end;

        v44.Result = v45;
        v44.ResultAssetId = p43.AssetId;
    end;
end);
Players.PlayerRemoving:Connect(function(p46) -- Line: 202
    -- upvalues: u2 (copy)
    local v47 = u2[p46.UserId];

    if v47 then
        u2[v47.UserId] = nil;

        if v47.Billboard then
            v47.Billboard:Destroy();
        end;

        if v47.Die then
            v47.Die:Destroy();
        end;
    end;
end);

function v7.FollowNextRoll() -- Line: 207
    -- upvalues: u3 (ref), u5 (ref)
    u3 = true;
    u5 = workspace:GetServerTimeNow() + 2;
end;

function v7.CancelFollow() -- Line: 212
    -- upvalues: u3 (ref), RollDiceMotion (copy)
    u3 = false;
    RollDiceMotion.stopCamera();
end;

function v7.SetSelectionPreview(p48) -- Line: 217
    -- upvalues: Image (ref)
    if type(p48) == "string" and p48 ~= "" then
        Image = p48;
    end;
end;

return v7;