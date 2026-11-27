-- LOAD RAYFIELD UI
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "PutraXD | Auto Ring (Safe Mode)",
   LoadingTitle = "Loading Ring Teleporter...",
   LoadingSubtitle = "by PutraXD",
   ConfigurationSaving = { Enabled = false },
   KeySystem = false
})

local MainTab = Window:CreateTab("Flight Trial", 4483362458)
local MainSection = MainTab:CreateSection("Auto Ring")

local player = game.Players.LocalPlayer
local TweenService = game:GetService("TweenService")

-- VARIABEL KECEPATAN
local speedDuration = 0.5 
local waitTime = 0.2 

local function getSortedRings()
    local ringsFolder = workspace:FindFirstChild("ActivitiesTest")
        and workspace.ActivitiesTest:FindFirstChild("FlightTrial")
        and workspace.ActivitiesTest.FlightTrial:FindFirstChild("FlightRings")
        
    if not ringsFolder then return {} end
    
    local ringList = {}
    for _, ring in pairs(ringsFolder:GetChildren()) do
        if ring:IsA("BasePart") and string.find(string.lower(ring.Name), "ring") then
            table.insert(ringList, ring)
        end
    end
    
    table.sort(ringList, function(a, b)
        local numA = tonumber(string.match(a.Name, "%d+")) or 0
        local numB = tonumber(string.match(b.Name, "%d+")) or 0
        return numA < numB
    end)
    
    return ringList
end

-- SLIDER KECEPATAN (ENGLISH)
MainTab:CreateSlider({
   Name = "Flight Speed (Seconds/Ring)",
   Range = {0.1, 2.0},
   Increment = 0.1,
   Suffix = " Sec",
   CurrentValue = 0.5,
   Flag = "SpeedSlider",
   Callback = function(Value)
      speedDuration = Value
   end,
})

-- TOMBOL EKSEKUSI (ENGLISH)
MainTab:CreateButton({
   Name = "🔥 Complete All Rings (1-14)",
   Callback = function()
       local rings = getSortedRings()
       
       if #rings == 0 then
           Rayfield:Notify({Title = "Error", Content = "Rings not found! Make sure you are in the Flight Trial arena.", Duration = 3})
           return
       end
       
       Rayfield:Notify({Title = "Started!", Content = "Passing through " .. #rings .. " rings...", Duration = 3})
       
       task.spawn(function()
           for i, ring in ipairs(rings) do
               local char = player.Character
               if not char or not char:FindFirstChild("HumanoidRootPart") then break end
               local root = char.HumanoidRootPart
               
               local targetPos = ring.Position + Vector3.new(0, 2, 0)
               local targetCFrame = CFrame.new(targetPos)
               
               local tweenInfo = TweenInfo.new(speedDuration, Enum.EasingStyle.Linear)
               local tween = TweenService:Create(root, tweenInfo, {CFrame = targetCFrame})
               
               tween:Play()
               tween.Completed:Wait()
               
               print("✅ Passed Ring " .. i .. " (" .. ring.Name .. ")")
               task.wait(waitTime) 
           end
           Rayfield:Notify({Title = "Finished!", Content = "All rings passed successfully!", Duration = 4})
       end)
   end,
})
