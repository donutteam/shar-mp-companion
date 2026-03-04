Server.Commands.Register("d", 0, 99, "Help your god damn self.",
function(player, args, argN)
    local mods = Session.GetMainMods()

    print_r(mods)

    for k, mod in pairs(mods) do
        local modName = mod.Name
        if String.IsEmpty(modName) then
            modName = "<Unnamed Mod>"
        end
        
        player:SendGameChatMessage(string.format("Mod %s:", modName))
        
        local players = Server.Players.GetPlayers({
            mainMod = mod
        })
        player:SendGameChatMessage(string.format("  Players in mod: %d", #players))
    end

end)