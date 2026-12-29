local function wearingGasMask(ped)
    local model = GetEntityModel(ped)
    local masks = Config.GasMaskDrawables[model]
    if not masks then
        return false
    end
    local drawable = GetPedDrawableVariation(ped, 1)
    return masks[drawable] == true
end

CreateThread(function()
    while true do
        local suppressed = false
        if GetResourceState('pvp-smokegrenades') == 'started' then
            local inside = false
            local ok, result = pcall(function()
                return exports['pvp-smokegrenades']:IsLocalPlayerInSmoke()
            end)
            if ok then
                inside = result and true or false
            end
            suppressed = wearingGasMask(PlayerPedId()) and inside
            pcall(function()
                exports['pvp-smokegrenades']:SetOverlaySuppressed(suppressed)
            end)
        end
        Wait(suppressed and 100 or 250)
    end
end)

AddEventHandler('onResourceStop', function(resource)
    if resource ~= GetCurrentResourceName() then
        return
    end
    if GetResourceState('pvp-smokegrenades') == 'started' then
        pcall(function()
            exports['pvp-smokegrenades']:SetOverlaySuppressed(false)
        end)
    end
end)
