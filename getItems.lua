local args = table.pack(...)

local component = require("component")
local sides = require("sides")
local os = require("os")
local transposer = component.transposer

local sourceSide = sides[args[1]]
local sinkSide = sides[args[2]]
local trashSide = sides[args[3]]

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

local trashSlot = 1
local trashMaxSlot = 27
while true do
    -- print("Checking inventory...")
    local inventory = transposer.getAllStacks(sourceSide).getAll()
    for slot, item in pairs(inventory) do
        if item.size > 0 then
            if string.match(item.name, "ic2:quantum") ~= nil then
                local sinkSlot = getFirstEmptySlot(sinkSide)
                if sinkSlot == -1 then
                    print("No empty slots available in sink inventory")
                    break
                end

                transposer.transferItem(sourceSide, sinkSide, 1, slot, sinkSlot)
                print(string.format("Found \"%s\". Transfering to slot %d/%d", item.name, sinkSlot, transposer.getInventorySize(sinkSide)))
            else
                -- print("Trashing", item.label)
                transposer.transferItem(sourceSide, trashSide, item.size, slot, trashSlot)
                trashSlot = (trashSlot % trashMaxSlot) + 1
            end
        end
    end

    os.sleep(30)
end