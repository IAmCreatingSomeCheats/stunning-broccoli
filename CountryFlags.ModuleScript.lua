-- Decompiled with Potassium's decompiler.

local u1 = {};
local Flags = game:GetService("ReplicatedStorage"):WaitForChild("Flags");
u1.Countries = {
    {
        Name = "Albania",
        Abbreviation = "AL"
    },
    {
        Name = "Algeria",
        Abbreviation = "DZ"
    },
    {
        Name = "Argentina",
        Abbreviation = "AR"
    },
    {
        Name = "Armenia",
        Abbreviation = "AM"
    },
    {
        Name = "Australia",
        Abbreviation = "AU"
    },
    {
        Name = "Austria",
        Abbreviation = "AT"
    },
    {
        Name = "Azerbaijan",
        Abbreviation = "AZ"
    },
    {
        Name = "Bangladesh",
        Abbreviation = "BD"
    },
    {
        Name = "Belarus",
        Abbreviation = "BY"
    },
    {
        Name = "Belgium",
        Abbreviation = "BE"
    },
    {
        Name = "Bosnia and Herzegovina",
        Abbreviation = "BA"
    },
    {
        Name = "Brazil",
        Abbreviation = "BR"
    },
    {
        Name = "Bulgaria",
        Abbreviation = "BG"
    },
    {
        Name = "Canada",
        Abbreviation = "CA"
    },
    {
        Name = "Chile",
        Abbreviation = "CL"
    },
    {
        Name = "China",
        Abbreviation = "CN"
    },
    {
        Name = "Colombia",
        Abbreviation = "CO"
    },
    {
        Name = "Costa Rica",
        Abbreviation = "CR"
    },
    {
        Name = "Croatia",
        Abbreviation = "HR"
    },
    {
        Name = "Cuba",
        Abbreviation = "CU"
    },
    {
        Name = "Cyprus",
        Abbreviation = "CY"
    },
    {
        Name = "Czechia",
        Abbreviation = "CZ"
    },
    {
        Name = "Denmark",
        Abbreviation = "DK"
    },
    {
        Name = "Dominican Republic",
        Abbreviation = "DO"
    },
    {
        Name = "Egypt",
        Abbreviation = "EG"
    },
    {
        Name = "Estonia",
        Abbreviation = "EE"
    },
    {
        Name = "Ethiopia",
        Abbreviation = "ET"
    },
    {
        Name = "Finland",
        Abbreviation = "FI"
    },
    {
        Name = "France",
        Abbreviation = "FR"
    },
    {
        Name = "Georgia",
        Abbreviation = "GE"
    },
    {
        Name = "Germany",
        Abbreviation = "DE"
    },
    {
        Name = "Ghana",
        Abbreviation = "GH"
    },
    {
        Name = "Greece",
        Abbreviation = "GR"
    },
    {
        Name = "Hungary",
        Abbreviation = "HU"
    },
    {
        Name = "Iceland",
        Abbreviation = "IS"
    },
    {
        Name = "India",
        Abbreviation = "IN"
    },
    {
        Name = "Indonesia",
        Abbreviation = "ID"
    },
    {
        Name = "Iran",
        Abbreviation = "IR"
    },
    {
        Name = "Iraq",
        Abbreviation = "IQ"
    },
    {
        Name = "Ireland",
        Abbreviation = "IE"
    },
    {
        Name = "Israel",
        Abbreviation = "IL"
    },
    {
        Name = "Italy",
        Abbreviation = "IT"
    },
    {
        Name = "Jamaica",
        Abbreviation = "JM"
    },
    {
        Name = "Japan",
        Abbreviation = "JP"
    },
    {
        Name = "Jordan",
        Abbreviation = "JO"
    },
    {
        Name = "Kenya",
        Abbreviation = "KE"
    },
    {
        Name = "Latvia",
        Abbreviation = "LV"
    },
    {
        Name = "Lebanon",
        Abbreviation = "LB"
    },
    {
        Name = "Lithuania",
        Abbreviation = "LT"
    },
    {
        Name = "Luxembourg",
        Abbreviation = "LU"
    },
    {
        Name = "Madagascar",
        Abbreviation = "MG"
    },
    {
        Name = "Malaysia",
        Abbreviation = "MY"
    },
    {
        Name = "Malta",
        Abbreviation = "MT"
    },
    {
        Name = "Mexico",
        Abbreviation = "MX"
    },
    {
        Name = "Moldova",
        Abbreviation = "MD"
    },
    {
        Name = "Monaco",
        Abbreviation = "MC"
    },
    {
        Name = "Mongolia",
        Abbreviation = "MN"
    },
    {
        Name = "Montenegro",
        Abbreviation = "ME"
    },
    {
        Name = "Morocco",
        Abbreviation = "MA"
    },
    {
        Name = "Nepal",
        Abbreviation = "NP"
    },
    {
        Name = "Netherlands",
        Abbreviation = "NL"
    },
    {
        Name = "New Zealand",
        Abbreviation = "NZ"
    },
    {
        Name = "Nigeria",
        Abbreviation = "NG"
    },
    {
        Name = "North Korea",
        Abbreviation = "KP"
    },
    {
        Name = "North Macedonia",
        Abbreviation = "MK"
    },
    {
        Name = "Norway",
        Abbreviation = "NO"
    },
    {
        Name = "Pakistan",
        Abbreviation = "PK"
    },
    {
        Name = "Palestine",
        Abbreviation = "PS"
    },
    {
        Name = "Panama",
        Abbreviation = "PA"
    },
    {
        Name = "Peru",
        Abbreviation = "PE"
    },
    {
        Name = "Philippines",
        Abbreviation = "PH"
    },
    {
        Name = "Poland",
        Abbreviation = "PL"
    },
    {
        Name = "Portugal",
        Abbreviation = "PT"
    },
    {
        Name = "Qatar",
        Abbreviation = "QA"
    },
    {
        Name = "Romania",
        Abbreviation = "RO"
    },
    {
        Name = "Russia",
        Abbreviation = "RU"
    },
    {
        Name = "Saudi Arabia",
        Abbreviation = "SA"
    },
    {
        Name = "Serbia",
        Abbreviation = "RS"
    },
    {
        Name = "Singapore",
        Abbreviation = "SG"
    },
    {
        Name = "Slovakia",
        Abbreviation = "SK"
    },
    {
        Name = "Slovenia",
        Abbreviation = "SI"
    },
    {
        Name = "South Africa",
        Abbreviation = "ZA"
    },
    {
        Name = "South Korea",
        Abbreviation = "KR"
    },
    {
        Name = "Spain",
        Abbreviation = "ES"
    },
    {
        Name = "Sri Lanka",
        Abbreviation = "LK"
    },
    {
        Name = "Sweden",
        Abbreviation = "SE"
    },
    {
        Name = "Switzerland",
        Abbreviation = "CH"
    },
    {
        Name = "Taiwan",
        Abbreviation = "TW"
    },
    {
        Name = "Tanzania",
        Abbreviation = "TZ"
    },
    {
        Name = "Thailand",
        Abbreviation = "TH"
    },
    {
        Name = "Tunisia",
        Abbreviation = "TN"
    },
    {
        Name = "Turkey",
        Abbreviation = "TR"
    },
    {
        Name = "Ukraine",
        Abbreviation = "UA"
    },
    {
        Name = "United Arab Emirates",
        Abbreviation = "AE"
    },
    {
        Name = "United Kingdom",
        Abbreviation = "GB"
    },
    {
        Name = "United States",
        Abbreviation = "US"
    },
    {
        Name = "Uruguay",
        Abbreviation = "UY"
    },
    {
        Name = "Venezuela",
        Abbreviation = "VE"
    },
    {
        Name = "Vietnam",
        Abbreviation = "VN"
    }
};
local u2 = {};

for _, child in Flags:GetChildren() do
    if child:IsA("Decal") then
        u2[string.lower(child.Name)] = child;
    end;
end;

for i = #u1.Countries, 1, -1 do
    local v3 = u1.Countries[i];
    v3.Abbreviation = string.lower(v3.Abbreviation);
    local v4;

    if u2[v3.Abbreviation] then
        v4 = i;
    else
        table.remove(u1.Countries, i);
        v4 = i;
    end;
end;

function u1.GetRandomCountry(p5, p6) -- Line: 126
    -- upvalues: u1 (copy), u2 (copy)
    local v7 = {};

    for _, v in u1.Countries do
        local v8 = false;

        if type(p6) == "string" then
            v8 = string.lower(p6) == v.Abbreviation and true or p6 == v.Name;
        elseif type(p6) == "table" then
            v8 = p6[v.Abbreviation] or p6[v.Name];
        end;

        if not v8 then
            table.insert(v7, v);
        end;
    end;

    assert(#v7 > 0, "CountryFlags: no countries remain after exclusions");
    local v9 = v7[math.random(1, #v7)];

    return v9.Name, v9.Abbreviation, u2[v9.Abbreviation];
end;

return u1;