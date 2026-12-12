-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
game:GetService("MarketplaceService");
local AvatarEditorService = game:GetService("AvatarEditorService");
local StarterPlayer = game:GetService("StarterPlayer");
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");
local NotificationSystem = require(StarterPlayer.StarterPlayerScripts:WaitForChild("NotificationSystem"));
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local FormatNumber = require(ReplicatedStorage:WaitForChild("FormatNumber"));
local PurchaseFromGemShop = ReplicatedStorage:WaitForChild("PurchaseFromGemShop");
local u1 = {
    GEMS_PER_ROBUX = 0,
    ITEMS_PER_BATCH = 60,
    MAX_PAGE_ADVANCES = 15,
    ASSET_TYPES = {
        Enum.AvatarAssetType.Hat,
        Enum.AvatarAssetType.HairAccessory,
        Enum.AvatarAssetType.FaceAccessory,
        Enum.AvatarAssetType.NeckAccessory,
        Enum.AvatarAssetType.ShoulderAccessory,
        Enum.AvatarAssetType.FrontAccessory,
        Enum.AvatarAssetType.BackAccessory,
        Enum.AvatarAssetType.WaistAccessory
    },
    SORT_TYPE = Enum.CatalogSortType.Relevance
};
local script_Parent = script.Parent;
local shopFrame = script_Parent:WaitForChild("shopFrame");
local topbar = shopFrame:WaitForChild("topbar");
local close = topbar:WaitForChild("close");
local grid = shopFrame:WaitForChild("items"):WaitForChild("grid");
local ItemTemplate = grid:WaitForChild("ItemTemplate");
local LoadMoreCard = grid:WaitForChild("LoadMoreCard");
local label = LoadMoreCard:WaitForChild("label");
local searchBar = topbar:WaitForChild("searchBar");
local input = searchBar:WaitForChild("input");
local mode = searchBar:WaitForChild("mode");
local label2 = mode:WaitForChild("label");
local go = searchBar:WaitForChild("go");
local u2 = "Name";
local u3 = nil;
local u4 = false;
local u5 = false;
local u6 = false;
local u7 = 0;
local u8 = {};

local function isValidItem(p9) -- Line: 67
    if p9.ItemType ~= "Asset" then
        return false;
    end;

    local Price = p9.Price;

    if type(Price) ~= "number" or Price <= 0 then
        return false;
    end;

    local ItemRestrictions = p9.ItemRestrictions;

    if ItemRestrictions then
        for _, v in ipairs(ItemRestrictions) do
            if v == "Collectible" and p9.HasResellers == true then
                print("Excluded item", p9);

                return false;
            end;
        end;
    end;

    return true;
end;

local function buildParams(p10) -- Line: 90
    -- upvalues: u1 (copy)
    local CatalogSearchParams_new_ret = CatalogSearchParams.new();
    CatalogSearchParams_new_ret.AssetTypes = u1.ASSET_TYPES;
    CatalogSearchParams_new_ret.SortType = u1.SORT_TYPE;
    CatalogSearchParams_new_ret.Limit = 30;

    if p10 and p10 ~= "" then
        CatalogSearchParams_new_ret.SearchKeyword = p10;
    end;

    return CatalogSearchParams_new_ret;
end;

local function ensurePages(p11) -- Line: 102
    -- upvalues: u3 (ref), u1 (copy), AvatarEditorService (copy)
    if u3 and not p11 then
        return true;
    end;

    local CatalogSearchParams_new_ret = CatalogSearchParams.new();
    CatalogSearchParams_new_ret.AssetTypes = u1.ASSET_TYPES;
    CatalogSearchParams_new_ret.SortType = u1.SORT_TYPE;
    CatalogSearchParams_new_ret.Limit = 30;

    if p11 and p11 ~= "" then
        CatalogSearchParams_new_ret.SearchKeyword = p11;
    end;

    for i = 1, 5 do
        local success, result = pcall(function() -- Line: 110
            -- upvalues: AvatarEditorService (ref), CatalogSearchParams_new_ret (copy)
            return AvatarEditorService:SearchCatalogAsync(CatalogSearchParams_new_ret);
        end);

        if success then
            u3 = result;

            return true;
        end;

        task.wait(1);
        local _ = i;
    end;

    return false;
end;

local function fetchNextBatch(p12) -- Line: 125
    -- upvalues: ensurePages (copy), u1 (copy), u3 (ref), isValidItem (copy), u4 (ref)
    if not ensurePages(p12) then
        return {};
    end;

    local v13 = {};
    local v14 = 0;

    while #v13 < u1.ITEMS_PER_BATCH do
        local success, result = pcall(function() -- Line: 134
            -- upvalues: u3 (ref)
            return u3:GetCurrentPage();
        end);

        if success and result then
            for _, v in ipairs(result) do
                if isValidItem(v) then
                    table.insert(v13, v);

                    if #v13 >= u1.ITEMS_PER_BATCH then
                        break;
                    end;
                end;
            end;
        end;

        if #v13 >= u1.ITEMS_PER_BATCH then
            break;
        end;

        if u3.IsFinished then
            u4 = true;

            return v13;
        end;

        v14 = v14 + 1;

        if u1.MAX_PAGE_ADVANCES < v14 or not pcall(function() -- Line: 163
            -- upvalues: u3 (ref)
            u3:AdvanceToNextPageAsync();
        end) then
            break;
        end;
    end;

    return v13;
end;

local u15 = (-1 / 0);

local function createCard(u16) -- Line: 175
    -- upvalues: ItemTemplate (copy), u7 (ref), FormatNumber (copy), u1 (copy), u8 (copy), u15 (ref), NotificationSystem (copy), PurchaseFromGemShop (copy), grid (copy)
    local v17 = ItemTemplate:Clone();
    v17.Name = tostring(u16.Id);
    v17.Visible = true;
    v17.LayoutOrder = u7;
    u7 = u7 + 1;
    v17.preview.Image = "rbxthumb://type=Asset&id=" .. u16.Id .. "&w=150&h=150";
    v17.itemName.Text = u16.Name;
    v17.priceRow.priceText.Text = " " .. FormatNumber(u16.Price);
    local math_floor_ret = math.floor(u16.Price * u1.GEMS_PER_ROBUX);
    v17.gemRow.gemAmount.Text = "+" .. FormatNumber(math_floor_ret);
    u8[u16.Id] = math_floor_ret;
    v17.buy.Activated:Connect(function() -- Line: 190
        -- upvalues: u15 (ref), NotificationSystem (ref), PurchaseFromGemShop (ref), u16 (copy)
        if u15 + 3 > time() then
            NotificationSystem:SendNotification("Please wait a few seconds.", 3);

            return;
        end;

        u15 = time();
        local v18 = PurchaseFromGemShop:InvokeServer(u16.Id);

        if v18 then
            NotificationSystem:SendNotification(v18, 3);
        end;
    end);
    v17.Parent = grid;
end;

local function setLoadMoreState(p19, p20) -- Line: 205
    -- upvalues: label (copy), LoadMoreCard (copy)
    label.Text = p19;
    LoadMoreCard.Active = p20;
    LoadMoreCard.AutoButtonColor = p20;
end;

local function clearGrid() -- Line: 211
    -- upvalues: grid (copy), ItemTemplate (copy), u7 (ref)
    for _, child in ipairs(grid:GetChildren()) do
        if child:IsA("Frame") and child ~= ItemTemplate then
            child:Destroy();
        end;
    end;

    u7 = 0;
end;

local function loadMore() -- Line: 220
    -- upvalues: u5 (ref), u4 (ref), label (copy), LoadMoreCard (copy), fetchNextBatch (copy), createCard (copy), u7 (ref)
    if u5 or u4 then
        return;
    end;

    u5 = true;
    label.Text = "Loading...";
    LoadMoreCard.Active = false;
    LoadMoreCard.AutoButtonColor = false;
    local v21 = fetchNextBatch();

    for _, v in ipairs(v21) do
        createCard(v);
    end;

    LoadMoreCard.LayoutOrder = u7 + 1;

    if u4 then
        label.Text = "No more items";
        LoadMoreCard.Active = false;
        LoadMoreCard.AutoButtonColor = false;
    else
        label.Text = "Load More ↓";
        LoadMoreCard.Active = true;
        LoadMoreCard.AutoButtonColor = true;
    end;

    u5 = false;
end;

local function doSearch() -- Line: 244
    -- upvalues: input (copy), clearGrid (copy), u3 (ref), u4 (ref), loadMore (copy), u2 (ref), label (copy), LoadMoreCard (copy), AvatarEditorService (copy), isValidItem (copy), createCard (copy), u7 (ref), u5 (ref), fetchNextBatch (copy)
    local Text = input.Text;
    clearGrid();
    u3 = nil;
    u4 = false;

    if Text == "" then
        loadMore();

        return;
    end;

    if u2 ~= "Id" then
        u5 = true;
        label.Text = "Loading...";
        LoadMoreCard.Active = false;
        LoadMoreCard.AutoButtonColor = false;
        local v22 = fetchNextBatch(Text);

        for _, v in ipairs(v22) do
            createCard(v);
        end;

        LoadMoreCard.LayoutOrder = u7 + 1;

        if #v22 == 0 then
            label.Text = "No items found";
            LoadMoreCard.Active = false;
            LoadMoreCard.AutoButtonColor = false;
        elseif u4 then
            label.Text = "No more items";
            LoadMoreCard.Active = false;
            LoadMoreCard.AutoButtonColor = false;
        else
            label.Text = "Load More ↓";
            LoadMoreCard.Active = true;
            LoadMoreCard.AutoButtonColor = true;
        end;

        u5 = false;

        return;
    end;

    u4 = true;
    local u23 = tonumber(Text);

    if not u23 then
        label.Text = "No item found with this ID";
        LoadMoreCard.Active = false;
        LoadMoreCard.AutoButtonColor = false;

        return;
    end;

    local success, result = pcall(function() -- Line: 262
        -- upvalues: AvatarEditorService (ref), u23 (copy)
        return AvatarEditorService:GetItemDetailsAsync(u23, Enum.AvatarItemType.Asset);
    end);

    if not (success and (result and isValidItem(result))) then
        label.Text = "No item found with this ID";
        LoadMoreCard.Active = false;
        LoadMoreCard.AutoButtonColor = false;

        return;
    end;

    createCard(result);
    LoadMoreCard.LayoutOrder = u7 + 1;
    label.Text = "No more items";
    LoadMoreCard.Active = false;
    LoadMoreCard.AutoButtonColor = false;
end;

mode.MouseButton1Click:Connect(function() -- Line: 291
    -- upvalues: u2 (ref), label2 (copy)
    u2 = u2 == "Name" and "Id" or "Name";
    label2.Text = "Mode: " .. u2;
end);
go.MouseButton1Click:Connect(doSearch);
input.FocusLost:Connect(function(p24) -- Line: 297
    -- upvalues: doSearch (copy)
    if p24 then
        doSearch();
    end;
end);
LoadMoreCard.MouseButton1Click:Connect(loadMore);
close.MouseButton1Click:Connect(function() -- Line: 305
    -- upvalues: script_Parent (copy)
    script_Parent.Enabled = false;
end);
PlayerGui:WaitForChild("Sidebar"):WaitForChild("Frame"):WaitForChild("GemShopSlot"):WaitForChild("GemShop").MouseButton1Click:Connect(function() -- Line: 313
    -- upvalues: script_Parent (copy), u6 (ref), loadMore (copy)
    script_Parent.Enabled = not script_Parent.Enabled;

    if script_Parent.Enabled and not u6 then
        u6 = true;
        loadMore();
    end;
end);