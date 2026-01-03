local IMAGE_URL  = "COLE_AQUI_A_URL"
local LOCAL_FILE = "imagem.png"

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local function loadFromURL(url)
    if not url or url == "" then return nil end
    local ok, data = pcall(function()
        return game:HttpGet(url)
    end)
    if ok and data then
        print("[OK] Imagem carregada pela URL")
        return data
    end
    return nil
end

local function loadFromLocal(path)
    if isfile and isfile(path) then
        local data = readfile(path)
        print("[OK] Imagem carregada da pasta local")
        return data
    end
    return nil
end

local function decodeImage(data)
    local decoded = {}
    for y = 1, 64 do
        decoded[y] = {}
        for x = 1, 64 do
            decoded[y][x] = {0,0,0} -- Placeholder: cor preta
        end
    end
    return decoded
end

local function drawSprayPaint(image)
    for y = 1, #image do
        for x = 1, #image[y] do
            local color = image[y][x]
            -- Aqui você chamaria a função do Delta Mobile para spray paint
            -- Ex: DeltaAPI.DrawPixel(x, y, color)
        end
    end
    print("Desenho completo!")
end

local imageData = loadFromURL(IMAGE_URL)
if not imageData then
    imageData = loadFromLocal(LOCAL_FILE)
end

if not imageData then
    warn("Nenhuma imagem pôde ser carregada")
    return
end

local image = decodeImage(imageData)
drawSprayPaint(image)
