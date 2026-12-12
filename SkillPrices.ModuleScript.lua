-- Decompiled with Potassium's decompiler.

return {
    RollSpeed = { {
            Gems = 100,
            SkillPoints = 15
        }, {
            Gems = 500,
            SkillPoints = 45
        }, {
            Gems = 1500,
            SkillPoints = 150
        }, {
            Gems = 5000,
            SkillPoints = 450
        }, {
            Gems = 25000,
            SkillPoints = 1500
        } },
    RollLuck = { {
            Gems = 100,
            SkillPoints = 15
        }, {
            Gems = 500,
            SkillPoints = 45
        }, {
            Gems = 1500,
            SkillPoints = 150
        }, {
            Gems = 5000,
            SkillPoints = 450
        }, {
            Gems = 25000,
            SkillPoints = 1500
        } },
    GemIncome = { {
            Gems = 100,
            SkillPoints = 15
        }, {
            Gems = 500,
            SkillPoints = 45
        }, {
            Gems = 1500,
            SkillPoints = 150
        }, {
            Gems = 5000,
            SkillPoints = 450
        }, {
            Gems = 25000,
            SkillPoints = 1500
        } },
    IncomeSpeed = { {
            Gems = 100,
            SkillPoints = 15
        }, {
            Gems = 500,
            SkillPoints = 45
        }, {
            Gems = 1500,
            SkillPoints = 150
        }, {
            Gems = 5000,
            SkillPoints = 450
        }, {
            Gems = 25000,
            SkillPoints = 1500
        } },

    GetBoost = function(p1) -- Line: 32, Name: GetBoost
        return 0.05 * p1 * (p1 + 3) / 2;
    end
};