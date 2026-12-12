-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
game:GetService("ReplicatedStorage");
local LocalPlayer = game.Players.LocalPlayer;
local u1 = 0;
local v2 = script:IsA("LocalScript") == false;
local u3 = {};
local u4 = {};
local u5 = nil;

local function u13(u6, u7) -- Line: 28
    -- upvalues: u1 (ref), u5 (ref)
    if u7.Module:GetAttribute("Enabled") then
        local v8 = u7.EntityList[u6];

        if v8 then
            warn(u7.ClassName .. " client entity for [" .. u6:GetFullName() .. "] already exists (" .. v8.ID .. ")");

            return v8;
        end;

        u1 = u1 + 1;
        local u9 = u7.new();
        u9.ID = u1;
        u7.EntityList[u6] = u9;

        function u9.Deactivate(p10) -- Line: 45
            -- upvalues: u5 (ref), u6 (copy), u7 (copy)
            u5(u6, u7);
        end;

        u9.Thread = task.spawn(function() -- Line: 49
            -- upvalues: u7 (copy), u9 (copy), u6 (copy)
            local v11 = u7;
            v11.EntityLoadingCount = v11.EntityLoadingCount + 1;
            u9.Loading = true;
            u9:Initiate(u6);
            u9.Loading = false;
            local v12 = u7;
            v12.EntityLoadingCount = v12.EntityLoadingCount - 1;
        end);
    end;
end;

u5 = function(p14, p15) -- Line: 59
    local v16 = p15.EntityList[p14];

    if v16 then
        p15.EntityList[p14] = nil;
        v16.Destroyed = true;

        if coroutine.status(v16.Thread) ~= "dead" then
            task.cancel(v16.Thread);
            v16.Loading = false;
            p15.EntityLoadingCount = p15.EntityLoadingCount - 1;
        end;

        v16:Destroy();
    end;
end;

for _, descendant in script:GetDescendants() do
    if descendant:IsA("ModuleScript") then
        task.spawn(function() -- Line: 82
            -- upvalues: descendant (copy), LocalPlayer (copy), u4 (copy), CollectionService (copy), u13 (ref), u5 (ref), u3 (copy)
            local Name = descendant.Name;

            if descendant:GetAttribute("Require_UserId") then
                Name = Name .. "_" .. LocalPlayer.UserId;
            end;

            local u17 = require(descendant);
            u17.Module = descendant;
            u17.ClassName = Name;
            u17.Destroyed = false;
            u17.EntityList = {};
            u17.EntityCount = 0;
            u17.EntityLoadingCount = 0;
            local InstanceAddedSignal = CollectionService:GetInstanceAddedSignal(Name);
            table.insert(u4, InstanceAddedSignal:Connect(function(p18) -- Line: 106
                -- upvalues: u13 (ref), u17 (copy)
                u13(p18, u17);
            end));
            local InstanceRemovedSignal = CollectionService:GetInstanceRemovedSignal(Name);
            table.insert(u4, InstanceRemovedSignal:Connect(function(p19) -- Line: 110
                -- upvalues: u5 (ref), u17 (copy)
                u5(p19, u17);
            end));

            if descendant:GetAttribute("Asynchronous") then
                for _, v in CollectionService:GetTagged(Name) do
                    u13(v, u17);
                end;
            else
                for _, v in CollectionService:GetTagged(Name) do
                    task.spawn(u13, v, u17);
                end;
            end;

            local AttributeChangedSignal = descendant:GetAttributeChangedSignal("Enabled");
            table.insert(u4, AttributeChangedSignal:Connect(function() -- Line: 124
                -- upvalues: descendant (ref), CollectionService (ref), Name (ref), u13 (ref), u17 (copy), u5 (ref)
                if descendant:GetAttribute("Enabled") then
                    for _, v in CollectionService:GetTagged(Name) do
                        task.spawn(u13, v, u17);
                    end;

                    return;
                end;

                for _, v in CollectionService:GetTagged(Name) do
                    task.spawn(u5, v, u17);
                end;
            end));
            u3[Name] = u17;
        end);
    end;
end;

if v2 then
    table.insert(u4, script.Parent.Events.Deactivate.Event:Connect(function() -- Line: 145
        -- upvalues: u4 (copy), u3 (copy), u5 (ref)
        for _, v in u4 do
            v:Disconnect();
        end;

        for _, v in u3 do
            local v20 = v;

            for i in v.EntityList do
                task.spawn(u5, i, v20);
            end;
        end;
    end));
end;