-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local ShopPurchaseConfig = require(ReplicatedStorage:WaitForChild("ShopPurchaseConfig"));
local ShopUIController = require(script.Parent:WaitForChild("ShopUIController"));
local u1 = {};
u1.__index = u1;
local TweenInfo_new_ret = TweenInfo.new(ShopPurchaseConfig.GemUGCConfirmationSeconds, Enum.EasingStyle.Linear);
local Vector2_new_ret = Vector2.new(-0.5, 0);
local Vector2_new_ret2 = Vector2.new(0.5, 0);
local u2 = {
    ["&"] = "&amp;",
    ["<"] = "&lt;",
    [">"] = "&gt;"
};

local function formatExactPrice(p3) -- Line: 16
    return string.format("%.0f", p3):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "");
end;

function u1.new(u4, u5, u6) -- Line: 21
    -- upvalues: u1 (copy), ShopUIController (copy)
    local Dialog = u4:WaitForChild("Dialog");
    local Confirm = Dialog:WaitForChild("Confirm");
    local Cancel = Dialog:WaitForChild("Cancel");
    local Description = Dialog:WaitForChild("Description");
    local CooldownCover = Confirm:WaitForChild("CooldownCover");
    local v7 = {
        Modal = u4,
        ShopFrame = u5,
        Actions = u6,
        Confirm = Confirm,
        Cancel = Cancel,
        Description = Description,
        PriceColor = Description:GetAttribute("GemTextColor"):ToHex(),
        Cover = CooldownCover,
        Wipe = CooldownCover:WaitForChild("Wipe")
    };
    local u8 = setmetatable(v7, u1);
    ShopUIController.BindButton(Confirm);
    ShopUIController.BindButton(Cancel);
    Cancel.Activated:Connect(function() -- Line: 41
        -- upvalues: u8 (copy)
        u8:Close();
    end);
    Confirm.Activated:Connect(function() -- Line: 44
        -- upvalues: u8 (copy), Confirm (copy), u4 (copy), u6 (copy)
        local Quote = u8.Quote;

        if not (Quote and (Confirm.Interactable and (u4.Visible and u6.CanOpen()))) then
            return;
        end;

        u8:Close();
        u6.Confirm(Quote.AssetId, Quote.Id);
    end);
    u5:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 50
        -- upvalues: u5 (copy), u8 (copy)
        if not u5.Visible then
            u8:Close();
        end;
    end);
    u4:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 53
        -- upvalues: u4 (copy), u8 (copy)
        if not u4.Visible and u8.Quote then
            u8:Close();
        end;
    end);

    return u8;
end;

function u1.Close(p9) -- Line: 60
    -- upvalues: GuiService (copy)
    p9.Request = nil;
    p9.Quote = nil;
    local Tween = p9.Tween;
    p9.Tween = nil;

    if Tween then
        Tween:Cancel();
    end;

    p9.Confirm.Interactable = false;
    p9.Confirm.Selectable = false;
    local SelectedObject = GuiService.SelectedObject;
    p9.Modal.Visible = false;

    if p9.ShopWasInteractable ~= nil then
        p9.ShopFrame.Interactable = p9.ShopWasInteractable;
        p9.ShopWasInteractable = nil;
    end;

    if SelectedObject and SelectedObject:IsDescendantOf(p9.Modal) then
        local v10;

        if p9.Actions.CanOpen() then
            v10 = p9.PreviousSelection;
        else
            v10 = nil;
        end;

        GuiService.SelectedObject = v10;
    end;

    p9.PreviousSelection = nil;
end;

function u1.Open(u11, p12, p13) -- Line: 83
    -- upvalues: u2 (copy), formatExactPrice (copy), Vector2_new_ret (copy), GuiService (copy), TweenService (copy), TweenInfo_new_ret (copy), Vector2_new_ret2 (copy)
    if u11.Request or (u11.Quote or not u11.Actions.CanOpen()) then
        return;
    end;

    local v14 = {};
    u11.Request = v14;
    local v15, v16, v17 = pcall(u11.Actions.RequestQuote, p12);

    if u11.Request ~= v14 then
        return;
    end;

    u11.Request = nil;

    if not u11.Actions.CanOpen() then
        return;
    end;

    if not (v15 and (type(v16) == "table" and (type(v16.Id) == "string" and (type(v16.Price) == "number" and (v16.Price > 0 and v16.Price < (1 / 0)))))) then
        u11.Actions.Notify((not v15 or type(v17) ~= "string") and "The Gem price is unavailable. Please try again." or v17);

        return;
    end;

    u11.Quote = {
        AssetId = p12,
        Id = v16.Id
    };
    local string_gsub_ret = string.gsub(p13, "[&<>]", u2);
    u11.Description.Text = ("Are you sure you want to purchase %s for <font color=\"#%s\">%s Gems</font>?"):format(string_gsub_ret, u11.PriceColor, formatExactPrice(v16.Price));
    u11.Confirm.Interactable = false;
    u11.Confirm.Selectable = false;
    u11.Cover.Visible = true;
    u11.Wipe.Offset = Vector2_new_ret;
    local SelectedObject = GuiService.SelectedObject;

    if not (SelectedObject and (SelectedObject:IsDescendantOf(u11.ShopFrame) and SelectedObject)) then
        SelectedObject = nil;
    end;

    u11.PreviousSelection = SelectedObject;
    u11.ShopWasInteractable = u11.ShopFrame.Interactable;
    u11.Modal.Visible = true;
    u11.ShopFrame.Interactable = false;

    if u11.PreviousSelection then
        GuiService.SelectedObject = u11.Cancel;
    end;

    local u18 = TweenService:Create(u11.Wipe, TweenInfo_new_ret, {
        Offset = Vector2_new_ret2
    });
    u11.Tween = u18;
    u18.Completed:Once(function(p19) -- Line: 118
        -- upvalues: u11 (copy), u18 (copy)
        if u11.Tween ~= u18 or p19 ~= Enum.PlaybackState.Completed then
            return;
        end;

        u11.Tween = nil;

        if not (u11.Modal.Visible and u11.Actions.CanOpen()) then
            u11:Close();

            return;
        end;

        u11.Cover.Visible = false;
        u11.Confirm.Interactable = true;
        u11.Confirm.Selectable = true;
    end);
    u18:Play();
end;

return u1;