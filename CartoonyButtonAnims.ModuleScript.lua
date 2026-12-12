-- Decompiled with Potassium's decompiler.

local v1 = {};
local TweenService = game:GetService("TweenService");

function v1.BindAnimation(p2, u3, p4) -- Line: 4
    -- upvalues: TweenService (copy)
    local TextButton = p2:WaitForChild("TextButton");
    local TweenInfo_new_ret = TweenInfo.new(0.1, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
    p2.MouseEnter:Connect(function() -- Line: 7
        -- upvalues: TweenService (ref), TextButton (copy), TweenInfo_new_ret (copy)
        TweenService:Create(TextButton.UIScale, TweenInfo_new_ret, {
            Scale = 0.95
        }):Play();
    end);
    p2.MouseLeave:Connect(function() -- Line: 12
        -- upvalues: TweenService (ref), TextButton (copy), TweenInfo_new_ret (copy)
        TweenService:Create(TextButton.UIScale, TweenInfo_new_ret, {
            Scale = 1
        }):Play();
    end);
    TextButton.MouseButton1Down:Connect(function() -- Line: 17
        -- upvalues: TweenService (ref), TextButton (copy), TweenInfo_new_ret (copy)
        TweenService:Create(TextButton.UIScale, TweenInfo_new_ret, {
            Scale = 0.9
        }):Play();
    end);
    TextButton.MouseButton1Up:Connect(function() -- Line: 22
        -- upvalues: TweenService (ref), TextButton (copy), TweenInfo_new_ret (copy)
        TweenService:Create(TextButton.UIScale, TweenInfo_new_ret, {
            Scale = 1
        }):Play();
    end);

    if u3 then
        if p4 then
            TextButton.Activated:Connect(function() -- Line: 29
                -- upvalues: TextButton (copy), u3 (copy)
                TextButton.Active = false;
                local success, result = pcall(u3);

                if not success then
                    warn(result);
                end;

                TextButton.Active = true;
            end);

            return;
        end;

        TextButton.Activated:Connect(u3);
    end;
end;

return v1;