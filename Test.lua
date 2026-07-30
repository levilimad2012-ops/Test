local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer

-- RemoteEvent para puxar jogadores
local pullEvent = ReplicatedStorage:FindFirstChild("PullPlayersEvent")
if not pullEvent then
    pullEvent = Instance.new("RemoteEvent")
    pullEvent.Name = "PullPlayersEvent"
    pullEvent.Parent = ReplicatedStorage
end

-- Interface
local gui = Instance.new("ScreenGui")
gui.Name = "SimpleHub"
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 250, 0, 300)
frame.Position = UDim2.new(0, 20, 0.2, 0)
frame.BackgroundColor3 = Color3.fromRGB(30,30,30)
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,40)
title.Text = "HUB TESTE"
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundColor3 = Color3.fromRGB(50,50,50)
title.Parent = frame

local listFrame = Instance.new("ScrollingFrame")
listFrame.Size = UDim2.new(1, -10, 0, 200)
listFrame.Position = UDim2.new(0,5,0,45)
listFrame.CanvasSize = UDim2.new(0,0,0,0)
listFrame.BackgroundColor3 = Color3.fromRGB(40,40,40)
listFrame.Parent = frame

local layout = Instance.new("UIListLayout")
layout.Parent = listFrame

local pullButton = Instance.new("TextButton")
pullButton.Size = UDim2.new(1,-10,0,40)
pullButton.Position = UDim2.new(0,5,1,-45)
pullButton.Text = "Puxar Todos"
pullButton.BackgroundColor3 = Color3.fromRGB(0,170,255)
pullButton.TextColor3 = Color3.new(1,1,1)
pullButton.Parent = frame

-- Atualizar lista de jogadores
local function updatePlayers()
    for _,v in pairs(listFrame:GetChildren()) do
        if v:IsA("TextLabel") then
            v:Destroy()
        end
    end

    local y = 0
    for _,plr in pairs(Players:GetPlayers()) do
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(1,-5,0,30)
        label.Position = UDim2.new(0,0,0,y)
        label.Text = plr.Name
        label.TextColor3 = Color3.new(1,1,1)
        label.BackgroundColor3 = Color3.fromRGB(60,60,60)
        label.Parent = listFrame
        y = y + 35
    end

    listFrame.CanvasSize = UDim2.new(0,0,0,y)
end

Players.PlayerAdded:Connect(updatePlayers)
Players.PlayerRemoving:Connect(updatePlayers)
updatePlayers()

-- Botão puxar
pullButton.MouseButton1Click:Connect(function()
    pullEvent:FireServer()
end)
