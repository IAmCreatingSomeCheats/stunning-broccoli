-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Icon = require(ReplicatedStorage:WaitForChild("Icon"));
local TopbarMenu = require(ReplicatedStorage:WaitForChild("TopbarMenu"));
local u1 = true;
local u2 = nil;
local Children = game:GetService("SoundService"):WaitForChild("BackgroundSounds"):GetChildren();
local u3 = #Children;

local function PlaySound(u4) -- Line: 9
    -- upvalues: u2 (ref), Children (copy), u3 (copy), PlaySound (copy)
    u2 = Children[u4];
    u2:Play();
    u2.Ended:Once(function() -- Line: 12
        -- upvalues: u4 (copy), u3 (ref), PlaySound (ref)
        if u4 == u3 then
            PlaySound(1);

            return;
        end;

        PlaySound(u4 + 1);
    end);
end;

local math_random_ret = math.random(1, u3);
u2 = Children[math_random_ret];
u2:Play();
u2.Ended:Once(function() -- Line: 12
    -- upvalues: math_random_ret (copy), u3 (copy), PlaySound (copy)
    if math_random_ret == u3 then
        PlaySound(1);

        return;
    end;

    PlaySound(math_random_ret + 1);
end);
local u5 = Icon.new();
u5:setName("BackgroundMusic");
u5:setOrder(1);
u5:setLabel("Music: On");
u5:oneClick();
u5:bindEvent("selected", function() -- Line: 27
    -- upvalues: u1 (ref), u2 (ref), u5 (copy)
    if u1 then
        u1 = false;
        u2:Pause();
        u5:setLabel("Music: Off");

        return;
    end;

    u1 = true;
    u2:Resume();
    u5:setLabel("Music: On");
end);
TopbarMenu.AddIcon(u5);