-- @desc Server-side /me handling
-- @author Elio
-- @version 3.0

-- Pre-load the language
local lang = Languages[Config.language]

-- @desc Handle /me command
local function onMeCommand(source, args)
    local text = "* " .. lang.prefix .. table.concat(args, " ") .. " *"
    TriggerClientEvent('3dme:shareDisplay', -1, text, source)
end

-- Register the command
RegisterCommand(lang.commandName, onMeCommand, false)

local itemSwapStrings = {
    ['giveplayer'] = '%s gives something to %s',
    ['placetrunk'] = '%s places something in trunk',
    ['taketrunk'] = '%s removes something from trunk',
    ['placeglove'] = '%s places something in glovebox',
    ['takeglove'] = '%s removes something from glovebox'
}

exports.ox_inventory:registerHook('swapItems', function(payload)
    local source = payload.source
    local sourceInfo = exports.qbx_core:GetPlayer(source)
    local sourceName = sourceInfo.PlayerData.charinfo.firstname
    local from = payload.fromType
    local to = payload.toType
    local text = ''
    if from == 'player' and to == 'player' and (payload.toInventory ~= payload.fromInventory) then
        local recipient = exports.qbx_core:GetPlayer(payload.toInventory)
        local recipientName = recipient.PlayerData.charinfo.firstname
        text = itemSwapStrings['giveplayer']:format(sourceName, recipientName)
        TriggerClientEvent('3dme:shareDisplay', -1, text, source)
        return true
    end
    if from == 'player' and to == 'glovebox' then
        text = itemSwapStrings['placeglove']:format(sourceName)
        TriggerClientEvent('3dme:shareDisplay', -1, text, source)
        return true
    end
    if from == 'glovebox' and to == 'player' then
        text = itemSwapStrings['takeglove']:format(sourceName)
        TriggerClientEvent('3dme:shareDisplay', -1, text, source)
        return true
    end
    if from == 'player' and to == 'trunk' then
        text = itemSwapStrings['placetrunk']:format(sourceName)
        TriggerClientEvent('3dme:shareDisplay', -1, text, source)
        return true
    end
    if from == 'trunk' and to == 'player' then
        text = itemSwapStrings['taketrunk']:format(sourceName)
        TriggerClientEvent('3dme:shareDisplay', -1, text, source)
        return true
    end
    return true
end)
