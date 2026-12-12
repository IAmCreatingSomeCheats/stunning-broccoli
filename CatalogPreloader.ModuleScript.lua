-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local ReplicatedFirst = game:GetService("ReplicatedFirst");
local StarterGui = game:GetService("StarterGui");
local ContentProvider = game:GetService("ContentProvider");
local TweenService = game:GetService("TweenService");
local CatalogLoadingCatalog = require(ReplicatedStorage:WaitForChild("CatalogLoadingCatalog"));
local CatalogLoadingConfig = require(ReplicatedStorage:WaitForChild("CatalogLoadingConfig"));
local u1 = {
    Started = false,
    Released = false,
    Completed = false
};
local BindableEvent = Instance.new("BindableEvent");
local u2 = nil;
local u3 = 0;
local u4 = 0;
local u5 = 0;
local u6 = {};
local u7 = 0;
local u8 = {};
local u9 = nil;

function u1.GetThumbnail(p10: number, p11: string?) -- Line: 38
    -- upvalues: CatalogLoadingConfig (copy)
    return string.format("rbxthumb://type=%s&id=%d&w=%d&h=%d", p11 or "Asset", p10, CatalogLoadingConfig.ThumbnailSize, CatalogLoadingConfig.ThumbnailSize);
end;

local function setProgress(p12: string) -- Line: 42
    -- upvalues: u4 (ref), u3 (ref), ReplicatedFirst (copy), u5 (ref), u2 (ref), u1 (copy)
    local v13 = u4 <= 0 and 0 or u3 / u4;
    ReplicatedFirst:SetAttribute("CatalogLoadingImages", u3);
    ReplicatedFirst:SetAttribute("CatalogLoadingTotal", u4);
    ReplicatedFirst:SetAttribute("CatalogLoadingFailures", u5);
    local v14 = u2;

    if v14 and not u1.Released then
        v14.Status.Text = p12;
        v14.Fill.Size = UDim2.fromScale(math.clamp(v13, 0, 1), 1);
        v14.Percent.Text = string.format("%d%%", (math.floor(v13 * 100 + 0.5)));
    end;
end;

local function markFailure(p15: string) -- Line: 56
    -- upvalues: u6 (copy), u5 (ref)
    if not u6[p15] then
        u6[p15] = true;
        u5 = u5 + 1;
    end;
end;

local function release(p16: boolean) -- Line: 63
    -- upvalues: u1 (copy), ReplicatedFirst (copy), u8 (copy), u9 (ref), u2 (ref), BindableEvent (copy)
    if u1.Released then
        return;
    end;

    u1.Released = true;
    ReplicatedFirst:SetAttribute("CatalogLoadingReleased", true);
    ReplicatedFirst:SetAttribute("CatalogLoadingSkipped", p16);

    for _, v in u8 do
        v:Disconnect();
    end;

    table.clear(u8);

    if u9 then
        u9:Cancel();
        u9 = nil;
    end;

    if u2 then
        u2.Screen.Enabled = false;
    end;

    BindableEvent:Fire();
end;

local function connectSkip(u17: table) -- Line: 84
    -- upvalues: u9 (ref), TweenService (copy), u8 (copy), release (copy)
    local u18 = false;
    local u19 = false;

    local function animateButton() -- Line: 87
        -- upvalues: u9 (ref), u19 (ref), u18 (ref), TweenService (ref), u17 (copy)
        if u9 then
            u9:Cancel();
        end;

        u9 = TweenService:Create(u17.ButtonScale, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Scale = u19 and 0.94 or (u18 and 1.04 or 1)
        });
        u9:Play();
    end;

    table.insert(u8, u17.Skip.MouseEnter:Connect(function() -- Line: 95
        -- upvalues: u18 (ref), animateButton (copy)
        u18 = true;
        animateButton();
    end));
    table.insert(u8, u17.Skip.MouseLeave:Connect(function() -- Line: 99
        -- upvalues: u18 (ref), u19 (ref), animateButton (copy)
        u18 = false;
        u19 = false;
        animateButton();
    end));
    table.insert(u8, u17.Skip.InputBegan:Connect(function(p20: userdata) -- Line: 104
        -- upvalues: u19 (ref), animateButton (copy)
        if p20.UserInputType == Enum.UserInputType.MouseButton1 or p20.UserInputType == Enum.UserInputType.Touch then
            u19 = true;
            animateButton();
        end;
    end));
    table.insert(u8, u17.Skip.InputEnded:Connect(function(p21: userdata) -- Line: 110
        -- upvalues: u19 (ref), animateButton (copy)
        if p21.UserInputType == Enum.UserInputType.MouseButton1 or p21.UserInputType == Enum.UserInputType.Touch then
            u19 = false;
            animateButton();
        end;
    end));
    table.insert(u8, u17.Skip.Activated:Connect(function() -- Line: 116
        -- upvalues: release (ref)
        release(true);
    end));
end;

local function collectImages() -- Line: 121
    -- upvalues: StarterGui (copy), ReplicatedStorage (copy), CatalogLoadingConfig (copy), CatalogLoadingCatalog (copy), u1 (copy), u6 (copy), u5 (ref)
    local u22 = {};
    local u23 = {};

    local function add(p24: string) -- Line: 124
        -- upvalues: u23 (copy), u22 (copy)
        if p24 ~= "" and (p24 ~= "rbxassetid://0" and not u23[p24]) then
            u23[p24] = true;
            table.insert(u22, p24);
        end;
    end;

    for _, descendant in StarterGui:GetDescendants() do
        if descendant:IsA("ImageLabel") then
            local Image = descendant.Image;

            if Image ~= "" and (Image ~= "rbxassetid://0" and not u23[Image]) then
                u23[Image] = true;
                table.insert(u22, Image);
            end;
        elseif descendant:IsA("ImageButton") then
            local Image = descendant.Image;

            if Image ~= "" and (Image ~= "rbxassetid://0" and not u23[Image]) then
                u23[Image] = true;
                table.insert(u22, Image);
            end;

            local HoverImage = descendant.HoverImage;

            if HoverImage ~= "" and (HoverImage ~= "rbxassetid://0" and not u23[HoverImage]) then
                u23[HoverImage] = true;
                table.insert(u22, HoverImage);
            end;

            local PressedImage = descendant.PressedImage;

            if PressedImage ~= "" and (PressedImage ~= "rbxassetid://0" and not u23[PressedImage]) then
                u23[PressedImage] = true;
                table.insert(u22, PressedImage);
            end;
        end;
    end;

    local v25 = ReplicatedStorage:WaitForChild(CatalogLoadingConfig.ThumbnailFolderName, CatalogLoadingConfig.ThumbnailWaitSeconds);

    if v25 then
        v25 = CatalogLoadingCatalog.ReadPublishedThumbnails(v25:GetAttribute("Thumbnails"));
    end;

    if v25 then
        for _, v in v25 do
            local Thumbnail = u1.GetThumbnail(v.AssetId, v.ThumbnailType);

            if Thumbnail ~= "" and (Thumbnail ~= "rbxassetid://0" and not u23[Thumbnail]) then
                u23[Thumbnail] = true;
                table.insert(u22, Thumbnail);
            end;
        end;

        return u22;
    end;

    if not u6.thumbnails then
        u6.thumbnails = true;
        u5 = u5 + 1;
    end;

    return u22;
end;

local function preloadImageBatch(p26: table, p27: number, p28: number) -- Line: 153
    -- upvalues: ContentProvider (copy), u6 (copy), u5 (ref)
    local u29 = {};

    for i = p27, p28 do
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Image = p26[i];
        table.insert(u29, ImageLabel);
        local _ = i;
    end;

    local success, result = pcall(function() -- Line: 160
        -- upvalues: ContentProvider (ref), u29 (copy), u6 (ref), u5 (ref)
        ContentProvider:PreloadAsync(u29, function(p30: string, p31: any) -- Line: 161
            -- upvalues: u6 (ref), u5 (ref)
            if p31 ~= Enum.AssetFetchStatus.Success and not u6[p30] then
                u6[p30] = true;
                u5 = u5 + 1;
            end;
        end);
    end);

    for _, v in u29 do
        v:Destroy();
    end;

    if not success then
        for i = p27, p28 do
            local v32 = p26[i];
            local v33;

            if u6[v32] then
                v33 = i;
            else
                u6[v32] = true;
                u5 = u5 + 1;
                v33 = i;
            end;
        end;

        warn("Image preload request failed: " .. tostring(result));
    end;
end;

local function preloadImages() -- Line: 178
    -- upvalues: collectImages (copy), u4 (ref), setProgress (copy), CatalogLoadingConfig (copy), preloadImageBatch (copy), u3 (ref), u6 (copy), u5 (ref), u1 (copy), ReplicatedFirst (copy), u7 (ref), release (copy)
    local success, result = pcall(function() -- Line: 179
        -- upvalues: collectImages (ref), u4 (ref), setProgress (ref), CatalogLoadingConfig (ref), preloadImageBatch (ref), u3 (ref)
        local v34 = collectImages();
        u4 = #v34;
        setProgress("Loading images...");

        for i = 1, u4, CatalogLoadingConfig.ImageBatchSize do
            local math_min_ret = math.min(i + CatalogLoadingConfig.ImageBatchSize - 1, u4);
            preloadImageBatch(v34, i, math_min_ret);
            u3 = math_min_ret;
            setProgress(string.format("Loading images (%d/%d)", u3, u4));
            local _ = i;
        end;
    end);

    if not success then
        warn("Image preload could not finish: " .. tostring(result));

        if not u6.images then
            u6.images = true;
            u5 = u5 + 1;
        end;
    end;

    u1.Completed = true;
    ReplicatedFirst:SetAttribute("CatalogLoadingCompleted", true);
    setProgress(u5 > 0 and "Ready! Some images will load as you play." or "Ready to roll!");
    local v35 = CatalogLoadingConfig.MinimumScreenSeconds - (os.clock() - u7);

    if v35 > 0 and not u1.Released then
        task.wait(v35);
    end;

    release(false);
end;

function u1.Start() -- Line: 204
    -- upvalues: u1 (copy), u7 (ref), ReplicatedFirst (copy), CatalogLoadingConfig (copy), release (copy), Players (copy), u2 (ref), connectSkip (copy), setProgress (copy), preloadImages (copy)
    if u1.Started then
        return;
    end;

    u1.Started = true;
    u7 = os.clock();
    ReplicatedFirst:SetAttribute("CatalogLoadingReleased", false);
    ReplicatedFirst:SetAttribute("CatalogLoadingCompleted", false);
    task.delay(CatalogLoadingConfig.AutomaticSkipSeconds, function() -- Line: 212
        -- upvalues: u1 (ref), release (ref)
        if not u1.Released then
            release(true);
        end;
    end);
    local LocalPlayer = Players.LocalPlayer;
    assert(LocalPlayer, "CatalogPreloader must run on the client.");
    local CatalogLoadingScreen = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("CatalogLoadingScreen", 20);

    if not (CatalogLoadingScreen and CatalogLoadingScreen:IsA("ScreenGui")) then
        warn("The authored CatalogLoadingScreen was not found.");
        ReplicatedFirst:RemoveDefaultLoadingScreen();
        release(true);

        return;
    end;

    local Cover = CatalogLoadingScreen:FindFirstChild("Cover");

    if Cover then
        Cover = Cover:FindFirstChild("Content");
    end;

    local v36;

    if Cover then
        v36 = Cover:FindFirstChild("ProgressBar");
    else
        v36 = Cover;
    end;

    local v37;

    if Cover then
        v37 = Cover:FindFirstChild("Skip");
    else
        v37 = Cover;
    end;

    if Cover then
        Cover = Cover:FindFirstChild("Status");
    end;

    local v38;

    if v36 then
        v38 = v36:FindFirstChild("Fill");
    else
        v38 = v36;
    end;

    if v36 then
        v36 = v36:FindFirstChild("Percent");
    end;

    local v39;

    if v37 then
        v39 = v37:FindFirstChild("ButtonScale");
    else
        v39 = v37;
    end;

    if not (v37 and (v37:IsA("TextButton") and (Cover and (Cover:IsA("TextLabel") and (v38 and (v38:IsA("Frame") and (v36 and (v36:IsA("TextLabel") and (v39 and v39:IsA("UIScale")))))))))) then
        warn("The authored CatalogLoadingScreen is incomplete.");
        CatalogLoadingScreen.Enabled = false;
        ReplicatedFirst:RemoveDefaultLoadingScreen();
        release(true);

        return;
    end;

    u2 = {
        Screen = CatalogLoadingScreen,
        Status = Cover,
        Fill = v38,
        Percent = v36,
        Skip = v37,
        ButtonScale = v39
    };

    if u1.Released then
        CatalogLoadingScreen.Enabled = false;
        ReplicatedFirst:RemoveDefaultLoadingScreen();

        return;
    end;

    CatalogLoadingScreen.Enabled = true;
    connectSkip(u2);
    setProgress("Loading images...");
    ReplicatedFirst:RemoveDefaultLoadingScreen();
    task.spawn(preloadImages);
end;

function u1.WaitUntilReleased() -- Line: 265
    -- upvalues: u1 (copy), BindableEvent (copy)
    u1.Start();

    while not u1.Released do
        BindableEvent.Event:Wait();
    end;
end;

return u1;