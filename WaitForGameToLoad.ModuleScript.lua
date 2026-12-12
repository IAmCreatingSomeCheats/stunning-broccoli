-- Decompiled with Potassium's decompiler.

require(game:GetService("ReplicatedStorage"):WaitForChild("CatalogPreloader")).WaitUntilReleased();
local PlayerGui = game:GetService("Players").LocalPlayer.PlayerGui;
local v1 = {
    loaded = false
};

while not (PlayerGui:FindFirstChild("GemShop") and (PlayerGui:FindFirstChild("GemShop"):FindFirstChild("shopFrame") and (PlayerGui:FindFirstChild("Shop") and PlayerGui:FindFirstChild("Shop"):FindFirstChild("shopFrame")))) do
    task.wait();
end;

v1.loaded = true;

return v1;