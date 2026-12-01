-- FreeMLOS Notify v1.0.0 | Standalone
-- Simple native GTA notification helper.
local function notify(message, kind)
    local colors = { success = {80, 210, 120}, error = {230, 75, 75}, info = {90, 160, 255} }
    local color = colors[kind] or colors.info
    SetNotificationTextEntry('STRING')
    AddTextComponentSubstringPlayerName(('~%s~%s'):format(kind == 'error' and 'r' or (kind == 'success' and 'g' or 'b'), tostring(message)))
    DrawNotification(false, true)
end

RegisterNetEvent('mlos_notify:show', function(message, kind)
    notify(message or 'Keine Nachricht', kind or 'info')
end)

RegisterCommand('mlosnotify', function()
    notify('FreeMLOS Notify ist bereit!', 'success')
end, false)
