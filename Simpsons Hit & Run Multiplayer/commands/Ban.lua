Server.Commands.Register("ban", 1, nil, "/ban <name#discriminator> [reason]",
function(moderator, args, argsN)
    if not moderator.IsOP then
        moderator:SendGameChatMessage("You do not have permission to use this command.")
        return
    end

    local playerName = args[1]
    local reason = table.concat(args, " ", 2) or "No reason provided"

    local success, result = Server.Players.GetPlayer(playerName)
    if not success then
        moderator:SendGameChatMessage(result)
        return
    end

    result:Kick(reason)

    DB.Connect()

    DB.Execute([[
        INSERT INTO bans (user_id, ip_address, username_discriminator, banned_by, reason)
        VALUES (@user_id, @ip_address, @username_discriminator, @banned_by, @reason);
    ]],
    {
        user_id = DB.NULL,
        ip_address = result.IPAddress,
        username_discriminator = result.Name,
        banned_by = 0, -- TODO: Get moderator ID
        reason = reason
    })

    DB.Disconnect()

    moderator:SendGameChatMessage(string.format("Banned %s for: %s", playerName, reason))
end)