local args = table.pack(...)

local component = require("component")
local sides = require("sides")
local os = require("os")
local transposer = component.transposer

local sourceSide = sides.west
local sinkSide = sides.up
local trashSide = sides.east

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

-- local transferItem = function (sourceSlot, sourceSide, sinkSide, sinkSlot, amount)
--     if sinkSlot ~= -1 then
--         transposer.transferItem(sourceSide, sinkSide, amount, sourceSlot, sinkSlot)
--     end
--     return sinkSlot
-- end

local trashSlot = 1
local trashMaxSlot = transposer.getInventorySize(trashSide)
while true do
    print("Checking inventory...")
    local inventory = transposer.getAllStacks(sourceSide).getAll()
    for slot, item in pairs(inventory) do
        -- if string.match(item.name, "ic2:quantum") ~= nil then
        if item.size > 0 then
            if string.match(item.name, "minecraft:cobblestone") ~= nil then
                local sinkSlot = getFirstEmptySlot(sinkSide)
                if sinkSlot == -1 then
                    print("No empty slots available in sink inventory")
                    break
                end

                transposer.transferItem(sourceSide, sinkSide, 1, slot, sinkSlot)
                print(string.format("Found \"%s\". Transfering to slot %d/%d", item.name, sinkSlot, transposer.getInventorySize(sinkSide)))
            else
                transposer.transferItem(sourceSide, trashSide, item.size, slot, trashSlot)
                trashSlot = (trashSlot % trashMaxSlot) + 1
                -- if trashSlot > trashMaxSlot then
                --     trashSlot = 1 
                -- else 
                --     trashSlot = trashSlot + 1
                -- end
            end
        end
    end

    os.sleep(5)
end