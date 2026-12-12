-- Decompiled with Potassium's decompiler.

local SoundService = game:GetService("SoundService");
local u1 = {
    AdComplete = {
        id = "rbxassetid://15675043410",
        volume = 0.4
    },
    Click = {
        id = "rbxassetid://15675059323",
        volume = 0.2
    }
};
local u2 = {};

local function getSound(p3: string) -- Line: 10
    -- upvalues: u2 (copy), u1 (copy), SoundService (copy)
    local v4 = u2[p3];

    if v4 then
        return v4;
    end;

    local v5 = u1[p3];
    local Sound = Instance.new("Sound");
    Sound.Name = p3;
    Sound.SoundId = v5.id;
    Sound.Volume = v5.volume;
    Sound.Parent = SoundService;
    u2[p3] = Sound;

    return Sound;
end;

return {
    playAdCompleteSound = function() -- Line: 26, Name: playAdCompleteSound
        -- upvalues: u2 (copy), u1 (copy), SoundService (copy)
        local AdComplete = u2.AdComplete;

        if not AdComplete then
            local AdComplete2 = u1.AdComplete;
            AdComplete = Instance.new("Sound");
            AdComplete.Name = "AdComplete";
            AdComplete.SoundId = AdComplete2.id;
            AdComplete.Volume = AdComplete2.volume;
            AdComplete.Parent = SoundService;
            u2.AdComplete = AdComplete;
        end;

        AdComplete:Play();
    end,

    playClickSound = function() -- Line: 29, Name: playClickSound
        -- upvalues: u2 (copy), u1 (copy), SoundService (copy)
        local Click = u2.Click;

        if not Click then
            local Click2 = u1.Click;
            Click = Instance.new("Sound");
            Click.Name = "Click";
            Click.SoundId = Click2.id;
            Click.Volume = Click2.volume;
            Click.Parent = SoundService;
            u2.Click = Click;
        end;

        Click:Play();
    end,

    cleanup = function() -- Line: 33, Name: cleanup
        -- upvalues: u2 (copy)
        for _, v in u2 do
            v:Destroy();
        end;

        table.clear(u2);
    end
};