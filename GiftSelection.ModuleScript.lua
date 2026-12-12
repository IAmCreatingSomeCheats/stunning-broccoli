-- Decompiled with Potassium's decompiler.

local u1 = {
    UserId = nil,
    Username = nil,
    ReturnPanel = nil
};
local BindableEvent = Instance.new("BindableEvent");
local BindableEvent2 = Instance.new("BindableEvent");
u1.Ready = false;
u1.ReadyChanged = BindableEvent2.Event;

function u1.MarkReady() -- Line: 8
    -- upvalues: u1 (copy), BindableEvent2 (copy)
    u1.Ready = true;
    BindableEvent2:Fire();
end;

u1.Changed = BindableEvent.Event;

function u1.Set(p2, p3) -- Line: 13
    -- upvalues: u1 (copy), BindableEvent (copy)
    u1.UserId = p2;
    u1.Username = p3;
    BindableEvent:Fire();
end;

function u1.Clear() -- Line: 17
    -- upvalues: u1 (copy)
    u1.Set(nil, nil);
end;

function u1.Open(p4) -- Line: 20
    -- upvalues: u1 (copy)
    u1.ReturnPanel = p4;
    local PlayerGui = game.Players.LocalPlayer.PlayerGui;
    local PanelManager = require(game.StarterPlayer.StarterPlayerScripts.PanelManager);
    local giftFrame = PlayerGui:WaitForChild("Shop"):WaitForChild("giftFrame");

    if not PanelManager:IsPanelOpen(giftFrame) then
        PanelManager:OpenPanel(giftFrame);
    end;

    return PanelManager:IsPanelOpen(giftFrame);
end;

return u1;