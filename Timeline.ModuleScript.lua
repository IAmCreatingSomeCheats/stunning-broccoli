-- Decompiled with Potassium's decompiler.

local u2 = {
    Ease = function(p1) -- Line: 3, Name: Ease
        local math_clamp_ret = math.clamp(p1, 0, 1);

        return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
    end
};

function u2.At(p3, p4, p5) -- Line: 8
    -- upvalues: u2 (copy)
    local math_max_ret = math.max(p4 - p3.startedAt, 0);

    if math_max_ret < p3.duration then
        return (p3.fromHour + p3.delta * u2.Ease(math_max_ret / p3.duration)) % 24;
    end;

    return (p3.fromHour + p3.delta + (math_max_ret - p3.duration) / p5) % 24;
end;

function u2.ShortestDelta(p6, p7) -- Line: 16
    local v8 = (p7 - p6) % 24;

    if v8 > 12 then
        return v8 - 24;
    end;

    return v8;
end;

return u2;