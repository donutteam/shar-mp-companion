Server.AddEventListener("PlayerJoining", function(e)
    local player = e.Client

    DB.Connect()

    local bans = DB.Execute([[
        SELECT username_discriminator, reason
        FROM bans
        WHERE ip_address = @ip_address
          AND (banned_until IS NULL OR banned_until > CURRENT_TIMESTAMP)
        ORDER BY id DESC
        LIMIT 1;
    ]],
    {
        ip_address = player.IPAddress
    })

    DB.Disconnect()

    if bans == nil or #bans == 0 then
        return
    end

    local ban = bans[1]

    e.PreventDefault = true
    e.KickMessage = "You are banned from this server."
        .. "\n\nReason: " .. (ban.reason or "No reason specified")
        .. "\n\nRef: " .. (ban.username_discriminator or "Unknown")
end)
