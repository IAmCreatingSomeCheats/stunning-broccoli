-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
require(ReplicatedStorage:WaitForChild("CatalogPreloader")).WaitUntilReleased();
local StarterPlayerScripts = game:GetService("StarterPlayer"):WaitForChild("StarterPlayerScripts");
require(StarterPlayerScripts:WaitForChild("MilestoneController")).Start();