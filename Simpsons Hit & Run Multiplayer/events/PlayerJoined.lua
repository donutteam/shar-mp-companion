Server.AddEventListener("PlayerJoined", function(e)
    local player = e.Client
    
    DB.Connect()

    local bans = DB.Execute([[
        SELECT id, reason FROM bans
        WHERE ip_address = @ip_address;
    ]],
    {
        ip_address = player.IPAddress
    })

    DB.Disconnect()

    if bans ~= nil and #bans > 0 then
        local ban = bans[1]
        player:Kick("You are banned from this server. Reason: " .. ban.reason)
        return
    end

    player:SendGameChatMessage("Welcome to " .. Server.Config.ServerName .. "!")
end)