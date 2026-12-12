-- Decompiled with Potassium's decompiler.

local u1 = require(script.Parent:WaitForChild("Icon")).new():setName("GameMenu"):setLabel("Menu"):setOrder(1);
u1:setEnabled(false);

return {
    AddIcon = function(p2) -- Line: 8, Name: AddIcon
        -- upvalues: u1 (copy)
        p2:joinDropdown(u1);
        u1:autoDeselect(true);
    end
};