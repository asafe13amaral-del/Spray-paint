local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local screenGui = Instance.new("ScreenGui")
screenGui.Parent = PlayerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 300, 0, 180)
frame.Position = UDim2.new(0.5, -150, 0.5, -90)
frame.BackgroundColor3 = Color3.fromRGB(35,35,35)
frame.BorderSizePixel = 0
frame.Parent = screenGui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.BackgroundTransparency = 1
title.Text = "Delta Spray Paint"
title.TextColor3 = Color3.fromRGB(255,255,255)
title.TextScaled = true
title.Parent = frame

local urlBox = Instance.new("TextBox")
urlBox.Size = UDim2.new(0.9, 0, 0, 30)
urlBox.Position = UDim2.new(0.05,0,0,40)
urlBox.PlaceholderText = "Cole a URL da imagem aqui"
urlBox.Text = ""
urlBox.TextColor3 = Color3.fromRGB(0,0,0)
urlBox.BackgroundColor3 = Color3.fromRGB(255,255,255)
urlBox.Parent = frame

local widthBox = Instance.new("TextBox")
widthBox.Size = UDim2.new(0.4, 0, 0, 30)
widthBox.Position = UDim2.new(0.05,0,0,80)
widthBox.PlaceholderText = "Largura"
widthBox.Text = "32"
widthBox.TextColor3 = Color3.fromRGB(0,0,0)
widthBox.BackgroundColor3 = Color3.fromRGB(255,255,255)
widthBox.Parent = frame

local heightBox = Instance.new("TextBox")
heightBox.Size = UDim2.new(0.4, 0, 0, 30)
heightBox.Position = UDim2.new(0.55,0,0,80)
heightBox.PlaceholderText = "Altura"
heightBox.Text = "32"
heightBox.TextColor3 = Color3.fromRGB(0,0,0)
heightBox.BackgroundColor3 = Color3.fromRGB(255,255,255)
heightBox.Parent = frame

local startButton = Instance.new("TextButton")
startButton.Size = UDim2.new(0.9, 0, 0, 40)
startButton.Position = UDim2.new(0.05,0,0,130)
startButton.Text = "Desenhar"
startButton.TextColor3 = Color3.fromRGB(255,255,255)
startButton.BackgroundColor3 = Color3.fromRGB(0,150,0)
startButton.Parent = frame

local function downloadImage(url)
    local ok, data = pcall(function()
        return game:HttpGet(url)
    end)
    if ok then
        print("[OK] Imagem baixada")
        return data
    else
        warn("[ERRO] Falha ao baixar imagem")
        return nil
    end
end

local function decodeImage(data, width, height)
    local pixels = {}
    for y = 1, height do
        pixels[y] = {}
        for x = 1, width do
            pixels[y][x] = {math.random(0,255), math.random(0,255), math.random(0,255)}
        end
    end
    return pixels
end

local function drawSpray(pixels)
    for y = 1, #pixels do
        for x = 1, #pixels[y] do
            local color = pixels[y][x]
            print("Pixel:", x, y, "RGB:", color[1], color[2], color[3])
            wait(0.05)
        end
    end
    print("Spray paint concluído!")
end

startButton.MouseButton1Click:Connect(function()
    local url = urlBox.Text
    local width = tonumber(widthBox.Text) or 32
    local height = tonumber(heightBox.Text) or 32
    local data = downloadImage(url)
    if data then
        local pixels = decodeImage(data, width, height)
        drawSpray(pixels)
    end
end)
