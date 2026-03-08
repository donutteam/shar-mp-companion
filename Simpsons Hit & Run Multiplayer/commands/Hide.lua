Server.Commands.Register("hide", 0, 0, "/hide",
function (player, args, argsN)
    player.Character.HasRadarIcon = not player.Character.HasRadarIcon
    player.Character.HasNameTag = not player.Character.HasNameTag
    player.Character.HasFullScreenMapIcon = not player.Character.HasFullScreenMapIcon
    player:SendGameChatMessage("Your radar icon and name tag are now " .. (player.Character.HasRadarIcon and "visible" or "hidden"))
end)
