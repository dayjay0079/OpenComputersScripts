local component = require("component")
local sides = require("sides")
local transposer = component.transposer

local sourceSide = sides.west
local sinkSide = sides.up

local getFirstEmptySlot = function (side)
    local slot = 1
    while transposer.getStackInSlot(side, slot) ~= nil do
        slot = slot + 1
    end
    return slot
end

local inventory = transposer.getAllStacks(sourceSide).getAll()
for slot, item in pairs(inventory) do
    if string.match(item.name, "ic2:quantum") ~= nil then
        local firstEmptySlot = getFirstEmptySlot(sinkSide)
        transposer.transferItem(sourceSide, sinkSide, 1, slot, firstEmptySlot)
    end
end
