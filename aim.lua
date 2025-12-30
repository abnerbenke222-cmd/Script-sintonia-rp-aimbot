-- Rayfield
local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

-- Window / Tab
local Window = Rayfield:CreateWindow({
   Name = "Player Aim"
})
local MainTab = Window:CreateTab("Principal")

-- Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

-- Config
local AimOn = false
local Smooth = 0.15 -- 0.01 = suave / 1 = instant

-- Pega o PLAYER mais perto do mouse
local function GetClosestPlayer()
   local mouse = LocalPlayer:GetMouse()
   local closest, minDist = nil, math.huge

   for _, plr in pairs(Players:GetPlayers()) do
      if plr ~= LocalPlayer 
         and plr.Character 
         and plr.Character:FindFirstChild("Head")
         and plr.Character:FindFirstChild("Humanoid")
         and plr.Character.Humanoid.Health > 0 then

         local head = plr.Character.Head
         local pos, onScreen = Camera:WorldToViewportPoint(head.Position)

         if onScreen then
            local dist = (Vector2.new(pos.X, pos.Y) - Vector2.new(mouse.X, mouse.Y)).Magnitude
            if dist < minDist then
               minDist = dist
               closest = plr.Character
            end
         end
      end
   end

   return closest
end

-- Loop do Aim Assist (camera only)
RunService.RenderStepped:Connect(function()
   if AimOn then
      local d = GetClosestPlayer()
      if d and d:FindFirstChild("Head") then
         local targetCF = CFrame.new(Camera.CFrame.Position, d.Head.Position)
         Camera.CFrame = Camera.CFrame:Lerp(targetCF, Smooth)
      end
   end
end)

-- Botão ON/OFF
MainTab:CreateButton({
   Name = "Aim Assist (Player)",
   Callback = function()
      AimOn = not AimOn
      Rayfield:Notify({
         Title = "Player Aim",
         Content = AimOn and "Ligado 🎯" or "Desligado 😴",
         Duration = 2
      })
   end
})

-- Slider de Smooth
MainTab:CreateSlider({
   Name = "Smooth",
   Range = {0.01, 1},
   Increment = 0.01,
   CurrentValue = Smooth,
   Callback = function(v)
      Smooth = v
   end
})
