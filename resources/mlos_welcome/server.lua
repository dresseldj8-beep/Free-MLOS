-- FreeMLOS Welcome v1.0.0 | Standalone
local WELCOME_MESSAGE = 'Willkommen auf dem Server! Viel Spaß beim Roleplay.'

AddEventHandler('playerJoining', function()
    local playerId = source
    SetTimeout(2500, function()
        if GetPlayerName(playerId) then
            TriggerClientEvent('chat:addMessage', playerId, {
                color = { 135, 105, 255 },
                multiline = true,
                args = { 'FreeMLOS', WELCOME_MESSAGE }
            })
        end
    end)
end)
