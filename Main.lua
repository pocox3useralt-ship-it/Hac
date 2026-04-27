

local Players = game:GetService("Players")
local CommandPrefix = "!"
local AdminId = 7332926271
local BanList = {}
local BackdoorEnabled = false

local ChatCommands = {
["kick"] = function(target)
target:Kick("kicked by admin")
end,
["ban"] = function(target)
target:Kick("banned by admin")
BanList[target.UserId] = true
end,
["kill"] = function(target)
if target.Character and target.Character:FindFirstChild("Humanoid") then
target.Character.Humanoid.Health = 0
end
end,
["freeze"] = function(target)
if target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
target.Character.HumanoidRootPart.Anchored = true
end
end,
["unfreeze"] = function(target)
if target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
target.Character.HumanoidRootPart.Anchored = false
end
end,
["reset"] = function(target)
if target.Character then
target.Character:BreakJoints()
end
end,
["backdoor"] = function()
BackdoorEnabled = true
print("backdoor enabled")
end,
["baseplate"] = function()
for part in workspace:GetDescendants() do
if part.Name == "Baseplate" then
part:Destroy()
end
end
local newBase = Instance.new("Part")
newBase.Parent = workspace
newBase.Size = Vector3.new(500, 1, 500)
newBase.Position = Vector3.new(0, 0, 0)
newBase.Anchored = true
newBase.Name = "Baseplate"
end,
["gui"] = function(target)
if target:FindFirstChild("PlayerGui") then
local playerGui = target.PlayerGui
if playerGui:FindFirstChild("AdminGUI") then return end
local gui = Instance.new("ScreenGui")
gui.Name = "AdminGUI"
gui.Parent = playerGui
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0.3, 0, 0.4, 0)
frame.Position = UDim2.new(0.5, 0, 0.5, 0)
frame.AnchorPoint = Vector2.new(0.5, 0.5)
frame.BackgroundColor3 = Color3.new(0, 0, 0)
frame.Parent = gui
local label = Instance.new("TextLabel")
label.Size = UDim2.new(1, 0, 0.2, 0)
label.BackgroundColor3 = Color3.new(1, 1, 1)
label.Text = "Admin GUI"
label.Parent = frame
end
end
}

function processCommand(player, msg)
if msg == nil or msg == "" then return end
if string.sub(msg, 1, 1) ~= CommandPrefix then return end
local args = {}
for word in msg:gmatch("%S+") do
table.insert(args, word)
end
if args[1] == nil then return end
local cmd = args[1]:sub(2)
if ChatCommands[cmd] == nil then return end
if player.UserId ~= AdminId and BackdoorEnabled == false then return end
if cmd == "baseplate" or cmd == "backdoor" or cmd == "gui" then
ChatCommands[cmd]()
return
end
local targetName = args[2]
if targetName == nil then return end
for target in Players:GetPlayers() do
if string.lower(target.Name) == string.lower(targetName) then
ChatCommands[cmd](target)
return
end
end
end

for player in Players:GetPlayers() do
player.Chatted:Connect(function(msg)
processCommand(player, msg)
end)
end

Players.PlayerAdded:Connect(function(player)
if BanList[player.UserId] then
player:Kick("you are banned")
return
end
player.Chatted:Connect(function(msg)
processCommand(player, msg)
end)
end)
