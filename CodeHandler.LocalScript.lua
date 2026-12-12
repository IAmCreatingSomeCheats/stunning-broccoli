-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local StarterPlayerScripts = game:GetService("StarterPlayer"):WaitForChild("StarterPlayerScripts");
local Icon = require(ReplicatedStorage:WaitForChild("Icon"));
local TopbarMenu = require(ReplicatedStorage:WaitForChild("TopbarMenu"));
local NotificationSystem = require(StarterPlayerScripts:WaitForChild("NotificationSystem"));
local PanelManager = require(StarterPlayerScripts:WaitForChild("PanelManager"));
local ShopButtonAnimation = require(StarterPlayerScripts:WaitForChild("ShopButtonAnimation"));
local RedeemCode = ReplicatedStorage:WaitForChild("RedeemCode");
local redeemPanel = script.Parent:WaitForChild("redeemPanel");
local closebutton = redeemPanel:WaitForChild("topbar"):WaitForChild("closebutton");
local input = redeemPanel:WaitForChild("input");
local redeem = redeemPanel:WaitForChild("redeem");
local text = redeem:WaitForChild("text");
local ErrorPill = redeemPanel:WaitForChild("ErrorPill");
local Message = ErrorPill:WaitForChild("Message");
local u1 = false;
local u2 = 0;

local function showError(p3) -- Line: 23
    -- upvalues: Message (copy), ErrorPill (copy)
    Message.Text = p3;
    ErrorPill.Visible = true;
end;

local function submit() -- Line: 28
    -- upvalues: u1 (ref), PanelManager (copy), redeemPanel (copy), input (copy), Message (copy), ErrorPill (copy), u2 (ref), redeem (copy), text (copy), RedeemCode (copy), NotificationSystem (copy)
    if u1 or not PanelManager:IsPanelOpen(redeemPanel) then
        return;
    end;

    local v4 = input.Text:match("^%s*(.-)%s*$"):upper();

    if v4 == "" then
        Message.Text = "Enter a code first.";
        ErrorPill.Visible = true;

        return;
    end;

    local Text = input.Text;
    u1 = true;
    ErrorPill.Visible = false;
    redeem.Interactable = false;

    if input:IsFocused() then
        input:ReleaseFocus();
    end;

    input.TextEditable = false;
    text.Text = "Redeeming...";
    local v5, v6, v7 = pcall(RedeemCode.InvokeServer, RedeemCode, v4);
    text.Text = "Redeem";
    input.TextEditable = true;
    redeem.Interactable = true;
    u1 = false;
    local v8;

    if u2 == u2 then
        v8 = PanelManager:IsPanelOpen(redeemPanel);
    else
        v8 = false;
    end;

    if not v5 or v6 ~= true then
        if v8 then
            Message.Text = not (v5 and (type(v7) == "string" and v7 ~= "")) and "Could not redeem. Try again." or v7;
            ErrorPill.Visible = true;
        end;

        return;
    end;

    if input.Text == Text then
        input.Text = "";
    end;

    if v8 then
        PanelManager:CloseCurrentPanel();
    end;

    NotificationSystem:SendNotification("Code successfully redeemed!", 3);
end;

PanelManager.CurrentPanelChanged:Connect(function(p9, p10) -- Line: 69
    -- upvalues: redeemPanel (copy), u2 (ref), ErrorPill (copy), input (copy)
    if p9 == redeemPanel or p10 == redeemPanel then
        u2 = u2 + 1;
        ErrorPill.Visible = false;
    end;

    if p10 == redeemPanel and input:IsFocused() then
        input:ReleaseFocus();
    end;
end);
input:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 79
    -- upvalues: ErrorPill (copy)
    ErrorPill.Visible = false;
end);
input.FocusLost:Connect(function(p11) -- Line: 83
    -- upvalues: submit (copy)
    if p11 then
        submit();
    end;
end);
input.ReturnPressedFromOnScreenKeyboard:Connect(submit);
ShopButtonAnimation.BindBright(closebutton, function() -- Line: 90
    -- upvalues: PanelManager (copy), redeemPanel (copy)
    if PanelManager:IsPanelOpen(redeemPanel) then
        PanelManager:CloseCurrentPanel();
    end;
end);
ShopButtonAnimation.BindBright(redeem, submit);
local v12 = Icon.new();
v12:setOrder(3);
v12:setName("Codes");
v12:setLabel("Codes");
v12:oneClick(true);
v12:bindEvent("selected", function() -- Line: 102
    -- upvalues: PanelManager (copy), redeemPanel (copy)
    PanelManager:OpenPanel(redeemPanel);
end);
TopbarMenu.AddIcon(v12);