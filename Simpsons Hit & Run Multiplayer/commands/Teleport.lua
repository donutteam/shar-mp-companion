Server.Commands.Register("tp", 1, 4, "/tp [<name#discriminator> [<name#discriminator>]] | [<x> <y> <z>]",
function (player, args, argsN)
    -- If 1 arg, teleport self to Player1
    -- If 2 args, teleport Player1 to Player2
    -- If 3 args, teleport self to coords
    -- If 4 args, teleport Player1 to coords
    if argsN == 1 or argsN == 2 then
        local targetName = args[1]
        local targetPlayer = nil

        local success, result = Server.Players.GetPlayer(targetName)
        if not success then
            player:SendGameChatMessage(result)
            return
        end

        targetPlayer = result

        if argsN == 1 then
            player:SetPosition(targetPlayer:GetPosition())
            player:SendGameChatMessage(string.format("Teleported to %s.", targetName))
            return
        end

        local destName = args[2]
        local destPlayer = nil
        
        local destSuccess, destResult = Server.Players.GetPlayer(destName)
        if not destSuccess then
            player:SendGameChatMessage(destResult)
            return
        end
        destPlayer = destResult

        targetPlayer:SetPosition(destPlayer:GetPosition())
        targetPlayer:SendGameChatMessage(string.format("You have been teleported to %s by %s.", destName, player.Name))
        return string.format("Teleported %s to %s.", targetName, destName)

    elseif argsN == 3 or argsN == 4 then
        local x = tonumber(args[argsN - 2])
        local y = tonumber(args[argsN - 1])
        local z = tonumber(args[argsN])
        
        if x == nil or y == nil or z == nil then
            player:SendGameChatMessage("Invalid coordinates. Use numbers for x, y, z.")
        end

        if argsN == 3 then
            player:SetPosition(Engine.Vector3(x, y, z))
            player:SendGameChatMessage(string.format("Teleported to coordinates (%.2f, %.2f, %.2f).", x, y, z))
        else
            local targetName = args[1]
            local targetPlayer = nil
            
            local targetSuccess, targetResult = Server.Players.GetPlayer(targetName)

            if not targetSuccess then
                player:SendGameChatMessage(targetResult)
                return
            end

            targetPlayer = targetResult

            targetPlayer:SetPosition(Engine.Vector3(x, y, z))
            targetPlayer:SendGameChatMessage(string.format("You have been teleported to coordinates (%.2f, %.2f, %.2f) by %s.", x, y, z, player.Name))
            player:SendGameChatMessage(string.format("Teleported %s to coordinates (%.2f, %.2f, %.2f).", targetName, x, y, z))
        end

    end
end)
