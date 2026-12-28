local function disableHelmetProtection()
    local playerPed = PlayerPedId()
    
    -- Flag 438 makes helmets cosmetic only (forces headshots to deal normal damage)
    if not GetPedConfigFlag(playerPed, 438, true) then
        SetPedConfigFlag(playerPed, 438, true)
    end
end

-- Background loop to re-apply the flag if the player respawns, swaps models, or changes outfits
CreateThread(function()
    while true do
        disableHelmetProtection()
        Wait(5000) -- Runs every 5 seconds for 0.00ms resmon performance
    end
end)
