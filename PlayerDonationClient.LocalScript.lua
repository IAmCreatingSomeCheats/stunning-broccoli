-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local StarterPlayer = game:GetService("StarterPlayer");
local LocalPlayer = Players.LocalPlayer;
local Icon = require(ReplicatedStorage:WaitForChild("Icon"));
local TopbarMenu = require(ReplicatedStorage:WaitForChild("TopbarMenu"));
local PanelManager = require(StarterPlayer.StarterPlayerScripts:WaitForChild("PanelManager"));
local NotificationSystem = require(StarterPlayer.StarterPlayerScripts:WaitForChild("NotificationSystem"));
local PlayerDonationRemotes = ReplicatedStorage:WaitForChild("PlayerDonationRemotes");
local Panel = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("PlayerDonationUI"):WaitForChild("Panel");
local Recipients = Panel.Body.Recipients;
local Send = Panel.Body.Send;
local u1 = nil;
local u2 = {};
local u3 = false;

local function notify(p4) -- Line: 21
    -- upvalues: NotificationSystem (copy)
    NotificationSystem:SendNotification(p4, 5);
end;

local function portrait(p5) -- Line: 25
    return "rbxthumb://type=AvatarHeadShot&id=" .. tostring(p5) .. "&w=150&h=150";
end;

local function selectRecipient(p6) -- Line: 35
    -- upvalues: u1 (ref), Send (copy), u2 (copy)
    u1 = p6;
    Send.Selected.Portrait.Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(p6.UserId) .. "&w=150&h=150";
    Send.Selected.DisplayName.Text = p6.DisplayName;
    Send.Selected.Username.Text = "@" .. p6.Username;

    for i, v in u2 do
        v.Border.Color = i == p6.UserId and Color3.fromRGB(31, 235, 148) or Color3.fromRGB(144, 216, 245);
        v.Border.Thickness = i == p6.UserId and 3 or 2;
    end;
end;

local function lookup() -- Line: 64
    -- upvalues: u3 (ref), Recipients (copy), PlayerDonationRemotes (copy), NotificationSystem (copy), selectRecipient (copy)
    if u3 then
        return;
    end;

    u3 = true;
    Recipients.Find.Text = "...";
    local v7, v8, v9 = pcall(function() -- Line: 70
        -- upvalues: PlayerDonationRemotes (ref), Recipients (ref)
        return PlayerDonationRemotes.Lookup:InvokeServer(Recipients.Search.Text);
    end);
    u3 = false;
    Recipients.Find.Text = "Find";

    if not v7 then
        NotificationSystem:SendNotification("Search is unavailable right now. Please try again.", 5);

        return;
    end;

    if v8 then
        selectRecipient(v8);

        return;
    end;

    NotificationSystem:SendNotification(v9 or "That player could not be found.", 5);
end;

Recipients.Find.Activated:Connect(lookup);
Recipients.Search.FocusLost:Connect(function(p10) -- Line: 85
    -- upvalues: lookup (copy)
    if p10 then
        lookup();
    end;
end);
local u11 = false;

local function addPlayer(u12) -- Line: 46
    -- upvalues: LocalPlayer (copy), u2 (copy), Recipients (copy), selectRecipient (copy)
    if u12 == LocalPlayer or u2[u12.UserId] then
        return;
    end;

    local v13 = Recipients.RecipientTemplate:Clone();
    v13.Name = tostring(u12.UserId);
    v13.Visible = true;
    v13.DisplayName.Text = u12.DisplayName;
    v13.Username.Text = "@" .. u12.Name;
    v13.Portrait.Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(u12.UserId) .. "&w=150&h=150";
    v13.Parent = Recipients.List;
    u2[u12.UserId] = v13;
    v13.Activated:Connect(function() -- Line: 58
        -- upvalues: selectRecipient (ref), u12 (copy)
        selectRecipient({
            UserId = u12.UserId,
            Username = u12.Name,
            DisplayName = u12.DisplayName
        });
    end);
    Recipients.Empty.Visible = false;
end;

local u14 = false;
local u15 = 0;

local function updateTotal(p16) -- Line: 29
    -- upvalues: LocalPlayer (copy), Panel (copy)
    local v17 = p16 or LocalPlayer:GetAttribute("PlayerRobuxDonated") or 0;
    Panel.Total.Text = "Your total donated: <font color=\"#9FFFAB\">" .. tostring(v17) .. " " .. utf8.char(57346) .. "</font>";
end;

for _, v in { 10, 50, 100, 500 } do
    Send["Quick" .. v].Activated:Connect(function() -- Line: 92
        -- upvalues: Send (copy), v (copy)
        Send.Amount.Text = tostring(v);
    end);
end;

Send.Donate.Activated:Connect(function() -- Line: 97
    -- upvalues: u14 (ref), u15 (ref), u1 (ref), NotificationSystem (copy), Send (copy), PlayerDonationRemotes (copy)
    if u14 or os.clock() < u15 then
        return;
    end;

    if not u1 then
        NotificationSystem:SendNotification("Choose a player first, or find them by username or UserId.", 5);

        return;
    end;

    local v18 = tonumber(Send.Amount.Text);

    if not (v18 and (v18 == v18 and (v18 % 1 == 0 and (v18 >= 10 and v18 <= 500)))) then
        NotificationSystem:SendNotification("Enter a whole amount from 10 to 500.", 5);

        return;
    end;

    u14 = true;
    u15 = os.clock() + 5;
    Send.Donate.Text = "OPENING...";
    PlayerDonationRemotes.Request:FireServer(u1.UserId, v18);
end);
PlayerDonationRemotes.Status.OnClientEvent:Connect(function(p19, p20) -- Line: 116
    -- upvalues: NotificationSystem (copy), u14 (ref), LocalPlayer (copy), Panel (copy), Send (copy)
    if p19 == "Error" then
        NotificationSystem:SendNotification(p20, 5);
        u14 = false;
    elseif p19 == "Pending" then
        NotificationSystem:SendNotification(p20, 5);
    elseif p19 == "Success" then
        NotificationSystem:SendNotification("Your donation was confirmed. Thank you!", 5);
        local v21 = p20 or LocalPlayer:GetAttribute("PlayerRobuxDonated") or 0;
        Panel.Total.Text = "Your total donated: <font color=\"#9FFFAB\">" .. tostring(v21) .. " " .. utf8.char(57346) .. "</font>";
    elseif p19 == "Total" then
        local v22 = p20 or LocalPlayer:GetAttribute("PlayerRobuxDonated") or 0;
        Panel.Total.Text = "Your total donated: <font color=\"#9FFFAB\">" .. tostring(v22) .. " " .. utf8.char(57346) .. "</font>";
    elseif p19 == "PromptFinished" then
        u14 = false;
    end;

    if not u14 then
        Send.Donate.Text = utf8.char(57346) .. " DONATE";
    end;
end);
local v23 = Icon.new();
v23:setName("PlayerDonation");
v23:setLabel("Donation");
v23:setTextFont(Enum.Font.FredokaOne);
v23:setOrder(5);
v23:oneClick(true);
v23:bindEvent("selected", function() -- Line: 141
    -- upvalues: u11 (ref), PanelManager (copy), Panel (copy)
    if u11 then
        return;
    end;

    u11 = true;
    PanelManager:OpenPanel(Panel);
    u11 = false;
end);
TopbarMenu.AddIcon(v23);
Panel.Close.Activated:Connect(function() -- Line: 151
    -- upvalues: u11 (ref), PanelManager (copy)
    if not u11 then
        PanelManager:CloseCurrentPanel();
    end;
end);
Players.PlayerAdded:Connect(addPlayer);
Players.PlayerRemoving:Connect(function(p24) -- Line: 158
    -- upvalues: u2 (copy), Recipients (copy)
    local v25 = u2[p24.UserId];

    if v25 then
        v25:Destroy();
        u2[p24.UserId] = nil;
    end;

    Recipients.Empty.Visible = next(u2) == nil;
end);

for _, v in Players:GetPlayers() do
    addPlayer(v);
end;

LocalPlayer:GetAttributeChangedSignal("PlayerRobuxDonated"):Connect(updateTotal);
local v26 = LocalPlayer:GetAttribute("PlayerRobuxDonated") or 0;
Panel.Total.Text = "Your total donated: <font color=\"#9FFFAB\">" .. tostring(v26) .. " " .. utf8.char(57346) .. "</font>";