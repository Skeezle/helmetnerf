local function disableHelmetProtection()
    local playerPed = PlayerPedId()
    
    -- Flag 438 makes helmets cosmetic only (forces headshots to deal normal damage)
    if not GetPedConfigFlag(playerPed, 438, true) then
        SetPedConfigFlag(playerPed, 438, true)
    end
end

-- Run once immediately upon spawning into the server
RegisterNetEvent('QBCore:Client:OnPlayerLoaded', function()
    disableHelmetProtection()
end)

-- Background loop to re-apply the flag if the player respawns, swaps models, or changes outfits
CreateThread(function()
    while true do
        if LocalPlayer.state.isLoggedIn then
            disableHelmetProtection()
        end
        Wait(5000) -- Runs every 5 seconds for 0.00ms resmon performance
    end
end)
