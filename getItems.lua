local component = require("component")
local sides = require("sides")
local transposer = component.transposer

local sourceSide = sides.west
local sinkSide = sides.up

local inventory = transposer.getAllStacks(sourceSide).getAll()
for slot, item in pairs(inventory) do
    if string.match(item.name, "ic2:quantum") ~= nil then
        transposer.transferItem(sourceSide, sinkSide, 1, slot, slot)
    end
end
