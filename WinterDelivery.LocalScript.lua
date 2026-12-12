-- Decompiled with Potassium's decompiler.

local ContentProvider = game:GetService("ContentProvider");
local Debris = game:GetService("Debris");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local SoundService = game:GetService("SoundService");
local LocalPlayer = Players.LocalPlayer;
local WinterDelivery = ReplicatedStorage:WaitForChild("WinterDelivery");
local Config = require(WinterDelivery:WaitForChild("Config"));

if not Config.Enabled then
    return;
end;

local Flight = require(WinterDelivery:WaitForChild("Flight"));
local WinterDeliveryCinema = require(script.Parent:WaitForChild("WinterDeliveryCinema"));
local Event = WinterDelivery:WaitForChild("Event");
local GetRound = WinterDelivery:WaitForChild("GetRound");
local Assets = WinterDelivery:WaitForChild("Assets");
local Presentation = WinterDelivery:WaitForChild("Presentation");
local WinterDeliverySounds = SoundService:WaitForChild("WinterDeliverySounds");
local WinterDeliveryGuide = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("WinterDeliveryGuide");
local Children = WinterDeliveryGuide:GetChildren();
table.sort(Children, function(p1, p2) -- Line: 24
    return p1.Name < p2.Name;
end);
local Folder = Instance.new("Folder");
Folder.Name = "LocalWinterDeliveryVisuals";
Folder.Parent = workspace;
local u3 = {
    FrontLeft = 0,
    HindRight = 0.45,
    FrontRight = 3.141592653589793,
    HindLeft = 3.5915926535897933
};
local Color3_fromRGB_ret = Color3.fromRGB(255, 202, 48);
local ColorSequence_new_ret = ColorSequence.new(Color3.fromRGB(255, 244, 160), Color3.fromRGB(255, 174, 27));
local u4 = {
    Arrival = "rbxasset://sounds/volume_slider.ogg",
    GiftPickup = "rbxasset://sounds/volume_slider.ogg",
    GiftDelivered = "rbxasset://sounds/volume_slider.ogg",
    DoorKnock = "rbxasset://sounds/action_footsteps_plastic.mp3"
};
local u5 = {};
task.defer(function() -- Line: 51
    -- upvalues: u4 (copy), WinterDeliverySounds (copy), ContentProvider (copy), u5 (copy)
    local u6 = {};

    for i in u4 do
        local v7 = WinterDeliverySounds:FindFirstChild(i);

        if v7 and (v7:IsA("Sound") and v7.SoundId ~= "") then
            table.insert(u6, v7);
        end;
    end;

    pcall(function() -- Line: 57
        -- upvalues: ContentProvider (ref), u6 (copy), u5 (ref)
        ContentProvider:PreloadAsync(u6, function(p8, p9) -- Line: 58
            -- upvalues: u5 (ref)
            u5[p8] = p9 == Enum.AssetFetchStatus.Success;
        end);
    end);
end);
local u10 = nil;
local NotificationSystem = script.Parent:FindFirstChild("NotificationSystem");

if NotificationSystem then
    task.defer(function() -- Line: 67
        -- upvalues: NotificationSystem (copy), u10 (ref)
        local success, result = pcall(require, NotificationSystem);

        if success then
            u10 = result;
        end;
    end);
end;

local u11 = {};

for i = 1, Config.GiftVariants do
    local v12 = Assets:WaitForChild(string.format("Gift%02d", i));
    local BoundingBox, v13 = v12:GetBoundingBox();
    local v14 = v12:GetPivot():PointToObjectSpace(BoundingBox.Position);
    u11[i] = {
        Template = v12,
        Size = v13,
        RestHeight = v13.Y / 2 - v14.Y
    };
    local _ = i;
end;

local u15 = nil;
local u16 = {};
local u17 = nil;
local u18 = nil;
local u19 = 0;
local u20 = {};
local u21 = false;
local u22 = 0;

local function notify(p23) -- Line: 94
    -- upvalues: u10 (ref)
    if u10 then
        u10:SendNotification(p23, 4);
    end;
end;

local function playSound(p24, p25) -- Line: 98
    -- upvalues: Config (copy), WinterDeliverySounds (copy), u4 (copy), u5 (copy), Debris (copy), SoundService (copy)
    if Config.SoundsEnabled == false or WinterDeliverySounds:GetAttribute("Enabled") == false then
        return;
    end;

    local v26 = WinterDeliverySounds:FindFirstChild(p24);

    if not (v26 and (v26:IsA("Sound") and v26:GetAttribute("Enabled") ~= false)) then
        return;
    end;

    local SoundId = v26.SoundId;
    local v27 = u4[p24];

    if v27 and not v26.IsLoaded then
        if u5[SoundId] == true then
            v27 = SoundId;
        end;
    else
        v27 = SoundId;
    end;

    if v27 ~= "" then
        local v28;

        if typeof(p25) == "Vector3" then
            local workspace_CurrentCamera = workspace.CurrentCamera;

            if not workspace_CurrentCamera or (workspace_CurrentCamera.CFrame.Position - p25).Magnitude > v26.RollOffMaxDistance then
                return;
            end;

            v28 = Instance.new("Attachment");
            v28.Parent = workspace.Terrain;
            v28.WorldPosition = p25;
            Debris:AddItem(v28, 8);
        else
            v28 = p25;
        end;

        local u29 = v26:Clone();

        if v27 ~= v26.SoundId then
            u29.SoundId = v27;
            u29.PlaybackSpeed = p24 == "GiftPickup" and 1.32 or (p24 == "Arrival" and 0.8 or 1);
        end;

        u29.Parent = v28 or SoundService;
        u29:Play();

        if not u29.Looped then
            u29.Ended:Once(function() -- Line: 125
                -- upvalues: u29 (copy)
                u29:Destroy();
            end);
            Debris:AddItem(u29, 8);
        end;

        return u29;
    end;
end;

local function spark(p30, p31, p32) -- Line: 131
    -- upvalues: Presentation (copy), Folder (copy), ColorSequence_new_ret (copy), Debris (copy)
    local v33 = Presentation.SparkBurst:Clone();
    v33.Position = p30;
    v33.Parent = Folder;
    local Stars = v33.Attachment.Stars;

    if p32 then
        Stars.Color = ColorSequence_new_ret;
    end;

    Stars:Emit(p31);
    Debris:AddItem(v33, 1);
end;

local function makeCircle(p34, p35, p36, p37) -- Line: 141
    -- upvalues: Presentation (copy), Color3_fromRGB_ret (copy), Folder (copy)
    local v38 = Presentation.PurpleCircle:Clone();
    v38.Name = p34;

    if p37 then
        for _, child in v38:GetChildren() do
            child.Color = Color3_fromRGB_ret;
        end;
    end;

    v38:ScaleTo(p36 / 2);
    v38:PivotTo(CFrame.new(p35));
    v38.Parent = Folder;

    return v38;
end;

local function makeModel(p39, p40) -- Line: 153
    local v41 = p39:Clone();
    v41.Name = p40;

    for _, descendant in v41:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
        end;
    end;

    return v41;
end;

local function makeGift(p42, p43) -- Line: 167
    -- upvalues: makeModel (copy), u11 (copy), Color3_fromRGB_ret (copy), Presentation (copy)
    local v44 = makeModel(u11[p42.Variant].Template, p43);

    if p42.Golden then
        for _, descendant in v44:GetDescendants() do
            if descendant:IsA("MeshPart") then
                descendant.TextureID = "";
                descendant.Color = Color3_fromRGB_ret;
                descendant.Material = Enum.Material.SmoothPlastic;
                descendant.Reflectance = 0.12;
            end;
        end;

        local v45 = v44.PrimaryPart or v44:FindFirstChildWhichIsA("BasePart", true);

        if v45 then
            Presentation.GoldShimmer:Clone().Parent = v45;
        end;
    end;

    return v44;
end;

local u46 = WinterDeliveryCinema.new(Folder, playSound, makeGift);

local function makeSanta(p47) -- Line: 188
    -- upvalues: makeModel (copy), Assets (copy), u3 (copy), Folder (copy), playSound (copy), Presentation (copy)
    local v48 = makeModel(Assets.SantaVehicle, "Santa in Flight");
    local Pivot = v48:GetPivot();
    local v49 = {};

    for i = 1, 4 do
        local v50 = v48:FindFirstChild(string.format("Reindeer%02d", i));
        local v51;

        if v50 then
            local Pivot2 = v50:GetPivot();
            v51 = i;
            local v52 = {};

            for i2, v in u3 do
                local v53 = v50:FindFirstChild(i2);
                local v54;

                if v53 then
                    v54 = v53:FindFirstChild("Lower");
                else
                    v54 = v53;
                end;

                if v53 and v54 then
                    local v55 = {
                        Upper = v53,
                        Lower = v54,
                        Hip = Pivot2:ToObjectSpace(v53:GetPivot()),
                        Knee = v53:GetPivot():ToObjectSpace(v54:GetPivot()),
                        Phase = v
                    };
                    table.insert(v52, v55);
                end;
            end;

            v49[v51] = {
                Model = v50,
                Rest = Pivot:ToObjectSpace(Pivot2),
                Legs = v52
            };
        else
            v51 = i;
        end;
    end;

    v48:PivotTo(p47);
    v48.Parent = Folder;
    local v56 = v48.PrimaryPart or v48:FindFirstChildWhichIsA("BasePart", true);

    if v56 then
        playSound("SleighBells", v56);
    end;

    local SantaSleigh = v48:FindFirstChild("SantaSleigh");

    if SantaSleigh then
        local v57 = Presentation.SantaWake:Clone();
        v57.CFrame = SantaSleigh.CFrame:ToObjectSpace(p47 * CFrame.new(0, 3.2, 6.7));
        v57.Parent = SantaSleigh;
    end;

    return {
        Model = v48,
        Deer = v49
    };
end;

local function animateSanta(p58) -- Line: 225
    -- upvalues: u15 (ref), Flight (copy), u17 (ref), makeSanta (copy)
    local v59 = p58 - u15.StartsAt;
    local v60 = Flight.Sample(u15.Route, p58) * CFrame.new(0, math.sin(v59 * 3.5) * 0.37, 0);

    if not u17 then
        u17 = makeSanta(v60);
    end;

    u17.Model:PivotTo(v60);

    for i, v in u17.Deer do
        local v61 = v59 * 15 + (i - 1) * 0.7;
        local v62 = v60 * v.Rest * CFrame.new(0, math.sin(v61 * 2) * 0.13, 0);
        v.Model:PivotTo(v62);

        for _, v2 in v.Legs do
            local v63 = v61 + v2.Phase;
            local v64 = v62 * v2.Hip * CFrame.Angles(math.sin(v63) * 0.48, 0, 0);
            local math_cos_ret = math.cos(v63 - 0.62);
            local v65 = math.max(0, math_cos_ret) * 0.79;
            v2.Upper:PivotTo(v64);
            v2.Lower:PivotTo(v64 * v2.Knee * CFrame.Angles(v65, 0, 0));
        end;
    end;

    return v60;
end;

local function clearCarry(p66) -- Line: 246
    if not p66.Carry then
        return;
    end;

    for _, v in p66.Carry.IKObjects do
        v:Destroy();
    end;

    for _, v in p66.Carry.R6Arms do
        if v.Motor.Parent then
            v.Motor.Transform = CFrame.identity;
        end;
    end;

    p66.Carry.Model:Destroy();
    p66.Carry = nil;
end;

local function clearGround(p67) -- Line: 256
    if p67.Model then
        p67.Model:Destroy();
        p67.Model = nil;
    end;

    if p67.Circle then
        p67.Circle:Destroy();
        p67.Circle = nil;
    end;
end;

local function getCarryCharacter(p68) -- Line: 267
    -- upvalues: Players (copy)
    if p68 then
        p68 = Players:GetPlayerByUserId(p68);
    end;

    if p68 then
        p68 = p68.Character;
    end;

    if not p68 then
        return;
    end;

    local v69 = p68:FindFirstChildOfClass("Humanoid");
    local v70 = p68:FindFirstChild("UpperTorso") or p68:FindFirstChild("Torso");

    if v69 and (v69.Health > 0 and v70) then
        return p68, v69, v70;
    end;
end;

local function attachCarry(p71, p72, p73, p74, p75) -- Line: 277
    -- upvalues: u11 (copy), makeGift (copy), Folder (copy)
    local v76 = u11[p72.Variant];
    local v77 = makeGift(p72, "Carried Present");
    local math_min_ret = math.min(1, p75.Size.X * 0.91 / v76.Size.X, 1.65 / v76.Size.Y);
    v77:ScaleTo(v77:GetScale() * math_min_ret);
    local v78 = v76.Size * math_min_ret;
    local v79 = {
        Character = p73,
        Torso = p75,
        Model = v77,
        Offset = CFrame.new(0, -p75.Size.Y * 0.34, -p75.Size.Z / 2 - v78.Z / 2 - 0.09) * CFrame.Angles(-0.08726646259971647, 0, 0),
        IKObjects = {},
        R6Arms = {}
    };

    for _, v in { "Left", "Right" } do
        local Vector3_new_ret = Vector3.new((v == "Left" and -1 or 1) * (v78.X / 2 - 0.07), -v78.Y * 0.23, v78.Z * 0.07);
        local v80 = v79.Offset:PointToWorldSpace(Vector3_new_ret);
        local v81 = p73:FindFirstChild(v .. "UpperArm");
        local v82 = p73:FindFirstChild(v .. "Hand");
        local v83 = p75:FindFirstChild(v .. " Shoulder");

        if v81 and v82 then
            local Attachment = Instance.new("Attachment");
            Attachment.Name = "WinterDelivery" .. v .. "Grip";
            Attachment.Position = v80;
            Attachment.Parent = p75;
            table.insert(v79.IKObjects, Attachment);
            local IKControl = Instance.new("IKControl");
            IKControl.Name = "WinterDelivery" .. v .. "Hand";
            IKControl.Type = Enum.IKControlType.Position;
            IKControl.ChainRoot = v81;
            IKControl.EndEffector = v82;
            IKControl.Target = Attachment;
            IKControl.SmoothTime = 0.085;
            IKControl.Weight = 1;
            IKControl.Priority = 20;
            IKControl.Parent = p74;
            table.insert(v79.IKObjects, IKControl);
        elseif v83 and v83:IsA("Motor6D") then
            table.insert(v79.R6Arms, {
                Motor = v83,
                Target = v80
            });
        end;
    end;

    v77:PivotTo(p75.CFrame * v79.Offset);
    v77.Parent = Folder;
    p71.Carry = v79;
end;

local function pointR6Arm(p84, p85) -- Line: 328
    local Motor = p84.Motor;
    local Part0 = Motor.Part0;

    if not Part0 then
        return;
    end;

    local v86 = (Part0.CFrame * Motor.C0):PointToObjectSpace(p85.CFrame:PointToWorldSpace(p84.Target));

    if v86.Magnitude < 0.01 then
        return;
    end;

    local v87 = -Motor.C1:Inverse().UpVector;
    local Unit = v86.Unit;
    local v88 = v87:Cross(Unit);

    if v88.Magnitude > 0.001 then
        local CFrame_fromAxisAngle = CFrame.fromAxisAngle;
        local Unit2 = v88.Unit;
        local v89 = v87:Dot(Unit);
        local math_clamp_ret = math.clamp(v89, -1, 1);
        Motor.Transform = CFrame_fromAxisAngle(Unit2, (math.acos(math_clamp_ret)));
    end;
end;

RunService.PreSimulation:Connect(function() -- Line: 343
    -- upvalues: u16 (copy), pointR6Arm (copy)
    for _, v in u16 do
        local Carry = v.Carry;

        if Carry then
            for _, v2 in Carry.R6Arms do
                pointR6Arm(v2, Carry.Torso);
            end;
        end;
    end;
end);

local function renderCarry(p90, p91) -- Line: 352
    -- upvalues: getCarryCharacter (copy), clearCarry (copy), attachCarry (copy)
    local v92, v93, v94 = getCarryCharacter(p91.CarrierUserId);

    if p90.Carry and (p90.Carry.Character ~= v92 or p90.Carry.Torso ~= v94) then
        clearCarry(p90);
    end;

    if not v92 then
        return;
    end;

    if not p90.Carry then
        attachCarry(p90, p91, v92, v93, v94);
    end;

    p90.Carry.Model:PivotTo(v94.CFrame * p90.Carry.Offset);
end;

local function hideGuide() -- Line: 360
    -- upvalues: WinterDeliveryGuide (copy), u19 (ref), Children (copy)
    WinterDeliveryGuide.Enabled = false;

    for i = 1, u19 do
        Children[i].Visible = false;
        local _ = i;
    end;

    u19 = 0;
end;

local function guideEnd(p95, p96, p97, p98, p99) -- Line: 366
    local v100 = p95:WorldToViewportPoint(p97);
    local Vector2_new_ret = Vector2.new(v100.X, v100.Y);

    if v100.Z < 0.2 then
        local v101 = p95.CFrame:PointToObjectSpace(p97);
        local v102 = v101.X >= 0 and 1 or -1;
        local v103 = -v101.Y;
        local math_abs_ret = math.abs(v101.X);
        local math_abs_ret2 = math.abs(v101.Z);
        local v104 = v103 / math.max(math_abs_ret, math_abs_ret2, 1);
        Vector2_new_ret = p96 + Vector2.new(v102 * p98.X, math.clamp(v104, -0.75, 0.75) * p98.Y);
    end;

    local v105 = Vector2_new_ret - p96;
    local v106 = 1;

    if v105.X > 0 then
        v106 = math.min(v106, (p98.X - p99 - p96.X) / v105.X);
    elseif v105.X < 0 then
        v106 = math.min(v106, (p99 - p96.X) / v105.X);
    end;

    if v105.Y > 0 then
        v106 = math.min(v106, (p98.Y - p99 - p96.Y) / v105.Y);
    elseif v105.Y < 0 then
        v106 = math.min(v106, (p99 - p96.Y) / v105.Y);
    end;

    return p96 + v105 * v106;
end;

local function drawGuide(p107, p108, p109, p110) -- Line: 390
    -- upvalues: hideGuide (copy), guideEnd (copy), Children (copy), u19 (ref), WinterDeliveryGuide (copy)
    local ViewportSize = p107.ViewportSize;
    local math_min_ret = math.min(ViewportSize.X, ViewportSize.Y);

    if math_min_ret < 100 then
        return hideGuide();
    end;

    local math_clamp_ret = math.clamp(math_min_ret * 0.064, 16, 40);
    local v111 = p107:WorldToViewportPoint(p108.Position);
    local Vector2_new_ret = Vector2.new(math.clamp(v111.X, math_clamp_ret, ViewportSize.X - math_clamp_ret), (math.clamp(v111.Y, math_clamp_ret, ViewportSize.Y - math_clamp_ret)));

    if v111.Z < 0.2 then
        Vector2_new_ret = Vector2.new(ViewportSize.X / 2, ViewportSize.Y * 0.59);
    end;

    local v112 = guideEnd(p107, Vector2_new_ret, p109, ViewportSize, math_clamp_ret);
    local v113 = v112 - Vector2_new_ret;

    if v113.Magnitude < 10 then
        return hideGuide();
    end;

    local math_clamp_ret2 = math.clamp(math_min_ret * 0.056, 19, 42);
    local math_max_ret = math.max(math_clamp_ret2 * 0.85, v113.Magnitude / #Children);
    local v114 = p110 * 1.5 % 1 * math_max_ret;
    local math_atan2_ret = math.atan2(v113.Y, v113.X);
    local math_deg_ret = math.deg(math_atan2_ret);
    local math_floor_ret = math.floor((v113.Magnitude - v114) / math_max_ret - 0.75);
    local math_clamp_ret3 = math.clamp(math_floor_ret, 0, #Children - 1);

    for i = 1, math_clamp_ret3 + 1 do
        local v115 = Children[i];
        local v116 = i == math_clamp_ret3 + 1;
        local v117;

        if v116 then
            v117 = v112;
        else
            v117 = Vector2_new_ret + v113.Unit * (v114 + i * math_max_ret);
        end;

        local v118 = math_clamp_ret2 * (v116 and 1.14 or 0.88);
        v115.Position = UDim2.fromOffset(v117.X, v117.Y);
        v115.Size = UDim2.fromOffset(v118, v118);
        v115.Rotation = math_deg_ret;
        v115.Visible = true;
        local _ = i;
    end;

    for i = math_clamp_ret3 + 2, u19 do
        Children[i].Visible = false;
        local _ = i;
    end;

    u19 = math_clamp_ret3 + 1;
    WinterDeliveryGuide.Enabled = true;
end;

local function clearDestination() -- Line: 426
    -- upvalues: u18 (ref), WinterDeliveryGuide (copy), u19 (ref), Children (copy)
    if u18 then
        u18:Destroy();
        u18 = nil;
    end;

    WinterDeliveryGuide.Enabled = false;

    for i = 1, u19 do
        Children[i].Visible = false;
        local _ = i;
    end;

    u19 = 0;
end;

local function clearRound() -- Line: 434
    -- upvalues: u17 (ref), u16 (copy), clearCarry (copy), u18 (ref), WinterDeliveryGuide (copy), u19 (ref), Children (copy), u15 (ref)
    if u17 then
        u17.Model:Destroy();
        u17 = nil;
    end;

    for _, v in u16 do
        clearCarry(v);

        if v.Model then
            v.Model:Destroy();
            v.Model = nil;
        end;

        if v.Circle then
            v.Circle:Destroy();
            v.Circle = nil;
        end;
    end;

    table.clear(u16);

    if u18 then
        u18:Destroy();
        u18 = nil;
    end;

    WinterDeliveryGuide.Enabled = false;

    for i = 1, u19 do
        Children[i].Visible = false;
        local _ = i;
    end;

    u19 = 0;
    u15 = nil;
end;

local function loadRound(p119, p120) -- Line: 448
    -- upvalues: u22 (ref), clearRound (copy), u15 (ref), u16 (copy), playSound (copy), u10 (ref), u46 (copy)
    if p119.Id <= u22 then
        return;
    end;

    clearRound();
    u22 = p119.Id;
    u15 = p119;

    for i in p119.Gifts do
        u16[i] = {};
    end;

    if p120 then
        local v121 = workspace:GetServerTimeNow() - p119.StartsAt;

        if math.abs(v121) < 3 then
            playSound("Arrival");

            if u10 then
                u10:SendNotification("Santa is here! Find a present and take it to its owner.", 4);
            end;

            u46:QueueArrival(p119.Id, p119.StartsAt);
        end;
    end;
end;

local function updateGift(p122, p123, p124, p125, p126, p127) -- Line: 461
    -- upvalues: u22 (ref), u20 (ref), u15 (ref), u16 (copy), clearCarry (copy), LocalPlayer (copy), playSound (copy), Presentation (copy), Folder (copy), ColorSequence_new_ret (copy), Debris (copy), u46 (copy), u10 (ref)
    if u22 < p122 then
        table.insert(u20, table.pack(p122, p123, p124, p125, p126, p127));

        return;
    end;

    if not u15 or u15.Id ~= p122 then
        return;
    end;

    local v128 = u15.Gifts[p123];
    local v129 = u16[p123];

    if not (v128 and (v129 and p127 > v128.Revision)) then
        return;
    end;

    local State = v128.State;
    local CarrierUserId = v128.CarrierUserId;
    v128.State = p124;
    v128.CarrierUserId = p125;
    v128.Revision = p127;

    if p126 then
        for i, v in p126 do
            v128[i] = v;
        end;
    end;

    if p124 ~= "Carried" or p125 ~= CarrierUserId then
        clearCarry(v129);
    end;

    if p124 == "Queued" or (p124 == "Carried" or (p124 == "HandingOff" or p124 == "Delivered")) then
        if v129.Model then
            v129.Model:Destroy();
            v129.Model = nil;
        end;

        if v129.Circle then
            v129.Circle:Destroy();
            v129.Circle = nil;
        end;
    end;

    if p124 == "Falling" then
        v128.LandedAt = nil;
        v129.LandedFrame = nil;
        v129.WhooshPlayed = nil;
        v129.LandPlayed = nil;
        v129.ReadyPlayed = nil;
    end;

    if p124 == "Carried" and State ~= "Carried" then
        if p125 == LocalPlayer.UserId then
            playSound("GiftPickup");
            local v130 = v128.Position + Vector3.new(0, 1, 0);
            local Golden = v128.Golden;
            local v131 = Presentation.SparkBurst:Clone();
            v131.Position = v130;
            v131.Parent = Folder;
            local Stars = v131.Attachment.Stars;

            if Golden then
                Stars.Color = ColorSequence_new_ret;
            end;

            Stars:Emit(20);
            Debris:AddItem(v131, 1);
            u46:PrefetchFriend();
            local v132 = v128.Golden and "Golden present! Follow the arrows for double gems." or "Follow the purple arrows to deliver the present.";

            if u10 then
                u10:SendNotification(v132, 4);
            end;
        else
            playSound("GiftPickup", v128.Position);
        end;
    end;
end;

local function applyBuffered() -- Line: 502
    -- upvalues: u20 (ref), updateGift (copy)
    local v133 = u20;
    u20 = {};

    for _, v in v133 do
        updateGift(table.unpack(v, 1, v.n));
    end;
end;

local function requestRound() -- Line: 508
    -- upvalues: u21 (ref), GetRound (copy), loadRound (copy), applyBuffered (copy)
    if u21 then
        return;
    end;

    u21 = true;
    local success, result = pcall(function() -- Line: 511
        -- upvalues: GetRound (ref)
        return GetRound:InvokeServer();
    end);

    if success and result then
        loadRound(result, false);
        applyBuffered();
    end;

    u21 = false;
end;

Event.OnClientEvent:Connect(function(p134, p135, p136, p137, p138, p139, p140) -- Line: 519
    -- upvalues: loadRound (copy), applyBuffered (copy), u22 (ref), u20 (ref), updateGift (copy), requestRound (copy), u46 (copy), playSound (copy), Presentation (copy), Folder (copy), ColorSequence_new_ret (copy), Debris (copy), u10 (ref)
    if p134 ~= "Round" then
        if p134 == "Gift" then
            local v141;

            if u22 < p135 then
                v141 = #u20 == 0;
            else
                v141 = false;
            end;

            updateGift(p135, p136, p137, p138, p139, p140);

            if v141 then
                task.delay(1, requestRound);

                return;
            end;
        else
            if p134 == "Handoff" then
                u46:BeginHandoff(p135);

                return;
            end;

            if p134 == "Delivered" then
                playSound("GiftDelivered");
                local v142 = Presentation.SparkBurst:Clone();
                v142.Position = p137 + Vector3.new(0, 1, 0);
                v142.Parent = Folder;
                local Stars = v142.Attachment.Stars;

                if p136 then
                    Stars.Color = ColorSequence_new_ret;
                end;

                Stars:Emit(p136 and 40 or 30);
                Debris:AddItem(v142, 1);
                local string_format_ret = string.format(p136 and "Golden present delivered! +%s gems" or "Present delivered! +%s gems", p135);

                if u10 then
                    u10:SendNotification(string_format_ret, 4);

                    return;
                end;
            elseif p134 == "Feedback" and u10 then
                u10:SendNotification(p135, 4);
            end;
        end;

        return;
    end;

    loadRound(p135, true);
    applyBuffered();
end);

local function renderGround(p143, p144, p145, p146) -- Line: 538
    -- upvalues: u11 (copy), Config (copy), Flight (copy), u15 (ref), makeGift (copy), Folder (copy), playSound (copy), Presentation (copy), ColorSequence_new_ret (copy), Debris (copy), makeCircle (copy)
    if p145 < p144.DropAt then
        return;
    end;

    local v147 = u11[p144.Variant];
    local v148 = p144.State == "Landed" and true or p144.State == "Available";
    local v149;

    if v148 then
        v149 = p144.LandedAt + Config.DropSettleSeconds;
    else
        v149 = v148;
    end;

    local v150 = not v149 or p145 < v149;
    local v151 = nil;

    if v148 then
        p143.LandedFrame = p143.LandedFrame or Flight.DropPosition(u15, p144, p144.DropAt + Config.DropSeconds);

        if v150 then
            local math_clamp_ret = math.clamp((p145 - p144.LandedAt) / Config.DropSettleSeconds, 0, 1);
            v151 = p143.LandedFrame + Vector3.new(0, 1, 0) * (Flight.DropHoldHeight * (1 - math_clamp_ret ^ 2));
        end;
    else
        v151 = Flight.HeldDropPosition(u15, p144, p145);
    end;

    local Magnitude = ((v151 and v151.Position or p144.Position) - p146).Magnitude;

    if (v150 and 620 or 230) < Magnitude then
        if (v150 and 620 or 230) + 35 < Magnitude then
            if p143.Model then
                p143.Model:Destroy();
                p143.Model = nil;
            end;

            if p143.Circle then
                p143.Circle:Destroy();
                p143.Circle = nil;
            end;
        end;

        return;
    end;

    local v152 = (not p144.Golden or v150) and 0 or (math.sin(p145 * 3.4) + 1) * 0.11;
    local v153 = (v151 or p143.LandedFrame) + (v147.RestHeight + v152) * Vector3.new(0, 1, 0);

    if p143.Model then
        if v150 or (not p143.ModelLanded or p144.Golden) then
            p143.Model:PivotTo(v153);
            p143.ModelLanded = not v150;
        end;
    else
        p143.Model = makeGift(p144, "Dropped Present");
        p143.Model:PivotTo(v153);
        p143.Model.Parent = Folder;
        p143.ModelLanded = not v150;
    end;

    if not p143.WhooshPlayed and p145 - p144.DropAt <= 0.6 then
        p143.WhooshPlayed = true;
        playSound("GiftWhoosh", v151 and v151.Position or p144.Position);
    end;

    if not (p143.LandPlayed or (v150 or p145 - v149 > 0.6)) then
        p143.LandPlayed = true;
        playSound("GiftLand", p144.Position);
        local v154 = p144.Position + Vector3.new(0, 0.13, 0);
        local Golden = p144.Golden;
        local v155 = Presentation.SparkBurst:Clone();
        v155.Position = v154;
        v155.Parent = Folder;
        local Stars = v155.Attachment.Stars;

        if Golden then
            Stars.Color = ColorSequence_new_ret;
        end;

        Stars:Emit(10);
        Debris:AddItem(v155, 1);
    end;

    if p144.State == "Available" and (p144.ReadyAt <= p145 and not p143.Circle) then
        p143.Circle = makeCircle("Present Pickup Circle", p144.Position, Config.PickupCircleRadius, p144.Golden);

        if not p143.ReadyPlayed and p145 - p144.ReadyAt <= 0.6 then
            playSound("GiftReady", p144.Position);
        end;

        p143.ReadyPlayed = true;
    end;
end;

RunService.PreRender:Connect(function() -- Line: 588
    -- upvalues: u15 (ref), clearRound (copy), animateSanta (copy), u17 (ref), u46 (copy), LocalPlayer (copy), u16 (copy), renderCarry (copy), renderGround (copy), u18 (ref), WinterDeliveryGuide (copy), u19 (ref), Children (copy), Config (copy), Presentation (copy), Folder (copy), drawGuide (copy)
    local ServerTimeNow = workspace:GetServerTimeNow();

    if u15 and u15.ExpiresAt <= ServerTimeNow then
        clearRound();
    end;

    local v156 = nil;

    if u15 and (u15.StartsAt <= ServerTimeNow and ServerTimeNow <= u15.EndsFlightAt) then
        v156 = animateSanta(ServerTimeNow);
    elseif u17 then
        u17.Model:Destroy();
        u17 = nil;
    end;

    u46:Step(ServerTimeNow, u15 and u15.Id, v156);
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not (u15 and workspace_CurrentCamera) then
        return;
    end;

    local v157 = nil;
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("UpperTorso") or Character:FindFirstChild("Torso");
    end;

    for i, v in u15.Gifts do
        local v158 = u16[i];

        if v.State == "Carried" then
            renderCarry(v158, v);

            if v.CarrierUserId == LocalPlayer.UserId then
                v157 = v.DestinationPosition;
            end;
        elseif v.State == "Falling" or (v.State == "Landed" or v.State == "Available") then
            renderGround(v158, v, ServerTimeNow, workspace_CurrentCamera.CFrame.Position);
        end;
    end;

    if not (v157 and (Character and not u46:IsPlaying())) then
        if u18 or WinterDeliveryGuide.Enabled then
            if u18 then
                u18:Destroy();
                u18 = nil;
            end;

            WinterDeliveryGuide.Enabled = false;

            for i = 1, u19 do
                Children[i].Visible = false;
                local _ = i;
            end;

            u19 = 0;
        end;

        return;
    end;

    if u18 then
        if u18:GetPivot().Position ~= v157 then
            u18:PivotTo(CFrame.new(v157));
        end;
    else
        local DeliveryRadius = Config.DeliveryRadius;
        local v159 = Presentation.PurpleCircle:Clone();
        v159.Name = "Present Delivery Circle";
        v159:ScaleTo(DeliveryRadius / 2);
        v159:PivotTo(CFrame.new(v157));
        v159.Parent = Folder;
        u18 = v159;
    end;

    drawGuide(workspace_CurrentCamera, Character, v157 + Vector3.new(0, 0.3, 0), ServerTimeNow);
end);

if not u21 then
    u21 = true;
    local success, result = pcall(function() -- Line: 511
        -- upvalues: GetRound (copy)
        return GetRound:InvokeServer();
    end);

    if success and result then
        loadRound(result, false);
        applyBuffered();
    end;

    u21 = false;
end;