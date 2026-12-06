local args = table.pack(...)

local component = require("component")
local sides = require("sides")
local os = require("os")
local transposer = component.transposer

local sourceSide = sides.args[1]
local sinkSide = sides.args[2]

local getFirstEmptySlot = function (side)
    local slot = 1
    local maxInventorySlots = transposer.getInventorySize(side)
    while transposer.getStackInSlot(side, slot) ~= nil do
        slot = slot + 1
        if slot > maxInventorySlots then
            slot = -1
        end
    end
    return slot
end

local transferItem = function (sourceSlot, sourceSide, sinkSide, amount)
    local sinkSlot = getFirstEmptySlot(sinkSide)
    if sinkSlot ~= -1 then
        transposer.transferItem(sourceSide, sinkSide, amount, sourceSlot, sinkSlot)
    end
    return sinkSlot
end


while true do
    -- print("Checking inventory...")
    local inventory = transposer.getAllStacks(sourceSide).getAll()
    for slot, item in pairs(inventory) do
        if string.match(item.name, "ic2:quantum") ~= nil then
            local sinkSlot = transferItem(slot, sourceSide, sinkSide, 1)
            if sinkSlot == -1 then
                print("No empty slots available in sink inventory")
                break
            end
            print(string.format("Found \"%s\". Transfering to slot %d/%d", item.name, sinkSlot, transposer.getInventorySize(sinkSide)))
        end
    end

    -- print()
    os.sleep(30)
end