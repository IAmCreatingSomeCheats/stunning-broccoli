-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local VRService = game:GetService("VRService");
local u1 = {};
local u2 = {
    Enum.KeyCode.Left,
    Enum.KeyCode.Right,
    Enum.KeyCode.I,
    Enum.KeyCode.O
};
u1.ReleaseTime = 0.2;

local function smoothStep(p3: number) -- Line: 29
    return p3 * p3 * (3 - p3 * 2);
end;

local function groundFrame(p4: vector, p5: vector) -- Line: 33
    local v6 = p4 - p5 * p4:Dot(p5);

    if v6.Magnitude < 0.001 then
        v6 = Vector3.new(0, 0, 1) - p5 * p5.Z;
    end;

    if v6.Magnitude < 0.001 then
        v6 = Vector3.new(1, 0, 0) - p5 * p5.X;
    end;

    return CFrame.lookAlong(Vector3.new(0, 0, 0), v6, p5);
end;

local function dieRotation(p7, p8: number, p9: number, p10: number) -- Line: 44
    return p7 * CFrame.Angles(0, p8, 0) * CFrame.Angles(p9, 0, p10);
end;

local function dieClearance(p11, p12: vector, p13: number) -- Line: 48
    local v14 = p12:Dot(p11.RightVector);
    local math_abs_ret = math.abs(v14);
    local v15 = p12:Dot(p11.UpVector);
    local math_abs_ret2 = math.abs(v15);
    local v16 = p12:Dot(p11.LookVector);
    local math_abs_ret3 = math.abs(v16);

    return p13 * math.max((math_abs_ret + math_abs_ret2 + math_abs_ret3) * 0.627 + 0.295, math_abs_ret, math_abs_ret2, math_abs_ret3);
end;

function u1.pose(p17: vector, p18: vector, p19: vector, p20: number, p21: number, p22: number, p23: vector?) -- Line: 57
    -- upvalues: dieClearance (copy)
    local v24 = p23 or Vector3.new(0, 1, 0);
    local v25 = p19 - v24 * p19:Dot(v24);

    if v25.Magnitude < 0.001 then
        v25 = Vector3.new(0, 0, 1) - v24 * v24.Z;
    end;

    if v25.Magnitude < 0.001 then
        v25 = Vector3.new(1, 0, 0) - v24 * v24.X;
    end;

    local CFrame_lookAlong_ret = CFrame.lookAlong(Vector3.new(0, 0, 0), v25, v24);
    local math_max_ret = math.max(0.1, (p21 - 0.2) * 0.51);
    local math_min_ret = math.min(0.41, math_max_ret);
    local v26 = math_min_ret + 0.2;

    if p20 <= v26 then
        local math_clamp_ret = math.clamp((p20 - 0.2) / math_min_ret, 0, 1);
        local v27 = math_clamp_ret * 4 * (1 - math_clamp_ret) * math.min(1.05, 0.25 + (p18 - p17).Magnitude * 0.11);
        local math_lerp_ret = math.lerp(-0.15, 2.5132741228718345, math_clamp_ret);
        local math_lerp_ret2 = math.lerp(0.16, 5.689773361501514, math_clamp_ret);
        local math_lerp_ret3 = math.lerp(-0.12, -0.3490658503988659, math_clamp_ret);
        local v28 = CFrame_lookAlong_ret * CFrame.Angles(0, math_lerp_ret, 0) * CFrame.Angles(math_lerp_ret2, 0, math_lerp_ret3);

        return v28 + (p17:Lerp(p18 + v24 * dieClearance(v28, v24, p22), math_clamp_ret) + v24 * v27);
    end;

    local v29 = p20 - v26;
    local math_max_ret2 = math.max(0.01, p21 - v26);
    local v30 = 1 - math.clamp(v29 / math_max_ret2, 0, 1);
    local v31 = 2.5132741228718345 + 6.283185307179586 * math.min(6, math_max_ret2 * 0.94 + 0.55) * (1 - v30 ^ 2);
    local v32 = v30 ^ 1.65;
    local v33 = (math.cos(v29 * 11) * -0.5934119456780721 + math.sin(v29 * 25) * 0.08) * v32;
    local v34 = (math.cos(v29 * 17) * -0.3490658503988659 + math.sin(v29 * 20) * 0.09) * v32;
    local v35 = CFrame_lookAlong_ret * CFrame.Angles(0, v31, 0) * CFrame.Angles(v33, 0, v34);
    local v36 = v29 / math.min(0.32, math_max_ret2 * 0.62);
    local math_clamp_ret = math.clamp(v36, 0, 1);
    local math_clamp_ret2 = math.clamp(math_clamp_ret / 0.62, 0, 1);
    local math_clamp_ret3 = math.clamp((math_clamp_ret - 0.62) / 0.38, 0, 1);

    return v35 + p18 + v24 * (dieClearance(v35, v24, p22) + (math_clamp_ret2 * 0.32 * (1 - math_clamp_ret2) + math_clamp_ret3 * 0.11 * (1 - math_clamp_ret3)) * 4);
end;

local u37 = { {
        time = 0,
        shoulder = Vector3.new(0, 0, 0),
        elbow = Vector3.new(0, 0, 0),
        wrist = Vector3.new(0, 0, 0)
    }, {
        time = 0.105,
        shoulder = Vector3.new(-37, -8, 21),
        elbow = Vector3.new(72, 0, 0),
        wrist = Vector3.new(-14, 0, 0)
    }, {
        time = 0.2,
        shoulder = Vector3.new(84, 0, 9),
        elbow = Vector3.new(8, 0, 0),
        wrist = Vector3.new(22, 0, 0)
    }, {
        time = 0.305,
        shoulder = Vector3.new(49, 8, 8),
        elbow = Vector3.new(23, 0, 0),
        wrist = Vector3.new(29, 0, 0)
    }, {
        time = 0.57,
        shoulder = Vector3.new(0, 0, 0),
        elbow = Vector3.new(0, 0, 0),
        wrist = Vector3.new(0, 0, 0)
    } };
local u38 = {};
local u39 = nil;
local u40 = nil;

local function findJoint(p41: userdata, p42: string, p43: string) -- Line: 138
    local v44 = p41:FindFirstChild(p43);

    if not (v44 and v44:IsA("BasePart")) then
        return nil;
    end;

    local v45 = p42 .. "RigAttachment";
    local v46 = nil;

    for _, descendant in p41:GetDescendants() do
        if descendant:IsA("AnimationConstraint") then
            local Attachment1 = descendant.Attachment1;

            if descendant.Enabled and (descendant.IsKinematic and (Attachment1 and (Attachment1.Parent == v44 and (descendant.Name == p42 or Attachment1.Name == v45)))) then
                return {
                    joint = descendant
                };
            end;
        elseif descendant:IsA("Motor6D") and (descendant.Name == p42 and descendant.Part1 == v44) then
            v46 = descendant;
        end;
    end;

    return v46 and {
        joint = v46
    } or nil;
end;

local function clearJoint(p47: table?) -- Line: 159
    if not p47 then
        return;
    end;

    if p47.base and (p47.joint.Parent and p47.joint.Transform == p47.applied) then
        p47.joint.Transform = p47.base;
    end;

    p47.base = nil;
    p47.applied = nil;
end;

local function clearThrow(p48: table) -- Line: 170
    local shoulder = p48.shoulder;

    if shoulder then
        if shoulder.base and (shoulder.joint.Parent and shoulder.joint.Transform == shoulder.applied) then
            shoulder.joint.Transform = shoulder.base;
        end;

        shoulder.base = nil;
        shoulder.applied = nil;
    end;

    local elbow = p48.elbow;

    if elbow then
        if elbow.base and (elbow.joint.Parent and elbow.joint.Transform == elbow.applied) then
            elbow.joint.Transform = elbow.base;
        end;

        elbow.base = nil;
        elbow.applied = nil;
    end;

    local wrist = p48.wrist;

    if not wrist then
        return;
    end;

    if wrist.base and (wrist.joint.Parent and wrist.joint.Transform == wrist.applied) then
        wrist.joint.Transform = wrist.base;
    end;

    wrist.base = nil;
    wrist.applied = nil;
end;

local function poseJoint(p49: table?, p50: vector) -- Line: 176
    if not (p49 and p49.joint.Parent) then
        return;
    end;

    local joint = p49.joint;
    local v51;

    if joint:IsA("AnimationConstraint") then
        local Attachment1 = joint.Attachment1;

        if not (joint.Enabled and (joint.IsKinematic and (joint.Attachment0 and Attachment1))) then
            return;
        end;

        v51 = Attachment1.CFrame.Rotation;
    else
        if not (joint.Part0 and joint.Part1) then
            return;
        end;

        v51 = joint.C1.Rotation;
    end;

    local Transform = joint.Transform;
    local CFrame_Angles_ret = CFrame.Angles(math.rad(p50.X), math.rad(p50.Y), (math.rad(p50.Z)));
    joint.Transform = Transform * v51:Inverse() * CFrame_Angles_ret * v51;
    p49.base = Transform;
    p49.applied = joint.Transform;
end;

local function updateThrows() -- Line: 201
    -- upvalues: u37 (copy), u38 (copy), poseJoint (copy), u39 (ref), u40 (ref)
    local ServerTimeNow = workspace:GetServerTimeNow();
    local v52 = u37[#u37];

    for i, v in u38 do
        local v53 = ServerTimeNow - v.startTime;

        if v52.time <= v53 or (not i.Parent or v.humanoid.Health <= 0) then
            local shoulder = v.shoulder;

            if shoulder then
                if shoulder.base and (shoulder.joint.Parent and shoulder.joint.Transform == shoulder.applied) then
                    shoulder.joint.Transform = shoulder.base;
                end;

                shoulder.base = nil;
                shoulder.applied = nil;
            end;

            local elbow = v.elbow;

            if elbow then
                if elbow.base and (elbow.joint.Parent and elbow.joint.Transform == elbow.applied) then
                    elbow.joint.Transform = elbow.base;
                end;

                elbow.base = nil;
                elbow.applied = nil;
            end;

            local wrist = v.wrist;

            if wrist then
                if wrist.base and (wrist.joint.Parent and wrist.joint.Transform == wrist.applied) then
                    wrist.joint.Transform = wrist.base;
                end;

                wrist.base = nil;
                wrist.applied = nil;
            end;

            u38[i] = nil;
        elseif v53 >= 0 then
            local v54 = v;

            for i2 = 2, #u37 do
                local v55 = u37[i2];

                if v53 <= v55.time then
                    local v56 = u37[i2 - 1];
                    local v57 = (v53 - v56.time) / (v55.time - v56.time);
                    local v58 = v57 * v57 * (3 - v57 * 2);
                    poseJoint(v54.shoulder, v56.shoulder:Lerp(v55.shoulder, v58));
                    poseJoint(v54.elbow, v56.elbow:Lerp(v55.elbow, v58));
                    poseJoint(v54.wrist, v56.wrist:Lerp(v55.wrist, v58));
                    break;
                end;

                local _ = i2;
            end;
        end;
    end;

    if next(u38) == nil then
        if u39 then
            u39:Disconnect();
        end;

        if u40 then
            u40:Disconnect();
        end;

        u39 = nil;
        u40 = nil;
    end;
end;

function u1.beginThrow(p59: userdata, p60: number) -- Line: 231
    -- upvalues: findJoint (copy), u38 (copy), u40 (ref), u39 (ref), RunService (copy), updateThrows (copy)
    local v61 = p59:FindFirstChildOfClass("Humanoid");

    if not v61 or v61.Health <= 0 then
        return;
    end;

    local v62 = v61.RigType == Enum.HumanoidRigType.R15;
    local v63;

    if v62 then
        v63 = findJoint(p59, "RightShoulder", "RightUpperArm");
    else
        v63 = findJoint(p59, "Right Shoulder", "Right Arm");
    end;

    if not v63 then
        return;
    end;

    local v64 = u38[p59];

    if v64 then
        local shoulder = v64.shoulder;

        if shoulder then
            if shoulder.base and (shoulder.joint.Parent and shoulder.joint.Transform == shoulder.applied) then
                shoulder.joint.Transform = shoulder.base;
            end;

            shoulder.base = nil;
            shoulder.applied = nil;
        end;

        local elbow = v64.elbow;

        if elbow then
            if elbow.base and (elbow.joint.Parent and elbow.joint.Transform == elbow.applied) then
                elbow.joint.Transform = elbow.base;
            end;

            elbow.base = nil;
            elbow.applied = nil;
        end;

        local wrist = v64.wrist;

        if wrist then
            if wrist.base and (wrist.joint.Parent and wrist.joint.Transform == wrist.applied) then
                wrist.joint.Transform = wrist.base;
            end;

            wrist.base = nil;
            wrist.applied = nil;
        end;
    end;

    local v65 = {
        startTime = p60,
        humanoid = v61,
        shoulder = v63
    };
    local v66;

    if v62 then
        v66 = findJoint(p59, "RightElbow", "RightLowerArm");
    else
        v66 = nil;
    end;

    v65.elbow = v66;
    local v67;

    if v62 then
        v67 = findJoint(p59, "RightWrist", "RightHand");
    else
        v67 = nil;
    end;

    v65.wrist = v67;
    u38[p59] = v65;

    if not u40 then
        u39 = RunService.PreAnimation:Connect(function() -- Line: 255
            -- upvalues: u38 (ref)
            for _, v in u38 do
                local shoulder = v.shoulder;

                if shoulder then
                    if shoulder.base and (shoulder.joint.Parent and shoulder.joint.Transform == shoulder.applied) then
                        shoulder.joint.Transform = shoulder.base;
                    end;

                    shoulder.base = nil;
                    shoulder.applied = nil;
                end;

                local elbow = v.elbow;

                if elbow then
                    if elbow.base and (elbow.joint.Parent and elbow.joint.Transform == elbow.applied) then
                        elbow.joint.Transform = elbow.base;
                    end;

                    elbow.base = nil;
                    elbow.applied = nil;
                end;

                local wrist = v.wrist;

                if wrist then
                    if wrist.base and (wrist.joint.Parent and wrist.joint.Transform == wrist.applied) then
                        wrist.joint.Transform = wrist.base;
                    end;

                    wrist.base = nil;
                    wrist.applied = nil;
                end;
            end;
        end);
        u40 = RunService.PreSimulation:Connect(updateThrows);
    end;
end;

local u68 = nil;

function u1.stopCamera() -- Line: 266
    -- upvalues: u68 (ref)
    local v69 = u68;
    u68 = nil;

    if v69 then
        v69();
    end;
end;

local function isThumbstickTurning(p70: userdata) -- Line: 274
    local v71;

    if p70.KeyCode == Enum.KeyCode.Thumbstick2 then
        v71 = math.abs(p70.Position.X) > 0.1 and true or math.abs(p70.Position.Y) > 0.1;
    else
        v71 = false;
    end;

    return v71;
end;

local function isCameraInput(p72: userdata, p73: boolean) -- Line: 279
    -- upvalues: u2 (copy), UserInputService (copy)
    local v74;

    if p72.KeyCode == Enum.KeyCode.Thumbstick2 then
        v74 = math.abs(p72.Position.X) > 0.1 and true or math.abs(p72.Position.Y) > 0.1;
    else
        v74 = false;
    end;

    if v74 or p72.KeyCode == Enum.KeyCode.ButtonR3 then
        return true;
    end;

    if table.find(u2, p72.KeyCode) then
        return UserInputService:GetFocusedTextBox() == nil;
    end;

    local UserInputType = p72.UserInputType;

    if UserInputType == Enum.UserInputType.MouseMovement then
        local v75;

        if p72.Delta.Magnitude > 0 then
            v75 = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) or UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter;
        else
            v75 = false;
        end;

        return v75;
    end;

    return not p73 and (UserInputType == Enum.UserInputType.Touch and p72.Delta.Magnitude > 1 and true or UserInputType == Enum.UserInputType.MouseWheel);
end;

local function getStockCameraInput(p76: userdata) -- Line: 299
    local PlayerScripts = p76:FindFirstChild("PlayerScripts");

    if PlayerScripts then
        PlayerScripts = PlayerScripts:FindFirstChild("PlayerModule");
    end;

    if PlayerScripts then
        PlayerScripts = PlayerScripts:FindFirstChild("CameraModule");
    end;

    if PlayerScripts then
        PlayerScripts = PlayerScripts:FindFirstChild("CameraInput");
    end;

    if PlayerScripts and PlayerScripts:IsA("ModuleScript") then
        local success, result = pcall(require, PlayerScripts);

        if success and (type(result) == "table" and (not table.isfrozen(result) and type(result.getRotation) == "function")) then
            return result;
        end;
    end;

    return nil;
end;

function u1.beginCamera(p77: vector, u78: number) -- Line: 313
    -- upvalues: u1 (copy), Players (copy), VRService (copy), UserInputService (copy), u2 (copy), getStockCameraInput (copy), u68 (ref), RunService (copy), isCameraInput (copy)
    u1.stopCamera();
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local LocalPlayer = Players.LocalPlayer;
    local u79;

    if LocalPlayer then
        u79 = LocalPlayer.Character;
    else
        u79 = LocalPlayer;
    end;

    local u80;

    if workspace_CurrentCamera then
        u80 = workspace_CurrentCamera.CameraSubject;
    else
        u80 = workspace_CurrentCamera;
    end;

    if not (workspace_CurrentCamera and (LocalPlayer and (u79 and (u80 and (u80:IsDescendantOf(u79) and (workspace_CurrentCamera.CameraType == Enum.CameraType.Custom and (LocalPlayer.CameraMode ~= Enum.CameraMode.LockFirstPerson and not VRService.VREnabled))))))) then
        return;
    end;

    if not UserInputService:GetFocusedTextBox() then
        for _, v in u2 do
            if UserInputService:IsKeyDown(v) then
                return;
            end;
        end;
    end;

    for _, v in UserInputService:GetConnectedGamepads() do
        for _, v2 in UserInputService:GetGamepadState(v) do
            local v81;

            if v2.KeyCode == Enum.KeyCode.Thumbstick2 then
                v81 = math.abs(v2.Position.X) > 0.1 and true or math.abs(v2.Position.Y) > 0.1;
            else
                v81 = false;
            end;

            if v81 then
                return;
            end;
        end;
    end;

    local Vector3_new_ret = Vector3.new(p77.X, 0, p77.Z);

    if Vector3_new_ret.Magnitude < 0.001 then
        return;
    end;

    local u82 = getStockCameraInput(LocalPlayer);
    local u83 = nil;
    local u84 = false;
    local u85 = 0;
    local u86 = false;
    local Value = Enum.RenderPriority.Camera.Value;
    local u87 = {};

    u68 = function() -- Line: 350
        -- upvalues: RunService (ref), u83 (ref), u87 (copy)
        RunService:UnbindFromRenderStep("RollDiceCameraOrbit");

        if u83 then
            u83();
            RunService:UnbindFromRenderStep("RollDiceCameraHandoff");
        end;

        for _, v in u87 do
            v:Disconnect();
        end;
    end;

    local function onInput(p88: userdata, p89: boolean) -- Line: 360
        -- upvalues: isCameraInput (ref), u1 (ref)
        if isCameraInput(p88, p89) then
            u1.stopCamera();
        end;
    end;

    table.insert(u87, UserInputService.InputBegan:Connect(onInput));
    table.insert(u87, UserInputService.InputChanged:Connect(onInput));
    table.insert(u87, UserInputService.PointerAction:Connect(function(p90, p91, p92, p93) -- Line: 367
        -- upvalues: u1 (ref)
        if not (p93 or p90 == 0 and (p91.Magnitude <= 0 and p92 == 0)) then
            u1.stopCamera();
        end;
    end));
    local u94 = nil;
    local u95 = 0;
    local u96 = 0;
    local u97 = 0;
    RunService:BindToRenderStep("RollDiceCameraOrbit", Value - 1, function(p98) -- Line: 377
        -- upvalues: workspace_CurrentCamera (copy), u80 (copy), LocalPlayer (copy), u79 (copy), u1 (ref), u78 (copy), u94 (ref), Vector3_new_ret (copy), u96 (ref), u82 (copy), u85 (ref), u83 (ref), u84 (ref), RunService (ref), Value (copy), u86 (ref), u95 (ref), u97 (ref)
        if workspace.CurrentCamera ~= workspace_CurrentCamera or (workspace_CurrentCamera.CameraType ~= Enum.CameraType.Custom or (workspace_CurrentCamera.CameraSubject ~= u80 or LocalPlayer.Character ~= u79)) then
            u1.stopCamera();

            return;
        end;

        local v99 = workspace:GetServerTimeNow() - u78;

        if v99 <= 0 then
            return;
        end;

        local CFrame2 = workspace_CurrentCamera.CFrame;
        local Position = workspace_CurrentCamera.Focus.Position;

        if (CFrame2.Position - Position).Magnitude < 1 then
            u1.stopCamera();

            return;
        end;

        if not u94 then
            local LookVector = CFrame2.LookVector;
            local Vector3_new_ret2 = Vector3.new(LookVector.X, 0, LookVector.Z);
            local Y = Vector3_new_ret2:Cross(Vector3_new_ret).Y;
            local v100 = Vector3_new_ret2:Dot(Vector3_new_ret);
            local math_atan2_ret = math.atan2(Y, v100);

            if math.abs(math_atan2_ret) <= 1.5707963267948966 then
                u1.stopCamera();

                return;
            end;

            u94 = math_atan2_ret;
            local v101 = math.abs(math_atan2_ret) / 4.363323129985824;
            u96 = math.max(0.45, v101);

            if u82 then
                local getRotation = u82.getRotation;

                local function readRotation(...) -- Line: 407
                    -- upvalues: getRotation (copy), u1 (ref), u85 (ref)
                    local v102 = getRotation(...);

                    if v102.Magnitude <= 0 then
                        return Vector2.new(-u85, 0);
                    end;

                    u1.stopCamera();

                    return v102;
                end;

                u82.getRotation = readRotation;

                u83 = function() -- Line: 416
                    -- upvalues: u82 (ref), readRotation (copy), getRotation (copy)
                    if u82.getRotation == readRotation then
                        u82.getRotation = getRotation;
                    end;
                end;

                u84 = true;
                RunService:BindToRenderStep("RollDiceCameraHandoff", Value + 1, function() -- Line: 422
                    -- upvalues: u86 (ref), u1 (ref)
                    if u86 then
                        u1.stopCamera();
                    end;
                end);
            end;
        end;

        u95 = u95 + math.min(p98, v99, 0.05);
        local math_min_ret = math.min(u95 / u96, 1);
        local v103 = math_min_ret * math_min_ret * (3 - math_min_ret * 2);
        u85 = u94 * (v103 - u97);
        u97 = v103;
        u86 = u96 <= u95;

        if not u84 then
            local CFrame_Angles_ret = CFrame.Angles(0, u85, 0);
            workspace_CurrentCamera.CFrame = CFrame.new(Position) * CFrame_Angles_ret * (CFrame2 - Position);

            if u86 then
                u1.stopCamera();
            end;
        end;
    end);
end;

return u1;