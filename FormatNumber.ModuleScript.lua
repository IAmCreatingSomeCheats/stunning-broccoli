-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    if p1 < 1000 then
        return tostring(p1);
    end;

    local v2 = { "K", "M", "B", "T", "Qa", "Qi" };
    local v3 = 0;

    while p1 >= 1000 and v3 < #v2 do
        p1 = p1 / 1000;
        v3 = v3 + 1;
    end;

    return string.format("%.2f", p1):gsub("%.?0+$", "") .. v2[v3];
end;