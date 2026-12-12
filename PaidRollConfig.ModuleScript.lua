-- Decompiled with Potassium's decompiler.

local u1 = {
    MaxBonusBatch = 10,
    PageTweenSeconds = 0.38,
    Rolls = require(script.Parent:WaitForChild("PaidRollRewardModel")).Compile({
        Ultra = {
            Title = "Ultra Roll",
            Rewards = { {
                    Id = "Gems50K",
                    Weight = 65,
                    Items = { {
                            Type = "Gems",
                            Amount = 50000
                        } }
                }, {
                    Id = "Gems75K",
                    Weight = 20,
                    Items = { {
                            Type = "Gems",
                            Amount = 75000
                        } }
                }, {
                    Id = "Gems100K",
                    Weight = 10,
                    Items = { {
                            Type = "Gems",
                            Amount = 100000
                        } }
                }, {
                    Id = "UGC",
                    Weight = 5,
                    Items = { {
                            Type = "UGC",
                            Amount = 1
                        } }
                } },
            Products = { {
                    Key = "Ultra Roll",
                    Amount = 1,
                    Price = 96
                }, {
                    Key = "3x Ultra Roll",
                    Amount = 3,
                    Price = 240
                } }
        },
        Golden = {
            Title = "Golden Roll",
            Rewards = { {
                    Id = "Gems1K",
                    Weight = 70,
                    Items = { {
                            Type = "Gems",
                            Amount = 1000
                        } }
                }, {
                    Id = "Gems3K",
                    Weight = 29,
                    Items = { {
                            Type = "Gems",
                            Amount = 3000
                        } }
                }, {
                    Id = "Ultra",
                    Weight = 1,
                    Items = { {
                            Type = "Rolls",
                            RollType = "Ultra",
                            Amount = 1
                        } }
                } },
            Products = { {
                    Key = "Golden Roll",
                    Amount = 1,
                    Price = 2
                }, {
                    Key = "3x Golden Roll",
                    Amount = 3,
                    Price = 5
                }, {
                    Key = "10x Golden Roll",
                    Amount = 10,
                    Price = 12
                } }
        },
        Astra = {
            Title = "Astra Roll",
            Rewards = { {
                    Id = "UltraAndGolden",
                    Weight = 25,
                    Items = { {
                            Type = "Rolls",
                            RollType = "Ultra",
                            Amount = 2
                        }, {
                            Type = "Rolls",
                            RollType = "Golden",
                            Amount = 10
                        } }
                }, {
                    Id = "Ultra3",
                    Weight = 50,
                    Items = { {
                            Type = "Rolls",
                            RollType = "Ultra",
                            Amount = 3
                        } }
                }, {
                    Id = "UGC",
                    Weight = 25,
                    Items = { {
                            Type = "UGC",
                            Amount = 1
                        } }
                } },
            Products = { {
                    Key = "Astra Roll",
                    Amount = 1,
                    Price = 499
                }, {
                    Key = "3x Astra Roll",
                    Amount = 3,
                    Price = 1199
                } }
        }
    })
};

function u1.ProductMaps(p2: table) -- Line: 46
    -- upvalues: u1 (copy)
    local v3 = {};
    local v4 = {};

    for i, v in u1.Rolls do
        local v5 = i;

        for _, v2 in v.Products do
            local v6 = p2[v2.Key];

            if type(v6) == "number" and v6 > 0 then
                assert(v3[v6] == nil, "Paid roll product IDs must be unique");
                v3[v6] = v2.Amount;
                v4[v6] = v5;
            end;
        end;
    end;

    return v3, v4;
end;

return table.freeze(u1);