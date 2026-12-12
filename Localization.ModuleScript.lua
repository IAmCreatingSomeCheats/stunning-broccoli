-- Decompiled with Potassium's decompiler.

local LocalizationService = game:GetService("LocalizationService");
local Constants = require(script.Parent.Parent:WaitForChild("Shared"):WaitForChild("Constants"));
local v1 = nil;
local Strings = script.Parent.Parent.Shared:FindFirstChild("Strings");
local u2;

if Strings and Strings:IsA("LocalizationTable") then
    local v3;
    v3, u2 = pcall(Strings.GetTranslator, Strings, LocalizationService.RobloxLocaleId);

    if not v3 then
        u2 = v1;
    end;
else
    u2 = v1;
end;

return {
    get = function(p4: any, p5: table?) -- Line: 20, Name: get
        -- upvalues: u2 (ref), Constants (copy)
        if u2 then
            local success, result = pcall(u2.FormatByKey, u2, p4.key, p5 or {});

            if success and type(result) == "string" then
                return result;
            end;
        end;

        return Constants.fillText(p4.source, p5);
    end
};