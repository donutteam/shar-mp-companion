DonutTeam = DonutTeam or {}

DonutTeam.Events = DonutTeam.Events or {}

local scannedFiles = Directory.Scan("events", "*.lua")

for i = 1, #scannedFiles do
    File.RequireOnce(scannedFiles[i])
end