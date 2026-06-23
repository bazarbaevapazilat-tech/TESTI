-- ==========================================================
-- 🛡 NAGI-HUB: ALWAYS ON TOP (V2)
-- ==========================================================
local PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

-- Создаем слой с максимальным приоритетом
local screen = Instance.new("ScreenGui", PlayerGui)
screen.Name = "NagiHubUI"
screen.DisplayOrder = 999999 -- Приоритет выше всех игровых элементов
screen.IgnoreGuiInset = true

local main = Instance.new("Frame", screen)
main.Size = UDim2.new(0, 160, 0, 100)
main.Position = UDim2.new(0.05, 0, 0.3, 0) -- Сдвигаем влево, чтобы не мешать кнопке WHEELIE!
main.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
main.BackgroundTransparency = 0.3
main.ZIndex = 10 -- Выше всех
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 8)

-- Кнопка активации
local btn = Instance.new("TextButton", main)
btn.Size = UDim2.new(0.9, 0, 0.8, 0)
btn.Position = UDim2.new(0.05, 0, 0.1, 0)
btn.Text = "AUTO-WHEELIE"
btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
btn.TextColor3 = Color3.new(1, 1, 1)
btn.Font = Enum.Font.GothamBold
btn.ZIndex = 11

getgenv().Auto = false
btn.MouseButton1Click:Connect(function()
    getgenv().Auto = not getgenv().Auto
    btn.BackgroundColor3 = getgenv().Auto and Color3.fromRGB(0, 200, 50) or Color3.fromRGB(30, 30, 30)
end)

-- Движок (используем прямой доступ к кнопке на экране, если возможно)
task.spawn(function()
    while task.wait(0.1) do
        if getgenv().Auto then
            -- Пытаемся нажать кнопку Wheelie через виртуальный клик
            local wheelieBtn = PlayerGui:FindFirstChild("ScreenGui", true):FindFirstChild("WHEELIE!") -- Ищем кнопку по имени
            if wheelieBtn and wheelieBtn:IsA("GuiButton") then
                game:GetService("VirtualUser"):Button1Down(Vector2.new(wheelieBtn.AbsolutePosition.X, wheelieBtn.AbsolutePosition.Y))
            end
        end
    end
end)
