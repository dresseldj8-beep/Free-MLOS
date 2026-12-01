-- FreeMLOS Coordinates v1.0.0 | Standalone
RegisterCommand('coords', function()
    local ped = PlayerPedId()
    local c = GetEntityCoords(ped)
    local h = GetEntityHeading(ped)
    local message = ('X: %.3f | Y: %.3f | Z: %.3f | H: %.2f'):format(c.x, c.y, c.z, h)
    TriggerEvent('chat:addMessage', { color = { 80, 200, 255 }, args = { 'Coordinates', message } })
    print('[FreeMLOS] ' .. message)
end, false)
