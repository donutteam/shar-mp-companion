Server.Commands.Register("login", 2, 2, "/login <username> <password>",
function(player, args, argN)
    local username = args[1]
    local password = args[2]

    if username == nil or username == "" or password == nil or password == "" then
        player:SendGameChatMessage("Usage: /login <username> <password>")
        return
    end

    DB.Connect()

    local users = DB.Execute([[
        SELECT id, password_hash, operator
        FROM users
        WHERE username = @username;
    ]],
    {
        username = username
    })

    if users == nil or #users == 0 then
        player:SendGameChatMessage("No account found with that username.")
        DB.Disconnect()
        return
    end

    local user = users[1]
    local passwordHash = Cryptography.SHA256(password)

    if user.password_hash ~= passwordHash then
        player:SendGameChatMessage("Invalid username or password.")
        DB.Disconnect()
        return
    end

    DB.Execute([[
        UPDATE users
        SET last_login = CURRENT_TIMESTAMP,
            last_ip_address = @last_ip_address
        WHERE id = @id;
    ]],
    {
        id = user.id,
        last_ip_address = player.IPAddress
    })

    player:SetOperator(user.operator == 1)

    player:SendGameChatMessage("Login successful.")
    
    DB.Disconnect()
end)