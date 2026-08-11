Server.AddEventListener("ProhibitedLanguageUsed", function(e)
    local player = e.Client
    local reason = "Use of prohibited language in " .. e.Source

    DB.Connect()

    DB.Execute([[
        INSERT INTO bans (user_id, ip_address, username_discriminator, banned_by, reason, banned_until)
        VALUES (
            @user_id,
            @ip_address,
            @username_discriminator,
            @banned_by,
            @reason,
            CASE WHEN CAST(@ban_hours AS INTEGER) > 0
                THEN datetime('now', '+' || CAST(@ban_hours AS INTEGER) || ' hours')
                ELSE NULL
            END
        );
    ]],
    {
        user_id = DB.NULL,
        ip_address = player.IPAddress,
        username_discriminator = player.Name,
        banned_by = 0,
        reason = reason,
        ban_hours = Server.Config.SlurFilterBanHours or 0
    })

    DB.Disconnect()

    e.PreventDefault = true

    player:Kick(reason)
end)
