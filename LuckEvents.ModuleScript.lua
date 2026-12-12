-- Decompiled with Potassium's decompiler.

local u1 = {
    events = { {
            luck = 10,
            expires = 1794157200
        } }
};

function u1.GetCurrentLuckEvent() -- Line: 6
    -- upvalues: u1 (copy)
    for _, v in pairs(u1.events) do
        if v.expires > os.time() then
            return v;
        end;
    end;
end;

return u1;