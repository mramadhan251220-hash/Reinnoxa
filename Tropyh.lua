-- LOAD RAYFIELD UI
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Reinnoxa | Trophy Hunter",
   LoadingTitle = "Loading Scavenger...",
   LoadingSubtitle = "by Reinnoxa",
   ConfigurationSaving = { Enabled = false },
   KeySystem = false
})

local MainTab = Window:CreateTab("Scavenger Hunt", 4483362458)
local MainSection = MainTab:CreateSection("Auto Trophy")

local player = game.Players.LocalPlayer
local TweenService = game:GetService("TweenService")
local VirtualUser = game:GetService("VirtualUser")

-- Fungsi nyari semua Trophy
local function getAllTrophies()
    local huntFolder = workspace:FindFirstChild("ActivitiesTest")
        and workspace.ActivitiesTest:FindFirstChild("ScavengerHunt")
        
    if not huntFolder then return {} end
    
    local trophyList = {}
    for _, obj in pairs(huntFolder:GetDescendants()) do
        if obj:IsA("BasePart") and obj.Name == "Trophy" then
            table.insert(trophyList, obj)
        end
    end
    
    return trophyList
end

MainTab:CreateButton({
   Name = "🔥 Collect Trophies (1.5s Delay)",
   Callback = function()
       local char = player.Character
       if not char or not char:FindFirstChild("HumanoidRootPart") then return end
       local root = char.HumanoidRootPart
       
       local trophies = getAllTrophies()
       
       if #trophies == 0 then
           Rayfield:Notify({Title = "Error", Content = "Trophies not found! Make sure you're in the Scavenger Hunt area.", Duration = 3})
           return
       end
       
       Rayfield:Notify({Title = "Started!", Content = "Collecting " .. #trophies .. " Trophies...", Duration = 3})
       
       task.spawn(function()
           for i, trophy in ipairs(trophies) do
               -- Teleport ke posisi trophy
               local targetPos = trophy.Position + Vector3.new(0, 3, 0)
               local targetCFrame = CFrame.new(targetPos)
               
               local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Linear)
               local tween = TweenService:Create(root, tweenInfo, {CFrame = targetCFrame})
               
               tween:Play()
               tween.Completed:Wait()
               
               -- JEDA 1.5 DETIK & SPAM KLIK BIAR "COLLECT" KEPENCET
               print("⏳ Arrived at Trophy " .. i .. ", waiting 1.5 seconds...")
               local waitTime = 1.5
               local endTime = tick() + waitTime
               
               while tick() < endTime do
                   -- Spam klik tengah layar
                   VirtualUser:CaptureController()
                   VirtualUser:Button1Down(Vector2.new(0.5, 0.5))
                   VirtualUser:Button1Up(Vector2.new(0.5, 0.5))
                   task.wait(0.1) -- Klik tiap 0.1 detik
               end
               
               print("✅ Finished Trophy " .. i)
               task.wait(0.5) -- Jeda tipis sebelum pindah
           end
           
           Rayfield:Notify({Title = "Finished!", Content = "All available Trophies collected!", Duration = 4})
       end)
   end,
})
