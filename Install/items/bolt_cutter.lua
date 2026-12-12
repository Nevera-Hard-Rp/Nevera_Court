-- ============================================================
--  bolt_cutter — cuts the house-arrest ankle monitor (Config.HouseArrest.cutterItem)
--  Skip this if your server already has a cutter item: just put its name in the config.
--  The person uses it from /court → House arrest → "Cut the ankle monitor".
-- ============================================================

-- ox_inventory → ox_inventory/data/items.lua
--[[
['bolt_cutter'] = {
    label = 'Bolt cutter',
    weight = 1500,
    stack = false,
    close = true,
    description = 'Heavy cutter. Not for honest work.',
},
]]

-- qb-core → qb-core/shared/items.lua
--[[
bolt_cutter = { name = 'bolt_cutter', label = 'Bolt cutter', weight = 1500, type = 'item', image = 'bolt_cutter.png', unique = true, useable = false, shouldClose = true, description = 'Heavy cutter. Not for honest work.' },
]]

-- Legacy ESX (items table)
--[[
INSERT IGNORE INTO `items` (`name`, `label`, `weight`) VALUES ('bolt_cutter', 'Bolt cutter', 2);
]]
