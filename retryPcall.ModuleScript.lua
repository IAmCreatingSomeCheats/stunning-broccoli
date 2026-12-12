-- Decompiled with Potassium's decompiler.

return function(p1, p2) -- Line: 1
    for i = 1, p2 or 10 do
        local success, result = pcall(p1);

        if success then
            return true, result;
        end;

        task.wait(1);
        local _ = i;
    end;

    return false;
end;