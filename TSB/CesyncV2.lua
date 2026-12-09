local players = game:GetService("Players")
local userInputService = game:GetService("UserInputService")
local tweenService = game:GetService("TweenService")
local runService = game:GetService("RunService")
local virtualInputManager = game:GetService("VirtualInputManager")
local coreGui = game:GetService("CoreGui")
local localPlayer = players.LocalPlayer
local v1 = {}
local v2

function v1:CreateWindow()
  local ceSyncUltimateV12 = Instance.new("ScreenGui", coreGui)
  ceSyncUltimateV12.Name = "CeSync_Ultimate_V12"

  local function f1(instance)
    runService.RenderStepped:Connect(function()
      local color = Color3.fromHSV(tick() % 5 / 5, 1, 1)

      if instance:IsA("UIStroke") then
        instance.Color = color
      elseif instance:IsA("TextLabel") and instance.Name == "RGBText" then
        instance.TextColor3 = color
      end
    end)
  end

  local instance2 = Instance.new("Frame", ceSyncUltimateV12)
  instance2.Size = UDim2.new(0, 400, 0, 400)
  instance2.Position = UDim2.new(0.5, -325, 0.5, -240)
  instance2.BackgroundColor3 = Color3.fromRGB(15, 15, 15)

  Instance.new("UICorner", instance2).CornerRadius = UDim.new(0, 12)

  local instance3 = Instance.new("UIStroke", instance2)
  instance3.Thickness = 2

  f1(instance3)

  local instance4 = Instance.new("TextButton", ceSyncUltimateV12)
  instance4.Size = UDim2.new(0, 45, 0, 45)
  instance4.Position = UDim2.new(0, 20, 0.5, 0)
  instance4.Text = "CE"
  instance4.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
  instance4.TextColor3 = Color3.new(1, 1, 1)

  Instance.new("UICorner", instance4).CornerRadius = UDim.new(1, 0)
  f1((Instance.new("UIStroke", instance4)))
  instance4.MouseButton1Click:Connect(function() instance2.Visible = not instance2.Visible end)
  local inputBegan = instance2.InputBegan
  local v3, position, position2

  inputBegan:Connect(function(p1)
    if p1.UserInputType == Enum.UserInputType.MouseButton1 then
      v3 = true
      position = p1.Position
      position2 = instance2.Position
    end
  end)

  userInputService.InputChanged:Connect(function(input)
    if v3 and input.UserInputType == Enum.UserInputType.MouseMovement then
      local v4 = input.Position - position

      instance2.Position = UDim2.new(
        position2.X.Scale, position2.X.Offset + v4.X, position2.Y.Scale,
        position2.Y.Offset + v4.Y
      )
    end
  end)

  userInputService.InputEnded:Connect(function(input2)
    if input2.UserInputType == Enum.UserInputType.MouseButton1 then
      v3 = false
    end
  end)

  userInputService.InputBegan:Connect(function(input3, p2)
    if not p2 and input3.KeyCode == Enum.KeyCode.RightControl then
      instance2.Visible = not instance2.Visible
    end
  end)

  local instance5 = Instance.new("Frame", instance2)
  instance5.Size = UDim2.new(0, 120, 1, -40)
  instance5.Position = UDim2.new(0, 10, 0, 20)
  instance5.BackgroundTransparency = 1

  Instance.new("UIListLayout", instance5).Padding = UDim.new(0, 5)

  local instance6 = Instance.new("Frame", instance2)
  instance6.Size = UDim2.new(1, -160, 1, -40)
  instance6.Position = UDim2.new(0, 140, 0, 20)
  instance6.BackgroundTransparency = 1

  local list = {}

  function v1:CreateTab(text)
    local instance7 = Instance.new("TextButton", instance5)
    instance7.Size = UDim2.new(1, 0, 0, 35)
    instance7.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    instance7.Text = text
    instance7.TextColor3 = Color3.new(0.7, 0.7, 0.7)

    Instance.new("UICorner", instance7).CornerRadius = UDim.new(0, 6)

    local instance8 = Instance.new("ScrollingFrame", instance6)
    instance8.Size = UDim2.new(1, 0, 1, 0)
    instance8.Visible = false
    instance8.BackgroundTransparency = 1
    instance8.ScrollBarThickness = 0

    Instance.new("UIListLayout", instance8).Padding = UDim.new(0, 10)

    instance7.MouseButton1Click:Connect(function()
      for _, value in pairs(list) do
        value.Page.Visible = false
        value.Btn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
      end

      instance8.Visible = true
      instance7.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    end)

    table.insert(list, { Page = instance8, Btn = instance7 })

    if #list == 1 then
      instance8.Visible = true
      instance7.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    end

    local v5 = {}

    function v5:AddTargetPanel()
      local instance9 = Instance.new("Frame", instance8)
      instance9.Size = UDim2.new(1, -10, 0, 100)
      instance9.BackgroundColor3 = Color3.fromRGB(22, 22, 22)

      Instance.new("UICorner", instance9).CornerRadius = UDim.new(0, 10)

      local instance10 = Instance.new("TextBox", instance9)
      instance10.Size = UDim2.new(0, 150, 0, 30)
      instance10.Position = UDim2.new(0, 10, 0, 10)
      instance10.PlaceholderText = "Search Player..."
      instance10.Text = ""
      instance10.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
      instance10.TextColor3 = Color3.new(1, 1, 1)

      Instance.new("UICorner", instance10).CornerRadius = UDim.new(0, 5)

      local instance11 = Instance.new("ImageLabel", instance9)
      instance11.Size = UDim2.new(0, 80, 0, 80)
      instance11.Position = UDim2.new(1, -90, 0, 10)
      instance11.BackgroundColor3 = Color3.fromRGB(30, 30, 30)

      Instance.new("UICorner", instance11).CornerRadius = UDim.new(1, 0)

      local instance12 = Instance.new("UIStroke", instance11)
      instance12.Thickness = 2

      f1(instance12)

      local instance13 = Instance.new("TextLabel", instance9)
      instance13.Size = UDim2.new(0, 200, 0, 30)
      instance13.Position = UDim2.new(0, 10, 0, 50)
      instance13.BackgroundTransparency = 1
      instance13.Text = "Target: None"
      instance13.TextColor3 = Color3.new(1, 1, 1)
      instance13.TextXAlignment = Enum.TextXAlignment.Left
      instance13.RichText = true

      instance10.FocusLost:Connect(function()
        for _, value2 in pairs(players:GetPlayers()) do
          if value2.Name:lower():find(instance10.Text:lower()) then
            v2 = value2

            instance11.Image = players:GetUserThumbnailAsync(
              value2.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100
            )

            instance13.Text = "Target: <font color='#00FFFF'>" .. value2.Name .. "</font>"
            break
          end
        end
      end)
    end

    function v5:AddToggle(text2, fn)
      local instance14 = Instance.new("TextButton", instance8)
      instance14.Size = UDim2.new(1, -10, 0, 40)
      instance14.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
      instance14.Text = "   " .. text2
      instance14.TextColor3 = Color3.new(0.8, 0.8, 0.8)
      instance14.TextXAlignment = Enum.TextXAlignment.Left

      Instance.new("UICorner", instance14).CornerRadius = UDim.new(0, 8)

      local instance15 = Instance.new("Frame", instance14)
      instance15.Size = UDim2.new(0, 34, 0, 18)
      instance15.Position = UDim2.new(1, -45, 0.5, -9)
      instance15.BackgroundColor3 = Color3.fromRGB(45, 45, 45)

      Instance.new("UICorner", instance15).CornerRadius = UDim.new(1, 0)

      local instance16 = Instance.new("Frame", instance15)
      instance16.Size = UDim2.new(0, 14, 0, 14)
      instance16.Position = UDim2.new(0, 2, 0.5, -7)
      instance16.BackgroundColor3 = Color3.new(1, 1, 1)

      Instance.new("UICorner", instance16).CornerRadius = UDim.new(1, 0)
      local flag = false

      instance14.MouseButton1Click:Connect(function()
        flag = not flag

        tweenService:Create(instance16, TweenInfo.new(0.2), {
          Position = flag and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7),
        }):Play()

        tweenService:Create(instance15, TweenInfo.new(0.2), {
          BackgroundColor3 = flag and Color3.fromRGB(0, 255, 150) or Color3.fromRGB(45, 45, 45),
        }):Play()

        fn(flag)
      end)
    end

    return v5
  end

  return v1
end

local mainFarmTab = v1:CreateWindow():CreateTab("Main & Farm")
mainFarmTab:AddTargetPanel()

local instance17 = Instance.new("Part", workspace)
instance17.Size = Vector3.new(50, 1, 50)
instance17.Anchored = true
instance17.Position = Vector3.new(0, -450, 0)
instance17.Transparency = 0.5

local function f2()
  if v2 and v2.Character and v2.Character:FindFirstChild("Humanoid")
    and v2.Character.Humanoid.Health > 0 then
    return v2
  end

  for _, value3 in pairs(players:GetPlayers()) do
    if value3 ~= localPlayer and value3.Character
      and value3.Character:FindFirstChild("Humanoid") then
      if value3.Character.Humanoid.Health > 0 and value3.Character.Humanoid.Health < 35 then
        return value3
      end
    end
  end

  return nil
end

runService.Heartbeat:Connect(function()
  if _G.AutoFarm and localPlayer.Character
    and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
    local v6 = f2()
    local humanoidRootPart = localPlayer.Character.HumanoidRootPart

    if v6 and v6.Character and v6.Character:FindFirstChild("HumanoidRootPart") then
      humanoidRootPart.CFrame = v6.Character.HumanoidRootPart.CFrame * CFrame.new(0, -5, 0)
      humanoidRootPart.Velocity = Vector3.new(0, 0, 0)
    else
      humanoidRootPart.CFrame = instance17.CFrame + Vector3.new(0, 5, 0)
    end
  end
end)

mainFarmTab:AddToggle("AutoFarm selected/random kill", function(autoFarm)
  _G.AutoFarm = autoFarm

  if autoFarm then
    task.spawn(function()
      while _G.AutoFarm do
        if f2() then
          for i = 1, 4 do
            virtualInputManager:SendKeyEvent(true, Enum.KeyCode[tostring(i)], false, game)
            task.wait(0.2)
          end
        end

        task.wait(0.5)
      end
    end)
  end
end)

mainFarmTab:AddToggle("Invisibility (Local)", function(p3)
  if localPlayer.Character then
    for _, value4 in pairs(localPlayer.Character:GetDescendants()) do
      if value4:IsA("BasePart") or value4:IsA("Decal") then
        value4.Transparency = p3 and 1 or 0
      end
    end
  end
end)

mainFarmTab:AddToggle("Anti Fling", function(antiFling)
  _G.AntiFling = antiFling

  runService.Heartbeat:Connect(function()
    if _G.AntiFling and localPlayer.Character then
      for _, value5 in pairs(localPlayer.Character:GetDescendants()) do
        if value5:IsA("BasePart") then
          value5.CanCollide = false
          value5.RotVelocity = Vector3.new(0, 0, 0)
        end
      end
    end
  end)
end)

mainFarmTab:AddToggle("Anti Void", function(antiVoid)
  _G.AntiVoid = antiVoid

  task.spawn(function()
    while _G.AntiVoid do
      if not _G.AutoFarm and localPlayer.Character
        and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
        if localPlayer.Character.HumanoidRootPart.Position.Y < -50 then
          localPlayer.Character.HumanoidRootPart.Velocity = Vector3.new(0, 100, 0)
        end
      end

      task.wait(0.1)
    end
  end)
end)

mainFarmTab:AddToggle("Bring (garou beta)", function(bring)
  _G.Bring = bring

  task.spawn(function()
    while _G.Bring do
      if v2 and v2.Character then
        local humanoidRootPart2 = localPlayer.Character.HumanoidRootPart
        local cframe = humanoidRootPart2.CFrame
        humanoidRootPart2.CFrame = v2.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
        task.wait(0.1)
        virtualInputManager:SendKeyEvent(true, Enum.KeyCode.One, false, game)
        task.wait(0.2)
        humanoidRootPart2.CFrame = cframe
      end

      task.wait(3)
    end
  end)
end)

mainFarmTab:AddToggle("Fling Kill Target", function(flingKill)
  _G.FlingKill = flingKill

  task.spawn(function()
    while _G.FlingKill do
      if v2 and v2.Character then
        localPlayer.Character.HumanoidRootPart.Velocity = Vector3.new(500000, 500000, 500000)
        localPlayer.Character.HumanoidRootPart.CFrame = v2.Character.HumanoidRootPart.CFrame
      end

      runService.Heartbeat:Wait()
    end
  end)
end)

local v7 = { CFrame.new(0, 100, 0), CFrame.new(100, 20, 100), CFrame.new(-100, 50, -50) }

mainFarmTab:AddToggle("Anti autokill", function(loopTP)
  _G.LoopTP = loopTP

  task.spawn(function()
    local v8 = 1

    while _G.LoopTP do
      if localPlayer.Character then
        localPlayer.Character.HumanoidRootPart.CFrame = v7[v8]
        v8 = v8 % #v7 + 1
      end

      task.wait(0.01)
    end
  end)
end)
