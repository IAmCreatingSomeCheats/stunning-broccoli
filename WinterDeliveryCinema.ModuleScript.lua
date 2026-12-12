-- Decompiled with Potassium's decompiler.

local ContextActionService = game:GetService("ContextActionService");
local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local LocalPlayer = Players.LocalPlayer;
local WinterDelivery = ReplicatedStorage:WaitForChild("WinterDelivery");
local Config = require(WinterDelivery.Config);
local Presentation = WinterDelivery:WaitForChild("Presentation");
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local WinterDeliveryCinema = PlayerGui:WaitForChild("WinterDeliveryCinema");
local ArrivalTitle = WinterDeliveryCinema:WaitForChild("ArrivalTitle");
local Skip = WinterDeliveryCinema:WaitForChild("Skip");
local script_Parent = script.Parent;
local PanelManager = script_Parent:FindFirstChild("PanelManager");
local u1 = nil;

if PanelManager then
    task.defer(function() -- Line: 19
        -- upvalues: u1 (ref), PanelManager (copy)
        u1 = require(PanelManager);
    end);
end;

local u2 = { 0.035, 0.185, 0.347 };
local TweenInfo_new_ret = TweenInfo.new(0.33, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local Random_new_ret = Random.new();
local u3 = {};
u3.__index = u3;

local function smoothRange(p4, p5, p6) -- Line: 34
    local math_clamp_ret = math.clamp((p4 - p5) / (p6 - p5), 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
end;

local function interference(p7) -- Line: 39
    -- upvalues: PanelManager (copy), u1 (ref), GuiService (copy), PlayerGui (copy)
    if PanelManager and not u1 then
        return true;
    end;

    if GuiService.MenuIsOpen or (PlayerGui:GetAttribute("ProductPurchasePromptOpen") == true or PlayerGui:GetAttribute("UltraRollAnimating") == true) then
        return true;
    end;

    if p7 == "Arrival" then
        local SpinUI = PlayerGui:FindFirstChild("SpinUI");

        if u1 and u1.isOnePanelOpen or SpinUI and SpinUI:GetAttribute("FreeRollInProgress") == true then
            return true;
        end;

        local TutorialOverlay = PlayerGui:FindFirstChild("TutorialOverlay");

        if TutorialOverlay and TutorialOverlay.Enabled then
            return true;
        end;
    end;

    for _, v in { "CatalogLoadingScreen", "BoardAdsModal", "UltraRollReveal", "GoldenRollReveal", "AstraRollReveal" } do
        local v8 = PlayerGui:FindFirstChild(v);

        if v8 and v8.Enabled then
            return true;
        end;
    end;

    return false;
end;

local function getLivingCharacter() -- Line: 60
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;
    local v9;

    if Character then
        v9 = Character:FindFirstChildOfClass("Humanoid");
    else
        v9 = Character;
    end;

    if Character and (v9 and (v9.Health > 0 and (not v9.Sit and v9:GetState() ~= Enum.HumanoidStateType.Seated))) then
        return Character;
    end;

    return nil;
end;

local function getSceneFrames(p10, p11, p12) -- Line: 70
    local DeliveryScene = p10:FindFirstChild("DeliveryScene");

    local function frame(p13) -- Line: 72
        -- upvalues: DeliveryScene (copy)
        local v14 = DeliveryScene and DeliveryScene:FindFirstChild(p13);
        local v15 = v14 and v14:IsA("Attachment") and v14.WorldCFrame;

        return v15;
    end;

    local v16 = p12 - p11:GetPivot().Position;
    local Vector3_new_ret = Vector3.new(v16.X, 0, v16.Z);
    local v17;

    if Vector3_new_ret.Magnitude > 0.1 then
        v17 = Vector3_new_ret.Unit;
    else
        v17 = p10:GetPivot().LookVector;
    end;

    local Position = p11:GetPivot().Position;
    local Vector3_new_ret2 = Vector3.new(Position.X, p12.Y, Position.Z);
    local v18 = Vector3_new_ret2 - v17 * 0.25;
    local v19 = v17:Cross(Vector3.new(0, 1, 0));
    local v20;

    if DeliveryScene then
        v20 = DeliveryScene:FindFirstChild("KnockPosition");
    else
        v20 = DeliveryScene;
    end;

    local v21 = v20 and v20:IsA("Attachment") and v20.WorldCFrame;
    local v22 = v21 or CFrame.lookAlong(p12, -v17);
    local v23;

    if DeliveryScene then
        v23 = DeliveryScene:FindFirstChild("FriendAtDoor");
    else
        v23 = DeliveryScene;
    end;

    local v24 = v23 and v23:IsA("Attachment") and v23.WorldCFrame;
    local v25 = v24 or CFrame.lookAlong(v18, v17);
    local v26;

    if DeliveryScene then
        v26 = DeliveryScene:FindFirstChild("FriendInside");
    else
        v26 = DeliveryScene;
    end;

    local v27 = v26 and v26:IsA("Attachment") and v26.WorldCFrame;
    local v28 = v27 or CFrame.lookAlong(Vector3_new_ret2 - v17 * 3.2, v17);
    local v29;

    if DeliveryScene then
        v29 = DeliveryScene:FindFirstChild("Camera");
    else
        v29 = DeliveryScene;
    end;

    local v30 = v29 and v29:IsA("Attachment") and v29.WorldCFrame;

    return v22, v25, v28, v30 or CFrame.lookAt(p12 + v17 * 4.2 + v19 * 7.8 + Vector3.new(0, 4.7, 0), p12:Lerp(v18, 0.5) + Vector3.new(0, 3, 0)), DeliveryScene and DeliveryScene.CFrame or CFrame.lookAlong(Vector3_new_ret2, v17);
end;

local function makeArm(p31, p32) -- Line: 94
    local v33 = p31[p32 .. "Shoulder"];

    if not v33 then
        return nil;
    end;

    local v34 = p31[p32 .. "Elbow"];
    local v35 = p31[p32 .. "Wrist"];

    if not (v34 and v35) then
        local v36 = Vector3.new(0, -v33.Motor.Part1.Size.Y * 0.5, 0) - v33.EndPivot.Position;

        return {
            Shoulder = v33,
            Upper = v36,
            Reach = v36.Magnitude
        };
    end;

    local v37 = v34.Rest.Position - v33.EndPivot.Position;
    local v38 = v35.Rest.Position - v34.EndPivot.Position;
    local v39 = v35.EndPivot.Position.Y + v35.Motor.Part1.Size.Y * 0.5;

    return {
        Shoulder = v33,
        Elbow = v34,
        Upper = v37,
        Lower = v38,
        Reach = v37.Magnitude + v38.Magnitude + v39,
        Palm = v39
    };
end;

local function prepareActor(p40) -- Line: 111
    -- upvalues: makeArm (copy)
    local v41;

    if p40 then
        v41 = p40:FindFirstChildOfClass("Humanoid");
    else
        v41 = p40;
    end;

    local v42;

    if p40 then
        v42 = p40:FindFirstChild("HumanoidRootPart");
    else
        v42 = p40;
    end;

    if not (v41 and v42) then
        return nil;
    end;

    for _, descendant in p40:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Anchored = descendant == v42;
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            descendant.LocalTransparencyModifier = 0;
        elseif descendant:IsA("Decal") then
            descendant.LocalTransparencyModifier = 0;
        elseif descendant:IsA("LuaSourceContainer") or (descendant:IsA("Animator") or (descendant:IsA("IKControl") or (descendant:IsA("ForceField") or (descendant:IsA("BillboardGui") or descendant:IsA("ProximityPrompt"))))) then
            descendant:Destroy();
        end;
    end;

    v41.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
    v41.EvaluateStateMachine = false;
    p40.PrimaryPart = v42;
    local v43 = p40:FindFirstChild("Left Leg");
    local v44 = v42.Size.Y * 0.5 + v41.HipHeight + (not v43 and 0 or v43.Size.Y);
    local v45 = {};

    for _, descendant in p40:GetDescendants() do
        local v46 = descendant:IsA("AnimationConstraint");

        if (v46 or descendant:IsA("Motor6D")) and (descendant.Part0 and descendant.Part1) then
            if v46 then
                descendant.IsKinematic = true;
                descendant.Enabled = true;
            end;

            descendant.Transform = CFrame.identity;
            v45[descendant.Name:gsub(" ", "")] = {
                Motor = descendant,
                Rest = descendant.C0,
                EndPivot = descendant.C1
            };
        elseif descendant:IsA("BallSocketConstraint") then
            descendant.Enabled = false;
        end;
    end;

    return {
        Model = p40,
        StandHeight = v44,
        Root = v42,
        Bones = v45,
        Arms = {
            Left = makeArm(v45, "Left"),
            Right = makeArm(v45, "Right")
        }
    };
end;

local function copyPlayerCharacter(p47) -- Line: 153
    local Archivable = p47.Archivable;
    p47.Archivable = true;
    local v48 = p47:Clone();
    p47.Archivable = Archivable;

    return v48;
end;

local function hideParts(p49, p50) -- Line: 161
    for _, descendant in p50:GetDescendants() do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            p49.Hidden[descendant] = descendant.LocalTransparencyModifier;
            descendant.LocalTransparencyModifier = 1;
        end;
    end;
end;

local function setPose(p51, p52) -- Line: 170
    p51.Motor.Transform = p51.Rest:ToObjectSpace(p52);
end;

local function pose(p53, p54, p55, p56, p57) -- Line: 174
    local v58 = p53.Bones[p54];

    if v58 then
        local v59 = CFrame.new(v58.Rest.Position) * CFrame.Angles(p55, p56, p57) * v58.Rest.Rotation;
        v58.Motor.Transform = v58.Rest:ToObjectSpace(v59);
    end;
end;

local function stand(p60, p61, p62) -- Line: 181
    p60.Model:PivotTo(p61 + (p60.StandHeight + p62) * Vector3.new(0, 1, 0));
end;

local function lookRotation(p63, p64) -- Line: 185
    local Unit = p63.Unit;
    local Unit2 = p64.Unit;
    local v65 = Unit:Cross(Unit2);
    local v66 = Unit:Dot(Unit2);
    local math_clamp_ret = math.clamp(v66, -1, 1);

    if v65.Magnitude > 0.00001 then
        return CFrame.fromAxisAngle(v65.Unit, (math.acos(math_clamp_ret)));
    end;

    if math_clamp_ret > 0 then
        return CFrame.identity;
    end;

    local v67 = math.abs(Unit.X) < 0.8 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0);

    return CFrame.fromAxisAngle(Unit:Cross(v67).Unit, 3.141592653589793);
end;

local function pointJoint(p68, p69, p70, p71) -- Line: 197
    -- upvalues: lookRotation (copy)
    local v72 = p69 * p68.Rest;
    local v73 = v72 * p68.EndPivot:Inverse();
    local v74 = lookRotation(v73:VectorToWorldSpace(p70), p71) * v73.Rotation;
    local v75 = CFrame.new(v72.Position) * v74 * CFrame.new(-p68.EndPivot.Position);
    local v76 = p69:ToObjectSpace(v75 * p68.EndPivot);
    p68.Motor.Transform = p68.Rest:ToObjectSpace(v76);

    return v75;
end;

local function reachFor(p77, p78, p79, p80) -- Line: 206
    -- upvalues: pointJoint (copy)
    local v81 = p77.Arms[p78];

    if not v81 then
        return;
    end;

    if p80 <= 0 then
        v81.Shoulder.Motor.Transform = CFrame.identity;

        if v81.Elbow then
            v81.Elbow.Motor.Transform = CFrame.identity;
        end;

        return;
    end;

    local CFrame2 = v81.Shoulder.Motor.Part0.CFrame;
    local Position = (CFrame2 * v81.Shoulder.Rest).Position;
    local v82 = (Position - CFrame2.UpVector * (v81.Reach * 0.96)):Lerp(p79, p80) - Position;

    if v82.Magnitude <= 0.001 then
        return;
    end;

    if not v81.Elbow then
        pointJoint(v81.Shoulder, CFrame2, v81.Upper, v82);

        return;
    end;

    local Unit = v82.Unit;
    local Magnitude = v81.Upper.Magnitude;
    local v83 = v81.Lower.Magnitude + v81.Palm;
    local Magnitude2 = v82.Magnitude;
    local v84 = math.abs(Magnitude - v83) + 0.01;
    local math_clamp_ret = math.clamp(Magnitude2, v84, Magnitude + v83 - 0.01);
    local v85 = -CFrame2.UpVector + (p78 == "Right" and 1 or -1) * CFrame2.RightVector * 0.32;
    local v86 = v85 - Unit * v85:Dot(Unit);

    if v86.Magnitude < 0.01 then
        v86 = Unit:Cross(CFrame2.LookVector);
    end;

    local v87 = (Magnitude ^ 2 - v83 ^ 2 + math_clamp_ret ^ 2) / (math_clamp_ret * 2);
    local math_max_ret = math.max(0, Magnitude ^ 2 - v87 ^ 2);
    local math_sqrt_ret = math.sqrt(math_max_ret);
    local v88 = Unit * v87 + v86.Unit * math_sqrt_ret;
    local v89 = pointJoint(v81.Shoulder, CFrame2, v81.Upper, v88);
    pointJoint(v81.Elbow, v89, v81.Lower, Unit * math_clamp_ret - v88);
end;

local function gait(p90, p91, p92) -- Line: 240
    local v93 = math.sin(p91 * 1.55) * p92;
    local v94 = 0.63 * v93;
    local LeftHip = p90.Bones.LeftHip;

    if LeftHip then
        local v95 = CFrame.new(LeftHip.Rest.Position) * CFrame.Angles(v94, 0, 0) * LeftHip.Rest.Rotation;
        LeftHip.Motor.Transform = LeftHip.Rest:ToObjectSpace(v95);
    end;

    local v96 = -0.63 * v93;
    local RightHip = p90.Bones.RightHip;

    if RightHip then
        local v97 = CFrame.new(RightHip.Rest.Position) * CFrame.Angles(v96, 0, 0) * RightHip.Rest.Rotation;
        RightHip.Motor.Transform = RightHip.Rest:ToObjectSpace(v97);
    end;

    local v98 = math.max(0, v93) * -0.73;
    local LeftKnee = p90.Bones.LeftKnee;

    if LeftKnee then
        local v99 = CFrame.new(LeftKnee.Rest.Position) * CFrame.Angles(v98, 0, 0) * LeftKnee.Rest.Rotation;
        LeftKnee.Motor.Transform = LeftKnee.Rest:ToObjectSpace(v99);
    end;

    local v100 = math.max(0, -v93) * -0.73;
    local RightKnee = p90.Bones.RightKnee;

    if RightKnee then
        local v101 = CFrame.new(RightKnee.Rest.Position) * CFrame.Angles(v100, 0, 0) * RightKnee.Rest.Rotation;
        RightKnee.Motor.Transform = RightKnee.Rest:ToObjectSpace(v101);
    end;

    return math.abs(v93) * 0.17;
end;

local function holdPosition(p102, p103) -- Line: 249
    local CFrame2 = p102.Root.CFrame;

    return CFrame2.Position + CFrame2.LookVector * math.clamp((p102.Arms.Left and (p102.Arms.Left.Reach or 2) or 2) * 0.49, 0.7, 1.48) + CFrame2.RightVector * p103 + Vector3.new(0, 1, 0) * (p102.StandHeight * 0.21);
end;

local function holdGift(p104, p105, p106, p107, p108) -- Line: 256
    -- upvalues: reachFor (copy)
    reachFor(p105, p106, p107 + p105.Root.CFrame.RightVector * p104.GiftHalfWidth * (p106 == "Right" and 1 or -1) - Vector3.new(0, 0.12, 0), p108);
end;

local function followApproach(p109, p110) -- Line: 262
    -- upvalues: gait (copy)
    local TravelDistance = p109.TravelDistance;
    local math_clamp_ret = math.clamp((p110 - 0) / 1.38, 0, 1);
    local v111 = TravelDistance * (math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2));
    local FirstLeg = p109.FirstLeg;
    local v112;

    if FirstLeg > 0.01 and v111 < FirstLeg then
        v112 = p109.Start:Lerp(p109.CenterWalk, v111 / FirstLeg);
    else
        local v113 = p109.TravelDistance - FirstLeg;

        if v113 > 0.01 then
            v112 = p109.CenterWalk:Lerp(p109.VisitorFrame.Position, (math.clamp((v111 - FirstLeg) / v113, 0, 1)));
        else
            v112 = p109.VisitorFrame.Position;
        end;
    end;

    local v114;

    if FirstLeg > 0.01 then
        local Unit = (p109.CenterWalk - p109.Start).Unit;
        local LookVector = p109.VisitorFrame.LookVector;
        local v115 = FirstLeg - 0.7;
        local math_clamp_ret2 = math.clamp((v111 - v115) / (FirstLeg + 0.7 - v115), 0, 1);
        v114 = Unit:Lerp(LookVector, math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2));
    else
        v114 = p109.VisitorFrame.LookVector;
    end;

    local Vector3_new_ret = Vector3.new(v114.X, 0, v114.Z);
    local LookVector = p109.VisitorFrame.LookVector;
    local v116;

    if Vector3_new_ret.Magnitude > 0.01 then
        local Unit = Vector3_new_ret.Unit;
        local math_clamp_ret2 = math.clamp((p110 - 0.8) / 0.5799999999999998, 0, 1);
        v116 = Unit:Lerp(LookVector, math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2));
    else
        v116 = LookVector;
    end;

    if v116.Magnitude >= 0.05 then
        LookVector = v116;
    end;

    local v117 = workspace:Raycast(v112 + Vector3.new(0, 4.5, 0), Vector3.new(-0, -9, -0), p109.FloorRay);

    if v117 and v117.Normal.Y > 0.35 then
        v112 = Vector3.new(v112.X, v117.Position.Y, v112.Z);
    end;

    local math_clamp_ret2 = math.clamp((p110 - 0) / 0.18, 0, 1);
    local math_clamp_ret3 = math.clamp((p110 - 1.16) / 0.21999999999999997, 0, 1);
    local v118 = gait(p109.Visitor, v111, math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2) - math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2));
    local Visitor = p109.Visitor;
    local CFrame_lookAlong_ret = CFrame.lookAlong(v112, LookVector);
    Visitor.Model:PivotTo(CFrame_lookAlong_ret + (Visitor.StandHeight + v118) * Vector3.new(0, 1, 0));
end;

function u3.new(p119, p120, p121) -- Line: 287
    -- upvalues: u3 (copy), script_Parent (copy), Skip (copy)
    local u122 = setmetatable({
        Visuals = p119,
        PlaySound = p120,
        MakeGift = p121
    }, u3);

    local function skipArrival() -- Line: 293
        -- upvalues: u122 (copy)
        if u122.Active and u122.Active.Kind == "Arrival" then
            u122:Stop();
        end;
    end;

    local CartoonyButtonAnims = script_Parent:FindFirstChild("CartoonyButtonAnims");

    if CartoonyButtonAnims then
        require(CartoonyButtonAnims).BindAnimation(Skip, skipArrival);

        return u122;
    end;

    Skip.TextButton.Activated:Connect(skipArrival);

    return u122;
end;

function u3.PrefetchFriend(u123) -- Line: 307
    -- upvalues: Players (copy), LocalPlayer (copy), Random_new_ret (copy)
    if u123.FriendLoading or game.GameId == 0 then
        return;
    end;

    u123.FriendLoading = true;
    task.defer(function() -- Line: 310
        -- upvalues: u123 (copy), Players (ref), LocalPlayer (ref), Random_new_ret (ref)
        local success, result = pcall(function() -- Line: 311
            -- upvalues: u123 (ref), Players (ref), LocalPlayer (ref), Random_new_ret (ref)
            local Friends = u123.Friends;

            if not Friends then
                local FriendsAsync = Players:GetFriendsAsync(LocalPlayer.UserId);
                Friends = {};

                while true do
                    for _, v in FriendsAsync:GetCurrentPage() do
                        table.insert(Friends, v.Id);
                    end;

                    if FriendsAsync.IsFinished then
                        break;
                    end;

                    FriendsAsync:AdvanceToNextPageAsync();
                end;

                u123.Friends = Friends;
            end;

            if #Friends > 0 then
                return Players:CreateHumanoidModelFromUserIdAsync(Friends[Random_new_ret:NextInteger(1, #Friends)]);
            end;

            return nil;
        end);

        if success and result then
            if u123.PrefetchedFriend then
                u123.PrefetchedFriend:Destroy();
            end;

            u123.PrefetchedFriend = result;
        end;

        u123.FriendLoading = false;
    end);
end;

function u3.Stop(p124) -- Line: 338
    -- upvalues: ContextActionService (copy), WinterDeliveryCinema (copy)
    local Active = p124.Active;

    if not Active then
        return;
    end;

    p124.Active = nil;

    if Active.Kind == "Arrival" then
        ContextActionService:UnbindAction("WinterSkipSantaArrival");
    end;

    WinterDeliveryCinema.Enabled = false;

    if Active.TitleAnimation then
        Active.TitleAnimation:Cancel();
    end;

    if Active.Set then
        Active.Set:Destroy();
    end;

    for i, v in Active.Hidden do
        if i.Parent then
            i.LocalTransparencyModifier = v;
        end;
    end;

    local Camera = Active.Camera;

    if workspace.CurrentCamera == Camera and (Camera.CameraType == Enum.CameraType.Scriptable and (not Active.WrittenFrame or Camera.CFrame == Active.WrittenFrame)) then
        Camera.CameraSubject = Active.PreviousSubject;
        Camera.FieldOfView = Active.PreviousFov;
        Camera.CFrame = Active.PreviousFrame;
        Camera.Focus = Active.PreviousFocus;
        Camera.CameraType = Active.PreviousType;
    end;

    if Active.ReleaseHud then
        Active.ReleaseHud();
    end;
end;

function u3.Begin(p125, p126, p127) -- Line: 361
    -- upvalues: LocalPlayer (copy), interference (copy), u1 (ref)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local Character = LocalPlayer.Character;
    local v128;

    if Character then
        v128 = Character:FindFirstChildOfClass("Humanoid");
    else
        v128 = Character;
    end;

    if not (Character and (v128 and (v128.Health > 0 and (not v128.Sit and v128:GetState() ~= Enum.HumanoidStateType.Seated)))) then
        Character = nil;
    end;

    if not (workspace_CurrentCamera and (Character and not (p125.Active or (interference(p126) or workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable)))) then
        return nil;
    end;

    local v129 = {
        Kind = p126,
        StartsAt = p127,
        Camera = workspace_CurrentCamera,
        Character = Character,
        PreviousFrame = workspace_CurrentCamera.CFrame,
        PreviousFocus = workspace_CurrentCamera.Focus,
        PreviousType = workspace_CurrentCamera.CameraType,
        PreviousSubject = workspace_CurrentCamera.CameraSubject,
        PreviousFov = workspace_CurrentCamera.FieldOfView,
        Hidden = {}
    };
    p125.Active = v129;

    if u1 then
        v129.ReleaseHud = u1:SuspendHud();
    end;

    workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;

    return v129;
end;

function u3.QueueArrival(p130, p131, p132) -- Line: 386
    p130.Arrival = {
        RoundId = p131,
        StartsAt = p132
    };
end;

function u3.BeginHandoff(p133, p134) -- Line: 390
    if p133.Active and p133.Active.Kind == "Arrival" then
        p133:Stop();
    end;

    p133.Arrival = nil;
    p133.PendingHandoff = p134;
end;

function u3.StartHandoff(u135, u136) -- Line: 396
    -- upvalues: getSceneFrames (copy), Presentation (copy), prepareActor (copy), followApproach (copy), hideParts (copy)
    local WinterDelivery2 = workspace:FindFirstChild("WinterDelivery");

    if WinterDelivery2 then
        WinterDelivery2 = WinterDelivery2:FindFirstChild("Houses");
    end;

    if WinterDelivery2 then
        WinterDelivery2 = WinterDelivery2:FindFirstChild(u136.Destination);
    end;

    local u137;

    if WinterDelivery2 then
        u137 = WinterDelivery2:FindFirstChild("FrontDoor", true);
    else
        u137 = WinterDelivery2;
    end;

    if not (u137 and u137:IsA("Model")) then
        return;
    end;

    local u138 = u135:Begin("Handoff", u136.StartsAt);

    if not u138 then
        return;
    end;

    local v157, v158 = xpcall(function() -- Line: 405
        -- upvalues: u138 (copy), getSceneFrames (ref), WinterDelivery2 (copy), u137 (copy), u136 (copy), Presentation (ref), u135 (copy), prepareActor (ref), followApproach (ref), hideParts (ref)
        local Folder = Instance.new("Folder");
        Folder.Name = "Local Gift Handoff";
        u138.Set = Folder;
        local v139, v140, v141, v142, v143 = getSceneFrames(WinterDelivery2, u137, u136.Position);
        u138.VisitorFrame = v139;
        u138.HostFrame = v140;
        u138.InsideFrame = v141;
        u138.View = v142;
        u138.DoorPlane = v143;
        local Character = u138.Character;
        local Archivable = Character.Archivable;
        Character.Archivable = true;
        local v144 = Character:Clone();
        Character.Archivable = Archivable;
        local v145 = v144 or Presentation.DefaultFriend:Clone();
        local PrefetchedFriend = u135.PrefetchedFriend;
        u135.PrefetchedFriend = nil;
        local v146 = PrefetchedFriend or Presentation.DefaultFriend:Clone();
        v146.Parent = Folder;
        v145.Parent = Folder;
        local v147 = prepareActor(v145);
        u138.Visitor = assert(v147, "Missing delivery actor");
        u138.Host = prepareActor(v146);

        if not u138.Host then
            v146:Destroy();
            local v148 = Presentation.DefaultFriend:Clone();
            v148.Parent = Folder;
            local v149 = prepareActor(v148);
            u138.Host = assert(v149, "Missing default delivery host");
        end;

        local v150 = u137:Clone();

        for _, descendant in v150:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.Anchored = true;
                descendant.CanCollide = false;
                descendant.CanQuery = false;
                descendant.CanTouch = false;
                descendant.LocalTransparencyModifier = 0;
            elseif descendant:IsA("LuaSourceContainer") or descendant:IsA("ProximityPrompt") then
                descendant:Destroy();
            end;
        end;

        v150.Parent = Folder;
        u138.Leaves = {};

        for _, child in v150:GetChildren() do
            local Attribute = child:GetAttribute("OpenYawDegrees");

            if child:IsA("Model") and type(Attribute) == "number" then
                local Leaves = u138.Leaves;
                local v151 = {
                    Model = child,
                    Closed = child:GetPivot(),
                    Yaw = math.rad(Attribute)
                };
                table.insert(Leaves, v151);
            end;
        end;

        if #u138.Leaves == 0 then
            local Leaves = u138.Leaves;
            local v152 = {
                Model = v150,
                Closed = u137:GetPivot()
            };
            local v153 = u137:GetAttribute("OpenYawDegrees") or -85;
            v152.Yaw = math.rad(v153);
            Leaves[1] = v152;
        end;

        local Right = u138.Visitor.Arms.Right;
        local math_clamp_ret = math.clamp((Right and Right.Reach or 2) * 0.72, 1.24, 2.26);
        local DoorPlane = u138.DoorPlane;
        local LookVector = DoorPlane.LookVector;
        local Y = u138.VisitorFrame.Position.Y;
        local v154 = u136.StartPosition or u138.Character:FindFirstChild("HumanoidRootPart").Position;
        u138.Start = Vector3.new(v154.X, Y, v154.Z);
        local math_max_ret = math.max(5.4, (u138.Start - DoorPlane.Position):Dot(LookVector));
        u138.CenterWalk = Vector3.new(DoorPlane.Position.X, Y, DoorPlane.Position.Z) + LookVector * math_max_ret;
        local v155 = Vector3.new(DoorPlane.Position.X, Y, DoorPlane.Position.Z) + LookVector * math_clamp_ret;
        u138.VisitorFrame = CFrame.lookAlong(v155, -LookVector);
        u138.FirstLeg = (u138.Start - u138.CenterWalk).Magnitude;
        u138.TravelDistance = u138.FirstLeg + (u138.CenterWalk - v155).Magnitude;
        u138.FloorRay = RaycastParams.new();
        u138.FloorRay.FilterDescendantsInstances = { u138.Character, u135.Visuals };
        u138.FloorRay.RespectCanCollide = true;
        u138.KnockRay = RaycastParams.new();
        u138.KnockRay.FilterType = Enum.RaycastFilterType.Include;
        u138.KnockRay.FilterDescendantsInstances = { u137 };
        u138.Gift = u135.MakeGift(u136, "Gift at the Door");
        u138.Gift:ScaleTo(u138.Gift:GetScale() * 0.58);
        u138.Gift.Parent = Folder;
        local BoundingBox, v156 = u138.Gift:GetBoundingBox();
        u138.GiftCenterOffset = u138.Gift:GetPivot():ToObjectSpace(BoundingBox);
        u138.GiftHalfWidth = v156.X * 0.5;
        followApproach(u138, 0);
        local Host = u138.Host;
        Host.Model:PivotTo(u138.InsideFrame + (Host.StandHeight + 0) * Vector3.new(0, 1, 0));
        local Visitor = u138.Visitor;
        local CFrame2 = Visitor.Root.CFrame;
        u138.Gift:PivotTo(CFrame.new(CFrame2.Position + CFrame2.LookVector * math.clamp((Visitor.Arms.Left and (Visitor.Arms.Left.Reach or 2) or 2) * 0.49, 0.7, 1.48) + CFrame2.RightVector * -0.37 + Vector3.new(0, 1, 0) * (Visitor.StandHeight * 0.21)) * u138.Visitor.Root.CFrame.Rotation * u138.GiftCenterOffset:Inverse());
        hideParts(u138, u138.Character);
        hideParts(u138, u137);
        Folder.Parent = u135.Visuals;
    end, debug.traceback);

    if not v157 then
        u135:Stop();
        warn("Winter handoff scene:", v158);
    end;
end;

function u3.StepHandoff(p159, p160, p161) -- Line: 486
    -- upvalues: followApproach (copy), gait (copy), reachFor (copy), u2 (copy)
    followApproach(p160, p161);
    local math_clamp_ret = math.clamp((p161 - 2.27) / 0.6699999999999999, 0, 1);
    local math_clamp_ret2 = math.clamp((p161 - 6.78) / 0.6499999999999995, 0, 1);
    local v162 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2) - math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);

    for _, v in p160.Leaves do
        v.Model:PivotTo(v.Closed * CFrame.Angles(0, v.Yaw * v162, 0));
    end;

    local math_clamp_ret3 = math.clamp((p161 - 2.76) / 0.79, 0, 1);
    local v163 = math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2);
    local math_clamp_ret4 = math.clamp((p161 - 5.94) / 0.8599999999999994, 0, 1);
    local v164 = math_clamp_ret4 * math_clamp_ret4 * (3 - math_clamp_ret4 * 2);
    local v165 = p160.InsideFrame:Lerp(p160.HostFrame, v163 - v164);
    local math_clamp_ret5 = math.clamp((p161 - 5.56) / 0.4400000000000004, 0, 1);
    local v166 = math_clamp_ret5 * math_clamp_ret5 * (3 - math_clamp_ret5 * 2);
    local v167 = v165 * CFrame.Angles(0, 3.141592653589793 * v166, 0);
    local v168 = gait(p160.Host, (p160.InsideFrame.Position - p160.HostFrame.Position).Magnitude * (v163 + v164), math.sin(3.141592653589793 * v163) + math.sin(3.141592653589793 * v164));
    local Host = p160.Host;
    Host.Model:PivotTo(v167 + (Host.StandHeight + v168) * Vector3.new(0, 1, 0));
    local CFrame2 = p160.Visitor.Root.CFrame;
    local CFrame3 = p160.Host.Root.CFrame;
    local math_clamp_ret6 = math.clamp((p161 - 4.1) / 0.6100000000000003, 0, 1);
    local v169 = math_clamp_ret6 * math_clamp_ret6 * (3 - math_clamp_ret6 * 2);
    local math_clamp_ret7 = math.clamp((p161 - 4.81) / 0.6400000000000006, 0, 1);
    local Visitor = p160.Visitor;
    local CFrame4 = Visitor.Root.CFrame;
    local v170 = CFrame4.Position + CFrame4.LookVector * math.clamp((Visitor.Arms.Left and (Visitor.Arms.Left.Reach or 2) or 2) * 0.49, 0.7, 1.48) + CFrame4.RightVector * (-0.37 * (1 - v169)) + Vector3.new(0, 1, 0) * (Visitor.StandHeight * 0.21);
    local Host2 = p160.Host;
    local CFrame5 = Host2.Root.CFrame;
    local v171 = CFrame5.Position + CFrame5.LookVector * math.clamp((Host2.Arms.Left and (Host2.Arms.Left.Reach or 2) or 2) * 0.49, 0.7, 1.48) + CFrame5.RightVector * 0 + Vector3.new(0, 1, 0) * (Host2.StandHeight * 0.21);
    local Visitor2 = p160.Visitor;
    local CFrame6 = Visitor2.Root.CFrame;
    local v172 = v170:Lerp((CFrame6.Position + CFrame6.LookVector * math.clamp((Visitor2.Arms.Left and (Visitor2.Arms.Left.Reach or 2) or 2) * 0.49, 0.7, 1.48) + CFrame6.RightVector * 0 + Vector3.new(0, 1, 0) * (Visitor2.StandHeight * 0.21)):Lerp(v171, 0.52) + Vector3.new(0, 0.18, 0), v169):Lerp(v171, math_clamp_ret7 * math_clamp_ret7 * (3 - math_clamp_ret7 * 2));
    local v173 = v172 - CFrame2.Position;
    local Vector3_new_ret = Vector3.new(v173.X, 0, v173.Z);

    if Vector3_new_ret.Magnitude < 0.1 then
        Vector3_new_ret = CFrame2.LookVector;
    end;

    local v174 = CFrame.lookAlong(v172, Vector3_new_ret) * CFrame.Angles(0, 3.141592653589793 * v166, 0);
    p160.Gift:PivotTo(v174 * p160.GiftCenterOffset:Inverse());
    local math_clamp_ret8 = math.clamp((p161 - 5) / 0.46999999999999975, 0, 1);
    local v175 = 1 - math_clamp_ret8 * math_clamp_ret8 * (3 - math_clamp_ret8 * 2);
    local Visitor3 = p160.Visitor;
    reachFor(Visitor3, "Left", v172 + Visitor3.Root.CFrame.RightVector * p160.GiftHalfWidth * -1 - Vector3.new(0, 0.12, 0), v175);
    local math_clamp_ret9 = math.clamp((p161 - 1.16) / 0.3800000000000001, 0, 1);
    local math_clamp_ret10 = math.clamp((p161 - 2.02) / 0.33000000000000007, 0, 1);
    local v176 = math_clamp_ret9 * math_clamp_ret9 * (3 - math_clamp_ret9 * 2) - math_clamp_ret10 * math_clamp_ret10 * (3 - math_clamp_ret10 * 2);

    if v176 > 0 then
        local v177 = 0;

        for _, v in u2 do
            local v178 = 1 - math.abs((p161 - 1.62 - v) / 0.069);
            local v179 = math.max(0, v178) ^ 2;
            v177 = math.max(v177, v179);
        end;

        local RightVector = CFrame2.RightVector;
        local LookVector = p160.DoorPlane.LookVector;
        local v180 = p160.Visitor.Arms.Right and p160.Visitor.Arms.Right.Shoulder;
        local v181;

        if v180 then
            v181 = (v180.Motor.Part0.CFrame * v180.Rest).Position.Y;
        else
            v181 = CFrame2.Position.Y + 1;
        end;

        local v182 = Vector3.new(p160.DoorPlane.X, v181 + 0.06, p160.DoorPlane.Z) + RightVector * 0.8;
        local v183 = workspace:Raycast(v182 + LookVector * 3, -LookVector * 5, p160.KnockRay);

        if v183 then
            v182 = v183.Position;
        end;

        reachFor(p160.Visitor, "Right", v182 + LookVector * ((1 - v177) * 0.53 + 0.048), v176);
    else
        local math_clamp_ret11 = math.clamp((p161 - 0.78) / 0.3899999999999999, 0, 1);
        local math_clamp_ret12 = math.clamp((p161 - 4.05) / 0.5899999999999999, 0, 1);
        local Visitor4 = p160.Visitor;
        local v184 = math.min(1, 1 - math_clamp_ret11 * math_clamp_ret11 * (3 - math_clamp_ret11 * 2) + math_clamp_ret12 * math_clamp_ret12 * (3 - math_clamp_ret12 * 2)) * v175;
        reachFor(Visitor4, "Right", v172 + Visitor4.Root.CFrame.RightVector * p160.GiftHalfWidth * 1 - Vector3.new(0, 0.12, 0), v184);
    end;

    if not p160.KnockPlayed and p161 >= 1.62 then
        p160.KnockPlayed = true;

        if p161 - 1.62 < 0.18 then
            p159.PlaySound("DoorKnock");
        end;
    end;

    local math_clamp_ret11 = math.clamp((p161 - 4.49) / 0.5599999999999996, 0, 1);
    local v185 = math_clamp_ret11 * math_clamp_ret11 * (3 - math_clamp_ret11 * 2);
    local math_clamp_ret12 = math.clamp((p161 - 3.43) / 0.27, 0, 1);
    local math_clamp_ret13 = math.clamp((p161 - 4.18) / 0.35000000000000053, 0, 1);
    local v186 = math_clamp_ret12 * math_clamp_ret12 * (3 - math_clamp_ret12 * 2) - math_clamp_ret13 * math_clamp_ret13 * (3 - math_clamp_ret13 * 2);
    local Host3 = p160.Host;
    reachFor(Host3, "Left", v172 + Host3.Root.CFrame.RightVector * p160.GiftHalfWidth * -1 - Vector3.new(0, 0.12, 0), v185);

    if v186 > 0 then
        local v187 = math.sin(p161 * 22) * 0.21 + 1.62;
        local v188 = math.sin(p161 * 22) * 0.11 + 1.42;
        local v189 = CFrame3:PointToWorldSpace((Vector3.new(v187, v188, -0.55)));
        reachFor(p160.Host, "Right", v189, v186);
    else
        local Host4 = p160.Host;
        reachFor(Host4, "Right", v172 + Host4.Root.CFrame.RightVector * p160.GiftHalfWidth * 1 - Vector3.new(0, 0.12, 0), v185);
    end;

    local math_clamp_ret14 = math.clamp((p161 - 0) / 1.38, 0, 1);
    local v190 = 1 - math_clamp_ret14 * math_clamp_ret14 * (3 - math_clamp_ret14 * 2);
    local v191 = p160.DoorPlane.Position:Lerp(CFrame2.Position, 0.46);
    local Vector3_new_ret2 = Vector3.new(v191.X, p160.DoorPlane.Y + 2.55, v191.Z);
    local Position = p160.View.Position;
    local RightVector = p160.View.RightVector;
    local math_clamp_ret15 = math.clamp((p161 - 0) / 6, 0, 1);
    local v192 = Position + RightVector * (0.55 * (math_clamp_ret15 * math_clamp_ret15 * (3 - math_clamp_ret15 * 2))) + p160.DoorPlane.LookVector * math.min(5.5, p160.TravelDistance * 0.38) * v190;
    p160.Camera.CFrame = CFrame.lookAt(v192, Vector3_new_ret2);
    p160.Camera.Focus = CFrame.new(Vector3_new_ret2);
    p160.Camera.FieldOfView = 52 + 6 * v190;
end;

function u3.Step(u193, p194, p195, p196) -- Line: 563
    -- upvalues: WinterDeliveryCinema (copy), ArrivalTitle (copy), TweenService (copy), TweenInfo_new_ret (copy), ContextActionService (copy), LocalPlayer (copy), interference (copy), Config (copy)
    local PendingHandoff = u193.PendingHandoff;

    if PendingHandoff and PendingHandoff.StartsAt <= p194 then
        u193.PendingHandoff = nil;
        u193:StartHandoff(PendingHandoff);
    end;

    local Arrival = u193.Arrival;

    if Arrival and Arrival.StartsAt <= p194 then
        u193.Arrival = nil;
        local v197 = p195 == Arrival.RoundId and (p196 and p194 - Arrival.StartsAt < 1) and u193:Begin("Arrival", Arrival.StartsAt);

        if v197 then
            v197.RoundId = p195;
            WinterDeliveryCinema.Enabled = true;
            ArrivalTitle.UIScale.Scale = 0.84;
            v197.TitleAnimation = TweenService:Create(ArrivalTitle.UIScale, TweenInfo_new_ret, {
                Scale = 1
            });
            v197.TitleAnimation:Play();
            ContextActionService:BindActionAtPriority("WinterSkipSantaArrival", function(p198, p199) -- Line: 580
                -- upvalues: u193 (copy)
                if p199 == Enum.UserInputState.Begin then
                    u193:Stop();
                end;

                return Enum.ContextActionResult.Sink;
            end, false, Enum.ContextActionPriority.High.Value, Enum.KeyCode.ButtonB);
        end;
    end;

    local Active = u193.Active;

    if not Active then
        return;
    end;

    if workspace.CurrentCamera == Active.Camera and Active.Camera.CameraType == Enum.CameraType.Scriptable then
        local Character = LocalPlayer.Character;
        local v200;

        if Character then
            v200 = Character:FindFirstChildOfClass("Humanoid");
        else
            v200 = Character;
        end;

        if not (Character and (v200 and (v200.Health > 0 and (not v200.Sit and v200:GetState() ~= Enum.HumanoidStateType.Seated)))) then
            Character = nil;
        end;

        if Character == Active.Character and not interference(Active.Kind) then
            local v201 = p194 - Active.StartsAt;

            if Active.Kind == "Arrival" then
                if Config.ArrivalSceneSeconds <= v201 or (p195 ~= Active.RoundId or not p196) then
                    u193:Stop();

                    return;
                end;

                local v202 = p196:PointToWorldSpace(Vector3.new(0, -6.5, -10));
                local math_clamp_ret = math.clamp((v201 - 0) / (Config.ArrivalSceneSeconds - 0), 0, 1);
                local v203 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
                local v204 = p196:PointToWorldSpace((Vector3.new(55 - 8 * v203, 12 + 4 * v203, -22 + 15 * v203)));
                local RaycastParams_new_ret = RaycastParams.new();
                RaycastParams_new_ret.FilterDescendantsInstances = { u193.Visuals, Active.Character };
                RaycastParams_new_ret.RespectCanCollide = true;
                local v205 = workspace:Raycast(v202, v204 - v202, RaycastParams_new_ret);

                if v205 then
                    v204 = v202:Lerp(v205.Position, 0.87);
                end;

                if (v204 - v202).Magnitude > 0.2 then
                    Active.Camera.CFrame = CFrame.lookAt(v204, v202);
                end;

                Active.Camera.Focus = CFrame.new(v202);
                Active.Camera.FieldOfView = 56;
            else
                if Config.HandoffSceneSeconds <= v201 then
                    u193:Stop();

                    return;
                end;

                u193:StepHandoff(Active, v201);
            end;

            Active.WrittenFrame = Active.Camera.CFrame;

            return;
        end;
    end;

    u193:Stop();
end;

function u3.IsPlaying(p206) -- Line: 623
    return p206.Active ~= nil;
end;

return u3;