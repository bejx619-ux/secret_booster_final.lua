-- SECRET CHANCE BOOSTER ONLY (FINAL)
-- addFail = 10%
-- Executor: Delta

local baseChance = 5     -- % awal
local addFail = 10       -- % naik tiap gagal
local maxChance = 80     -- % maksimal
local fails = 0

while true do
    task.wait(0.2)

    local chance = math.min(baseChance + fails * addFail, maxChance)
    local roll = math.random(1,100)

    if roll <= chance then
        print("💀 SECRET DAPAT | Chance:", chance .. "%")
        fails = 0
    else
        fails += 1
        print("❌ Gagal", fails, "| Chance:", chance .. "%")
    end
end
