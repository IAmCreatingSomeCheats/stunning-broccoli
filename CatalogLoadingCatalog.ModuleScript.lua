-- Decompiled with Potassium's decompiler.

local HttpService = game:GetService("HttpService");
local v1 = {};

local function validId(p2) -- Line: 13
    local v3;

    if type(p2) == "number" and p2 > 0 then
        v3 = p2 % 1 == 0;
    else
        v3 = false;
    end;

    return v3;
end;

function v1.GetItems(p4: table, p5: any) -- Line: 18
    local u6 = {};
    local u7 = {};

    local function add(p8: any, p9: string) -- Line: 21
        -- upvalues: u7 (copy), u6 (copy)
        local v10;

        if type(p8) == "number" and p8 > 0 then
            v10 = p8 % 1 == 0;
        else
            v10 = false;
        end;

        if not v10 then
            return;
        end;

        local v11 = (p9 == "BundleThumbnail" and "Bundle:" or "Asset:") .. tostring(p8);

        if u7[v11] then
            return;
        end;

        u7[v11] = true;
        table.insert(u6, {
            Key = v11,
            AssetId = p8,
            ThumbnailType = p9
        });
    end;

    for i, v in p4 do
        local v12 = v.ugcId or i;
        local v13;

        if type(v12) == "number" and v12 > 0 then
            v13 = v12 % 1 == 0;
        else
            v13 = false;
        end;

        if v13 then
            local v14 = "Asset:" .. tostring(v12);

            if not u7[v14] then
                u7[v14] = true;
                table.insert(u6, {
                    ThumbnailType = "Asset",
                    Key = v14,
                    AssetId = v12
                });
            end;
        end;
    end;

    for i, v in p5.RobloxAssets or {} do
        if v then
            local v15;

            if type(i) == "number" and i > 0 then
                v15 = i % 1 == 0;
            else
                v15 = false;
            end;

            if v15 then
                local v16 = "Asset:" .. tostring(i);

                if not u7[v16] then
                    u7[v16] = true;
                    table.insert(u6, {
                        ThumbnailType = "Asset",
                        Key = v16,
                        AssetId = i
                    });
                end;
            end;
        end;
    end;

    for i in p5.Bundles or {} do
        local v17;

        if type(i) == "number" and i > 0 then
            v17 = i % 1 == 0;
        else
            v17 = false;
        end;

        if v17 then
            local v18 = "Bundle:" .. tostring(i);

            if not u7[v18] then
                u7[v18] = true;
                table.insert(u6, {
                    ThumbnailType = "BundleThumbnail",
                    Key = v18,
                    AssetId = i
                });
            end;
        end;
    end;

    table.sort(u6, function(p19, p20) -- Line: 48
        return p19.Key < p20.Key;
    end);

    return u6;
end;

function v1.ReadPublishedThumbnails(p21) -- Line: 54
    -- upvalues: HttpService (copy)
    if type(p21) ~= "string" then
        return nil;
    end;

    local success, result = pcall(HttpService.JSONDecode, HttpService, p21);

    if not success or type(result) ~= "table" then
        return nil;
    end;

    local v22 = {};
    local v23 = {};

    for _, v in result do
        if type(v) ~= "table" then
            return nil;
        end;

        local AssetId = v.AssetId;
        local v24;

        if type(AssetId) == "number" and AssetId > 0 then
            v24 = AssetId % 1 == 0;
        else
            v24 = false;
        end;

        if not (v24 and (v.ThumbnailType == "Asset" or v.ThumbnailType == "BundleThumbnail")) then
            return nil;
        end;

        local v25 = (v.ThumbnailType == "BundleThumbnail" and "Bundle:" or "Asset:") .. tostring(v.AssetId);

        if v.Key ~= v25 or v22[v25] then
            return nil;
        end;

        v22[v25] = true;
        table.insert(v23, {
            Key = v25,
            AssetId = v.AssetId,
            ThumbnailType = v.ThumbnailType
        });
    end;

    return v23;
end;

return v1;