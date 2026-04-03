Server.AddEventListener("PlayerJoined", function(e)
    local player = e.Client
    
    DB.Connect()

    local bans = DB.Execute([[
        SELECT id, username_discriminator, reason FROM bans
        WHERE ip_address = @ip_address;
    ]],
    {
        ip_address = player.IPAddress
    })

    DB.Disconnect()

    if bans ~= nil and #bans > 0 then
        local ban = bans[1]
        if ban.reason == nil then
            ban.reason = "No reason specified"
        end

        if ban.username_discriminator == nil then
            ban.username_discriminator = "Unknown"
        end

        player:Kick("You are banned from this server. Reason: " .. ban.reason .. " (Ref: " .. ban.username_discriminator .. ")")
        return
    end

    player:SendGameChatMessage("Welcome to " .. Server.Config.ServerName .. "!")
end)