-- Decompiled with Potassium's decompiler.

return {
    Init = function(u1) -- Line: 4, Name: Init
        local ReplicatedStorage = game:GetService("ReplicatedStorage");
        local u2 = u1.MarketplaceService or game:GetService("MarketplaceService");
        local SpinUI = u1.SpinUI;
        local PanelManager = u1.PanelManager;
        local u3 = u1.Notify or function() -- Line: 9
        end;
        local PurchaseIds = u1.PurchaseIds;
        local u4 = u1.ButtonAnimation or require(game:GetService("StarterPlayer").StarterPlayerScripts:WaitForChild("ShopButtonAnimation"));
        local u5 = u1.SelectionRemote or ReplicatedStorage:WaitForChild("GetUltraRollSelection");
        local u6 = u1.PurchaseRemote or ReplicatedStorage:WaitForChild("PurchaseUltraRoll");
        local v7 = u1.SelectionChanged or ReplicatedStorage:WaitForChild("OnUltraRollSelectionChanged");
        local PaidRollFrame = SpinUI:WaitForChild("PaidRollFrame");
        local PageViewport = PaidRollFrame:WaitForChild("PageViewport");
        local UIPageLayout = PageViewport:WaitForChild("UIPageLayout");
        local u8 = { PageViewport.Ultra:WaitForChild("UltraRollFrame"), PageViewport.Golden:WaitForChild("GoldenRollFrame"), PageViewport.Astra:WaitForChild("AstraRollFrame") };
        local v9 = u1.PaidRollConfig or require(ReplicatedStorage:WaitForChild("PaidRollConfig"));
        local PaidRollRewardList = require(script.Parent:WaitForChild("PaidRollRewardList"));
        local u10 = {};

        for i, v in { "Ultra", "Golden", "Astra" } do
            local Bind = PaidRollRewardList.Bind;
            local Chances = u8[i].Chances;
            local Rewards = v9.Rolls[v].Rewards;
            local FallbackGems = require(ReplicatedStorage:WaitForChild("UltraRollConfig")).FallbackGems;
            table.insert(u10, Bind(Chances, Rewards, FallbackGems));
        end;

        local u11 = {};
        local u12 = {};

        for _, v in u8 do
            local SelectedUGC = v.SelectedUGC;
            local v13 = {
                ItemImage = assert(SelectedUGC:FindFirstChild("ItemImage", true)),
                ItemName = assert(SelectedUGC:FindFirstChild("ItemName", true)),
                SelectUGC = assert(SelectedUGC:FindFirstChild("SelectUGC", true))
            };
            table.insert(u11, v13);

            for _, child in v:GetChildren() do
                if child:IsA("GuiButton") and child:GetAttribute("PurchaseKey") then
                    local v14 = {
                        Button = child,
                        ProductId = PurchaseIds[child:GetAttribute("PurchaseKey")] or 0,
                        IdleTitle = child.Title.Text
                    };
                    table.insert(u12, v14);
                end;
            end;
        end;

        local UltraRollPickerFrame = SpinUI:WaitForChild("UltraRollPickerFrame");
        local u15 = u11[1];
        local ScrollingFrame = UltraRollPickerFrame:WaitForChild("ScrollingFrame");
        local CardTemplate = ScrollingFrame:WaitForChild("CardTemplate");
        local Status = UltraRollPickerFrame:WaitForChild("Status");
        local Subtitle = UltraRollPickerFrame:WaitForChild("Subtitle");
        local UGCImage = u1.UGCImage;
        local u16 = u1.PaidRollsAllowed ~= false;
        local u17 = true;
        local u18 = 0;
        local u19 = true;
        local u20 = false;
        local u21 = false;
        local u22 = false;
        local u23 = false;
        local u24 = false;
        local u25 = nil;
        local u26 = nil;
        local u27 = {};
        local u28 = 1990;
        local u29 = {};
        local u30 = {};
        local u31 = {};
        local u32 = {};
        local u33 = {};
        local u34 = {};

        local function connect(p35, p36) -- Line: 76
            -- upvalues: u30 (copy)
            local v37 = p35:Connect(p36);
            table.insert(u30, v37);
        end;

        local function setButtonEnabled(p38, p39) -- Line: 81
            p38.Active = p39;
            p38.Selectable = p39;
            p38.AutoButtonColor = false;

            for _, child in p38:GetChildren() do
                if child:IsA("TextLabel") then
                    child.TextTransparency = p39 and 0 or 0.35;
                end;
            end;
        end;

        local function updateButtons() -- Line: 92
            -- upvalues: u16 (ref), u20 (ref), u26 (ref), u21 (ref), u29 (copy), u23 (ref), u24 (ref), u25 (ref), u12 (copy), setButtonEnabled (copy), u11 (copy), u31 (copy)
            local function canBuy(p40) -- Line: 93
                -- upvalues: u16 (ref), u20 (ref), u26 (ref), u21 (ref), u29 (ref), u23 (ref), u24 (ref), u25 (ref)
                local v41 = u16 and u20;

                if v41 then
                    if u26 == nil then
                        v41 = false;
                    else
                        v41 = not u21;

                        if v41 then
                            if u29[p40] == true then
                                v41 = not u23 or u24 and u25 == p40;
                            else
                                v41 = false;
                            end;
                        end;
                    end;
                end;

                return v41;
            end;

            for _, v in u12 do
                local Button = v.Button;
                local ProductId = v.ProductId;
                local v42 = u16 and u20;

                if v42 then
                    if u26 == nil then
                        v42 = false;
                    else
                        v42 = not u21;

                        if v42 then
                            if u29[ProductId] == true then
                                v42 = not u23 or u24 and u25 == ProductId;
                            else
                                v42 = false;
                            end;
                        end;
                    end;
                end;

                setButtonEnabled(Button, v42);
                Button.Visible = u16;
                Button.Title.Text = u23 and (u24 and u25 == ProductId) and "Resume " .. v.IdleTitle or v.IdleTitle;
            end;

            for _, v in u11 do
                setButtonEnabled(v.SelectUGC, not u21 and not u23);
            end;

            for _, v in u31 do
                setButtonEnabled(v.SelectButton, not u21 and not u23);
            end;
        end;

        local u43 = ScrollingFrame:FindFirstChildOfClass("UIGridLayout");
        local u44 = ScrollingFrame:FindFirstChildOfClass("UIPadding");

        local function getGridBounds() -- Line: 122
            -- upvalues: u1 (copy), SpinUI (copy), UltraRollPickerFrame (copy), ScrollingFrame (copy)
            local v45 = u1.ViewportSize or SpinUI.AbsoluteSize;
            local v46 = UltraRollPickerFrame:FindFirstChildOfClass("UISizeConstraint");
            local math_min_ret = math.min(UltraRollPickerFrame.Size.X.Scale * v45.X, UltraRollPickerFrame.Size.Y.Scale * v45.Y, v46 and v46.MaxSize.X or (1 / 0));

            return Vector2.new(math_min_ret * ScrollingFrame.Size.X.Scale + ScrollingFrame.Size.X.Offset, math_min_ret * ScrollingFrame.Size.Y.Scale + ScrollingFrame.Size.Y.Offset);
        end;

        local function updateCanvas() -- Line: 135
            -- upvalues: u43 (copy), u44 (copy), getGridBounds (copy), ScrollingFrame (copy)
            if not (u43 and u44) then
                return;
            end;

            local v47 = getGridBounds();

            if v47.X <= 0 then
                return;
            end;

            local v48 = ScrollingFrame.AbsoluteSize.X / v47.X;

            if v48 <= 0.001 then
                return;
            end;

            local math_ceil_ret = math.ceil(u43.AbsoluteContentSize.Y / v48 + u44.PaddingTop.Offset + u44.PaddingBottom.Offset);
            ScrollingFrame.CanvasSize = UDim2.fromOffset(0, math_ceil_ret);
        end;

        local function fitGrid() -- Line: 147
            -- upvalues: u43 (copy), u44 (copy), getGridBounds (copy), ScrollingFrame (copy), updateCanvas (copy)
            if not (u43 and u44) then
                return;
            end;

            local v49 = getGridBounds();

            if v49.X <= 0 or v49.Y <= 0 then
                return;
            end;

            local v50 = v49.X < 450 and 2 or 3;
            local v51 = v49.X * 0.022;
            local v52 = v49.X * 0.025;
            local v53 = v49.Y * 0.025;
            local math_ceil_ret = math.ceil(v49.X * 0.0125);
            local math_max_ret = math.max(1, math_ceil_ret);
            ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.None;
            ScrollingFrame.VerticalScrollBarInset = Enum.ScrollBarInset.Always;
            ScrollingFrame.ScrollBarThickness = math_max_ret;
            u44.PaddingLeft = UDim.new(0, v52);
            u44.PaddingRight = UDim.new(0, v52);
            u44.PaddingTop = UDim.new(0, v53);
            u44.PaddingBottom = UDim.new(0, v53);
            local math_floor_ret = math.floor((v49.X - v52 * 2 - math_max_ret - (v50 - 1) * v51) / v50);
            local math_max_ret2 = math.max(1, math_floor_ret);
            u43.FillDirectionMaxCells = v50;
            u43.CellPadding = UDim2.fromOffset(v51, v51);
            u43.CellSize = UDim2.fromOffset(math_max_ret2, (math.floor(math_max_ret2 * 1.45)));
            updateCanvas();
        end;

        local function showMessage(p54) -- Line: 176
            -- upvalues: Status (copy), u3 (copy)
            Status.Text = p54;
            u3(p54);
        end;

        local function clearCards() -- Line: 181
            -- upvalues: u33 (copy), u31 (copy)
            for _, v in u33 do
                v();
            end;

            table.clear(u33);

            for _, v in u31 do
                v:Destroy();
            end;

            table.clear(u31);
        end;

        local function renderCardSelection(p55, p56) -- Line: 188
            p55:SetAttribute("Selected", p56);
            p55.UIGradient.Color = p56 and ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 212)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 242, 112)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 224, 70)) }) or ColorSequence.new(Color3.fromRGB(220, 255, 255), Color3.fromRGB(132, 225, 255));
            p55.BorderStroke.Color = p56 and Color3.fromRGB(255, 172, 0) or Color3.fromRGB(0, 178, 255);
            p55.InsetStroke.Color = p56 and Color3.fromRGB(255, 255, 214) or Color3.fromRGB(226, 255, 255);
            p55.SelectedBadge.Visible = p56;
            p55.SelectedSparkles.Visible = p56;
            p55.SelectButton.UIGradient.Color = p56 and ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(184, 255, 39)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(87, 249, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(23, 205, 0)) }) or ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(53, 255, 255)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 209, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 139, 246)) });
            p55.SelectButton.Selection.Text = p56 and "Selected" or "Select";
            p55.SelectButton.Selection.TextColor3 = Color3.new(1, 1, 1);
        end;

        local function validItem(p57) -- Line: 216
            -- upvalues: u28 (ref)
            local v58;

            if type(p57) == "table" and (type(p57.AssetId) == "number" and (p57.AssetId > 0 and (p57.AssetId % 1 == 0 and (type(p57.Price) == "number" and p57.Price >= 0)))) then
                v58 = p57.Price < u28;
            else
                v58 = false;
            end;

            return v58;
        end;

        local function finishPicker() -- Line: 222
            -- upvalues: PanelManager (copy), UltraRollPickerFrame (copy), u18 (ref), u17 (ref), u16 (ref), PaidRollFrame (copy)
            local v59 = PanelManager.IsPanelOpen and PanelManager:IsPanelOpen(UltraRollPickerFrame) or not PanelManager.IsPanelOpen and UltraRollPickerFrame.Visible;

            if not v59 then
                return;
            end;

            u18 = u18 + 1;

            if u17 and u16 then
                PanelManager:OpenPanel(PaidRollFrame);

                return;
            end;

            PanelManager:CloseCurrentPanel();
        end;

        local function renderSnapshot(p60) -- Line: 234
            -- upvalues: u28 (ref), u23 (ref), u24 (ref), u25 (ref), u27 (copy), u26 (ref), u20 (ref), u15 (copy), u1 (copy), UGCImage (copy), u11 (copy), Subtitle (copy), u8 (copy), clearCards (copy), CardTemplate (copy), renderCardSelection (copy), ScrollingFrame (copy), u31 (copy), u33 (copy), u4 (copy), u21 (ref), u34 (copy), Status (copy), updateButtons (copy)
            if type(p60) ~= "table" or type(p60.Items) ~= "table" then
                return false;
            end;

            if type(p60.MaxUGCPriceExclusive) == "number" and p60.MaxUGCPriceExclusive > 0 then
                u28 = p60.MaxUGCPriceExclusive;
            end;

            u23 = p60.PurchasePending == true;
            u24 = u23 and p60.CanResumePurchase == true;
            local v61;

            if u24 then
                v61 = p60.PendingProductId or nil;
            else
                v61 = nil;
            end;

            u25 = v61;
            table.clear(u27);

            for _, v in p60.Items do
                local v62;

                if type(v) == "table" and (type(v.AssetId) == "number" and (v.AssetId > 0 and (v.AssetId % 1 == 0 and (type(v.Price) == "number" and v.Price >= 0)))) then
                    v62 = v.Price < u28;
                else
                    v62 = false;
                end;

                if v62 then
                    table.insert(u27, v);
                end;
            end;

            u26 = nil;
            local v63 = nil;

            for _, v in u27 do
                if v.AssetId == p60.SelectedAssetId then
                    u26 = v.AssetId;
                    v63 = v;
                    break;
                end;
            end;

            if u23 and (not v63 and type(p60.SelectedItem) == "table") then
                v63 = p60.SelectedItem;
                u26 = v63.AssetId;
            end;

            if not (v63 or (p60.Success == true or (type(p60.SelectedItem) ~= "table" or p60.SelectedItem.AssetId ~= p60.SelectedAssetId))) then
                v63 = p60.SelectedItem;
                u26 = v63.AssetId;
            end;

            if u23 and (not v63 and type(p60.SelectedAssetId) == "number") then
                u26 = p60.SelectedAssetId;
                v63 = {
                    Name = "Pending UGC",
                    AssetId = u26,
                    Image = "rbxthumb://type=Asset&id=" .. u26 .. "&w=420&h=420"
                };
            end;

            u20 = p60.Success == true;
            u15.ItemImage.Image = v63 and (v63.Image or ("rbxthumb://type=Asset&id=" .. v63.AssetId .. "&w=420&h=420" or "")) or "";

            if u1.ApplySelectionPreview then
                u1.ApplySelectionPreview(u15.ItemImage.Image);
            elseif UGCImage then
                UGCImage.Image = u15.ItemImage.Image;
            end;

            u15.ItemName.Text = v63 and v63.Name or (#u27 > 0 and "Choose your UGC" or "No eligible UGC");

            for _, v in u11 do
                v.ItemImage.Image = u15.ItemImage.Image;
                v.ItemName.Text = u15.ItemName.Text;
            end;

            Subtitle.Text = "Choose a Free Limited UGC below " .. tostring(u28) .. " Robux value.";

            for _, v in u8 do
                local Description = v.Info.Description;
                local Attribute = Description:GetAttribute("DescriptionTemplate");

                if type(Attribute) == "string" then
                    Description.Text = Attribute:gsub("{cap}", (tostring(u28)));
                end;
            end;

            clearCards();

            for i, v in u27 do
                local v64 = CardTemplate:Clone();
                v64.Name = "UGC_" .. v.AssetId;
                v64.LayoutOrder = i;
                v64.ItemImage.Image = v.Image or "rbxthumb://type=Asset&id=" .. v.AssetId .. "&w=420&h=420";
                v64.ItemName.Text = v.Name;
                v64.Price.Text = tostring(v.Price) .. utf8.char(57346) .. " value";
                renderCardSelection(v64, v.AssetId == u26);
                v64.Visible = true;
                v64.Parent = ScrollingFrame;
                table.insert(u31, v64);
                table.insert(u33, u4.Bind(v64.SelectButton));
                v64.SelectButton.Activated:Connect(function() -- Line: 295
                    -- upvalues: u21 (ref), u23 (ref), u34 (ref), v (copy)
                    if u21 or u23 then
                        return;
                    end;

                    u34.Refresh(v.AssetId, true);
                end);
            end;

            if u23 then
                Status.Text = u24 and "Resume your saved purchase. Your UGC choice stays locked." or "Your purchase is pending. Your UGC choice is locked.";
            elseif #u27 == 0 then
                Status.Text = "No UGCs are in stock below " .. tostring(u28) .. " Robux. Check again soon.";
            else
                Status.Text = tostring(#u27) .. " UGCs available • Select the reward you want";
            end;

            updateButtons();

            return true;
        end;

        local function finishOperation() -- Line: 314
            -- upvalues: u21 (ref), updateButtons (copy), u22 (ref), u19 (ref), u34 (copy)
            u21 = false;
            updateButtons();

            if u22 and u19 then
                u22 = false;
                task.defer(function() -- Line: 319
                    -- upvalues: u34 (ref)
                    u34.Refresh(nil, nil, true);
                end);
            end;
        end;

        function u34.Refresh(u65, p66, p67) -- Line: 323
            -- upvalues: u19 (ref), u21 (ref), u22 (ref), u18 (ref), Status (copy), updateButtons (copy), u5 (copy), renderSnapshot (copy), u20 (ref), u3 (copy), u34 (copy), PanelManager (copy), UltraRollPickerFrame (copy), u17 (ref), u16 (ref), PaidRollFrame (copy)
            if not u19 then
                return false;
            end;

            if u21 then
                u22 = true;

                return false;
            end;

            local v68 = u18;
            u21 = true;
            Status.Text = u65 and "Selecting your UGC..." or "Loading available UGCs...";
            updateButtons();
            local success, result = pcall(function() -- Line: 330
                -- upvalues: u5 (ref), u65 (copy)
                return u5:InvokeServer(u65);
            end);

            if not u19 then
                return false;
            end;

            if success and renderSnapshot(result) then
                if result.Success == true then
                    if p66 and u18 == v68 then
                        local v69 = PanelManager.IsPanelOpen and PanelManager:IsPanelOpen(UltraRollPickerFrame) or not PanelManager.IsPanelOpen and UltraRollPickerFrame.Visible;

                        if v69 then
                            u18 = u18 + 1;

                            if u17 and u16 then
                                PanelManager:OpenPanel(PaidRollFrame);
                            else
                                PanelManager:CloseCurrentPanel();
                            end;
                        end;
                    end;

                    u21 = false;
                    updateButtons();

                    if u22 and u19 then
                        u22 = false;
                        task.defer(function() -- Line: 319
                            -- upvalues: u34 (ref)
                            u34.Refresh(nil, nil, true);
                        end);
                    end;

                    return true;
                end;

                if not p67 then
                    local v70 = result.Message or "That UGC isn\'t available. Please choose another.";
                    Status.Text = v70;
                    u3(v70);
                end;

                u21 = false;
                updateButtons();

                if u22 and u19 then
                    u22 = false;
                    task.defer(function() -- Line: 319
                        -- upvalues: u34 (ref)
                        u34.Refresh(nil, nil, true);
                    end);
                end;

                return false, result.Retryable == true;
            end;

            u20 = false;

            if not p67 then
                Status.Text = "Couldn\'t load the UGCs. Please try again.";
                u3("Couldn\'t load the UGCs. Please try again.");
            end;

            u21 = false;
            updateButtons();

            if u22 and u19 then
                u22 = false;
                task.defer(function() -- Line: 319
                    -- upvalues: u34 (ref)
                    u34.Refresh(nil, nil, true);
                end);
            end;

            return false, true;
        end;

        function u34.Purchase(u71) -- Line: 348
            -- upvalues: u16 (ref), u21 (ref), u20 (ref), u26 (ref), u29 (copy), u23 (ref), u24 (ref), u25 (ref), updateButtons (copy), SpinUI (copy), u6 (copy), u19 (ref), PanelManager (copy), u22 (ref), u34 (copy), Status (copy), u3 (copy)
            if not (u16 and (not u21 and (u20 and (u26 and (u29[u71] and not (u23 and (not u24 or u25 ~= u71))))))) then
                return false;
            end;

            u21 = true;
            updateButtons();
            SpinUI.Parent:SetAttribute("ProductPurchasePromptOpen", true);
            local success, result = pcall(function() -- Line: 354
                -- upvalues: u6 (ref), u71 (copy)
                return u6:InvokeServer(u71);
            end);

            if not u19 then
                return false;
            end;

            if success and (type(result) == "table" and result.Success == true) then
                u23 = true;
                u24 = false;
                PanelManager:CloseCurrentPanel();
                u21 = false;
                updateButtons();

                if u22 and u19 then
                    u22 = false;
                    task.defer(function() -- Line: 319
                        -- upvalues: u34 (ref)
                        u34.Refresh(nil, nil, true);
                    end);
                end;

                return true;
            end;

            SpinUI.Parent:SetAttribute("ProductPurchasePromptOpen", false);
            local v72 = success and (type(result) == "table" and result.Message) or "The purchase prompt failed. Please try again.";
            Status.Text = v72;
            u3(v72);
            u22 = true;
            u21 = false;
            updateButtons();

            if u22 and u19 then
                u22 = false;
                task.defer(function() -- Line: 319
                    -- upvalues: u34 (ref)
                    u34.Refresh(nil, nil, true);
                end);
            end;

            return false;
        end;

        function u34.Open(p73) -- Line: 370
            -- upvalues: u19 (ref), u16 (ref), u34 (copy), UIPageLayout (copy), PageViewport (copy), u18 (ref), fitGrid (copy), PanelManager (copy), PaidRollFrame (copy)
            if not u19 then
                return;
            end;

            if not u16 then
                u34.OpenPicker(false);

                return;
            end;

            if type(p73) == "string" and (p73 == "Ultra" or (p73 == "Golden" or p73 == "Astra")) then
                local Animated = UIPageLayout.Animated;
                UIPageLayout.Animated = false;
                UIPageLayout:JumpTo(PageViewport[p73]);
                UIPageLayout.Animated = Animated;
            end;

            u18 = u18 + 1;
            fitGrid();
            PanelManager:OpenPanel(PaidRollFrame);
            u34.Refresh();
        end;

        function u34.OpenPicker(p74) -- Line: 386
            -- upvalues: u23 (ref), u19 (ref), u18 (ref), u17 (ref), u16 (ref), fitGrid (copy), ScrollingFrame (copy), PanelManager (copy), UltraRollPickerFrame (copy), u21 (ref), u34 (copy)
            if u23 or not u19 then
                return;
            end;

            u18 = u18 + 1;
            local v75;

            if p74 == false then
                v75 = false;
            else
                v75 = u16;
            end;

            u17 = v75;
            fitGrid();
            ScrollingFrame.CanvasPosition = Vector2.zero;
            PanelManager:OpenPanel(UltraRollPickerFrame);

            if not u21 then
                u34.Refresh();
            end;
        end;

        function u34.SetPaidRollsAllowed(p76) -- Line: 396
            -- upvalues: u16 (ref), updateButtons (copy)
            u16 = p76 == true;
            updateButtons();
        end;

        function u34.GetState() -- Line: 401
            -- upvalues: u20 (ref), u21 (ref), u23 (ref), u24 (ref), u25 (ref), u26 (ref), u27 (copy), u16 (ref)
            return {
                Ready = u20,
                Busy = u21,
                PurchasePending = u23,
                CanResumePurchase = u24,
                PendingProductId = u25,
                SelectedAssetId = u26,
                ItemCount = #u27,
                PaidRollsAllowed = u16
            };
        end;

        function u34.Destroy() -- Line: 405
            -- upvalues: u19 (ref), u30 (copy), u32 (copy), u10 (copy), clearCards (copy)
            u19 = false;

            for _, v in u30 do
                v:Disconnect();
            end;

            for _, v in u32 do
                v();
            end;

            for _, v in u10 do
                v();
            end;

            clearCards();
        end;

        PaidRollFrame.UIScale.Scale = 0;
        PaidRollFrame.Visible = false;
        UltraRollPickerFrame.UIScale.Scale = 0;
        UltraRollPickerFrame.Visible = false;
        CardTemplate.Visible = false;
        fitGrid();
        updateButtons();

        local function fitPanels() -- Line: 171
            -- upvalues: fitGrid (copy)
            fitGrid();
        end;

        for _, v in u12 do
            local Button = v.Button;
            local ProductId = v.ProductId;
            table.insert(u32, u4.Bind(Button));
            local v77 = Button.Activated:Connect(function() -- Line: 423
                -- upvalues: u34 (copy), ProductId (copy)
                u34.Purchase(ProductId);
            end);
            table.insert(u30, v77);
        end;

        for i, v in u8 do
            local v78 = u11[i];

            for _, v2 in { v78.SelectUGC, v.topbar.closebutton } do
                table.insert(u32, u4.Bind(v2));
            end;

            local v79 = v78.SelectUGC.Activated:Connect(function() -- Line: 430
                -- upvalues: u34 (copy)
                u34.OpenPicker(true);
            end);
            table.insert(u30, v79);
            local v80 = v.topbar.closebutton.Activated:Connect(function() -- Line: 431
                -- upvalues: PanelManager (copy)
                PanelManager:CloseCurrentPanel();
            end);
            table.insert(u30, v80);
        end;

        table.insert(u32, u4.Bind(UltraRollPickerFrame.topbar.closebutton));

        local function updateNavigationTheme() -- Line: 434
            -- upvalues: UIPageLayout (copy), PaidRollFrame (copy)
            local CurrentPage = UIPageLayout.CurrentPage;

            if CurrentPage then
                CurrentPage = CurrentPage:FindFirstChildWhichIsA("Frame");
            end;

            if not CurrentPage then
                return;
            end;

            local Attribute = CurrentPage:GetAttribute("ArrowTopColor");
            local Attribute2 = CurrentPage:GetAttribute("ArrowBottomColor");
            local Attribute3 = CurrentPage:GetAttribute("ArrowBorderColor");

            if typeof(Attribute) ~= "Color3" or (typeof(Attribute2) ~= "Color3" or typeof(Attribute3) ~= "Color3") then
                return;
            end;

            for _, v in { PaidRollFrame.Previous, PaidRollFrame.Next } do
                v.UIGradient.Color = ColorSequence.new(Attribute, Attribute2);
                v.UIStroke.Color = Attribute3;
            end;
        end;

        local v81 = UIPageLayout:GetPropertyChangedSignal("CurrentPage"):Connect(updateNavigationTheme);
        table.insert(u30, v81);
        updateNavigationTheme();
        local u82 = (-1 / 0);

        local function changePage(p83) -- Line: 448
            -- upvalues: u82 (ref), UIPageLayout (copy)
            local os_clock_ret = os.clock();

            if os_clock_ret - u82 < UIPageLayout.TweenTime then
                return;
            end;

            u82 = os_clock_ret;

            if p83 > 0 then
                UIPageLayout:Next();

                return;
            end;

            UIPageLayout:Previous();
        end;

        for _, v in {
            { PaidRollFrame.Previous, -1 },
            { PaidRollFrame.Next, 1 }
        } do
            table.insert(u32, u4.Bind(v[1]));
            local v85 = v[1].Activated:Connect(function() -- Line: 456
                -- upvalues: v (copy), u82 (ref), UIPageLayout (copy)
                local v84 = v[2];
                local os_clock_ret = os.clock();

                if os_clock_ret - u82 < UIPageLayout.TweenTime then
                    return;
                end;

                u82 = os_clock_ret;

                if v84 > 0 then
                    UIPageLayout:Next();

                    return;
                end;

                UIPageLayout:Previous();
            end);
            table.insert(u30, v85);
        end;

        local v86 = SpinUI:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitPanels);
        table.insert(u30, v86);
        local v87 = ScrollingFrame:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitGrid);
        table.insert(u30, v87);

        if u43 then
            local v88 = u43:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(updateCanvas);
            table.insert(u30, v88);
        end;

        local v90 = UltraRollPickerFrame.topbar.closebutton.Activated:Connect(function() -- Line: 461
            -- upvalues: PanelManager (copy), UltraRollPickerFrame (copy), u18 (ref), u17 (ref), u16 (ref), PaidRollFrame (copy), u34 (copy)
            local v89 = PanelManager.IsPanelOpen and PanelManager:IsPanelOpen(UltraRollPickerFrame) or not PanelManager.IsPanelOpen and UltraRollPickerFrame.Visible;

            if v89 then
                u18 = u18 + 1;

                if u17 and u16 then
                    PanelManager:OpenPanel(PaidRollFrame);
                else
                    PanelManager:CloseCurrentPanel();
                end;
            end;

            task.defer(function() -- Line: 463
                -- upvalues: u34 (ref)
                u34.Refresh(nil, nil, true);
            end);
        end);
        table.insert(u30, v90);
        local v91 = v7.OnClientEvent:Connect(function() -- Line: 465
            -- upvalues: u34 (copy)
            task.defer(function() -- Line: 466
                -- upvalues: u34 (ref)
                u34.Refresh(nil, nil, true);
            end);
        end);
        table.insert(u30, v91);

        if u1.BindSidebar then
            u1.BindSidebar(u34.Open);
        end;

        task.spawn(function() -- Line: 469
            -- upvalues: u34 (copy), u19 (ref)
            for i = 1, 6 do
                local v92, v93 = u34.Refresh(nil, nil, true);

                if v92 or not (u19 and v93) then
                    return;
                end;

                task.wait((math.min(i, 5)));
                local _ = i;
            end;
        end);
        task.spawn(function() -- Line: 478
            -- upvalues: u1 (copy), u2 (copy), u12 (copy), u19 (ref), u29 (copy), updateButtons (copy)
            local v95 = u1.GetProductInfo or function(p94) -- Line: 479
                -- upvalues: u2 (ref)
                return u2:GetProductInfoAsync(p94, Enum.InfoType.Product);
            end;

            for _, v in u12 do
                local Button = v.Button;
                local ProductId = v.ProductId;
                local v96 = false;

                if ProductId > 0 then
                    for i = 1, 3 do
                        local success, result = pcall(v95, ProductId);

                        if not u19 then
                            return;
                        end;

                        if success and (type(result) == "table" and (type(result.PriceInRobux) == "number" and result.IsForSale ~= false)) then
                            Button.text.Text = tostring(result.PriceInRobux) .. utf8.char(57346);
                            u29[ProductId] = true;
                            updateButtons();
                            v96 = true;
                            break;
                        end;

                        local v97;

                        if i < 3 then
                            task.wait(1);
                            v97 = i;
                        else
                            v97 = i;
                        end;
                    end;
                end;

                if not v96 and u19 then
                    Button.text.Text = "Unavailable";
                    updateButtons();
                end;
            end;
        end);

        return u34;
    end
};