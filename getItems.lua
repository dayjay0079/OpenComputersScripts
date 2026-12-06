local component = require("component")
local sides = require("sides")
local os = require("os")
local transposer = component.transposer

local sourceSide = sides.west
local sinkSide = sides.up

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


while true do
    print("Checking inventory...")
    local inventory = transposer.getAllStacks(sourceSide).getAll()
    for slot, item in pairs(inventory) do
        if string.match(item.name, "ic2:quantum") ~= nil then
            local firstEmptySlot = getFirstEmptySlot(sinkSide)
            if firstEmptySlot == -1 then
                print("No empty slots available in sink inventory")
                break
            end

            print(string.format("Found \"%s\". Transfering to slot %d/%d", item.name, firstEmptySlot, transposer.getInventorySize(sinkSide)))
            transposer.transferItem(sourceSide, sinkSide, 1, slot, firstEmptySlot)
        end
    end

    print()
    os.sleep(30)
end