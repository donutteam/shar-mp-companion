Server.Commands.Register("register", 2, 2, "/register <username> <password>",
function(player, args, argN)
    local username = args[1]
    local password = args[2]

    if username == nil or username == "" or password == nil or password == "" then
        player:SendGameChatMessage("Usage: /register <username> <password>")
        return
    end

    DB.Connect()

    local existing = DB.Execute([[
        SELECT id FROM users WHERE username = @username;
    ]],
    {
        username = username
    })

    if existing ~= nil and #existing > 0 then
        player:SendGameChatMessage("That username is already registered.")
        DB.Disconnect()
        return
    end

    local passwordHash = Cryptography.SHA256(password)

    DB.Execute([[
        INSERT INTO users (username, password_hash, last_ip_address)
        VALUES (@username, @password_hash, @last_ip_address);
    ]],
    {
        username = username,
        password_hash = passwordHash,
        last_ip_address = player.IPAddress
    })

    DB.Disconnect()

    player:SendGameChatMessage("Registration successful. Use /login to sign in.")
end)