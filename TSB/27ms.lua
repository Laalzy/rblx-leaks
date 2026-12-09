local tweenService = game:GetService("TweenService")
local coreGui = game:GetService("CoreGui")
local players = game:GetService("Players")
local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")
local teleportService = game:GetService("TeleportService")
local lighting = game:GetService("Lighting")
local marketplaceService = game:GetService("MarketplaceService")
local httpService = game:GetService("HttpService")
local testService = game:GetService("TestService")

local function makeTextLabel()
  local screenGui = Instance.new("ScreenGui")
  screenGui.Name = "27ms_Intro"
  screenGui.Parent = coreGui
  screenGui.IgnoreGuiInset = true
  screenGui.DisplayOrder = 999999

  local background = Instance.new("Frame")
  background.Name = "Background"
  background.Parent = screenGui
  background.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  background.BorderSizePixel = 0
  background.Size = UDim2.new(1, 0, 1, 0)
  background.ZIndex = 1

  local glow = Instance.new("ImageLabel")
  glow.Name = "Glow"
  glow.Parent = background
  glow.BackgroundTransparency = 1
  glow.Image = "rbxassetid://1316045217"
  glow.ImageColor3 = Color3.fromRGB(255, 0, 50)
  glow.ImageTransparency = 1
  glow.Position = UDim2.new(0.5, 0, 0.5, 0)
  glow.Size = UDim2.new(0, 0, 0, 0)
  glow.ZIndex = 2

  local mainText = Instance.new("TextLabel")
  mainText.Name = "MainText"
  mainText.Parent = background
  mainText.BackgroundTransparency = 1
  mainText.Size = UDim2.new(1, 0, 1, 0)
  mainText.Font = Enum.Font.SpecialElite
  mainText.Text = "SYSTEM MALFUNCTION"
  mainText.TextColor3 = Color3.fromRGB(255, 0, 50)
  mainText.TextSize = 40
  mainText.TextTransparency = 1
  mainText.ZIndex = 3

  local subText = Instance.new("TextLabel")
  subText.Name = "SubText"
  subText.Parent = background
  subText.BackgroundTransparency = 1
  subText.Position = UDim2.new(0, 0, 0.6, 0)
  subText.Size = UDim2.new(1, 0, 0, 50)
  subText.Font = Enum.Font.Code
  subText.Text = "INITIALIZING 27MS PROTOCOL"
  subText.TextColor3 = Color3.fromRGB(255, 255, 255)
  subText.TextSize = 18
  subText.TextTransparency = 1
  subText.ZIndex = 3

  task.wait(0.5)
  tweenService:Create(mainText, TweenInfo.new(1), { TextTransparency = 0 }):Play()
  task.wait(1.5)

  mainText.Text = "27ms — ragebaiting"
  mainText.Font = Enum.Font.LuckiestGuy
  mainText.TextColor3 = Color3.fromRGB(255, 255, 255)
  mainText.TextSize = 80

  tweenService:Create(glow, TweenInfo.new(1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
    Size = UDim2.new(0, 800, 0, 800),
    Position = UDim2.new(0.5, -400, 0.5, -400),
    ImageTransparency = 0.4,
  }):Play()

  tweenService:Create(subText, TweenInfo.new(0.5), { TextTransparency = 0 }):Play()

  for i = 1, 12 do
    local vector = Vector2.new(math.random(-8, 8), math.random(-8, 8))
    mainText.Position = UDim2.new(0, vector.X, 0, vector.Y)
    task.wait(0.04)
  end

  mainText.Position = UDim2.new(0, 0, 0, 0)
  task.wait(2)

  local create = tweenService:Create(background, TweenInfo.new(
    1.5, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut
  ), { BackgroundTransparency = 1 })

  tweenService:Create(mainText, TweenInfo.new(1), {
    TextTransparency = 1,
    TextSize = 120,
  }):Play()

  tweenService:Create(subText, TweenInfo.new(1), { TextTransparency = 1 }):Play()
  tweenService:Create(glow, TweenInfo.new(1), { ImageTransparency = 1 }):Play()

  create:Play()
  create.Completed:Wait()

  screenGui:Destroy()
end

makeTextLabel()

local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/violin-suzutsuki/LinoriaLib/main/Library.lua"))()
local themeManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/violin-suzutsuki/LinoriaLib/main/addons/ThemeManager.lua"))()
local saveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/violin-suzutsuki/LinoriaLib/main/addons/SaveManager.lua"))()
local localPlayer = players.LocalPlayer
local getMouse = localPlayer:GetMouse()
local currentCamera = workspace.CurrentCamera
local map = {}

local function f1(key)
  if key == localPlayer then
    return
  end

  local square = Drawing.new("Square")
  square.Visible = false
  square.Thickness = 1
  square.Filled = false
  square.Color = Color3.new(1, 1, 1)

  local square2 = Drawing.new("Square")
  square2.Visible = false
  square2.Filled = true
  square2.Transparency = 0.2

  local text = Drawing.new("Text")
  text.Visible = false
  text.Size = 14
  text.Center = true
  text.Outline = true
  text.Color = Color3.new(1, 1, 1)

  local line = Drawing.new("Line")
  line.Visible = false
  line.Thickness = 1
  line.Color = Color3.new(1, 1, 1)

  local line2 = Drawing.new("Line")
  line2.Visible = false
  line2.Thickness = 1

  local line3 = Drawing.new("Line")
  line3.Thickness = 3
  line3.Color = Color3.new(0, 0, 0)
  line3.Visible = false

  local line4 = Drawing.new("Line")
  line4.Thickness = 1
  line4.Visible = false

  map[key] = {
    Box = square,
    BoxFill = square2,
    Name = text,
    Tracer = line,
    LookLine = line2,
    HealthBarOutline = line3,
    HealthBar = line4,
  }
end

for _, value in pairs(players:GetPlayers()) do
  f1(value)
end

players.PlayerAdded:Connect(f1)

players.PlayerRemoving:Connect(function(player)
  if map[player] then
    for _, value2 in pairs(map[player]) do
      value2:Remove()
    end

    map[player] = nil
  end
end)

local v1 = 5
local v2 = 20
local v3 = 12
local v4 = false
local v5 = false
local v6 = false
local v7 = false
local v8 = "ORBIT"

local v9 = {
  Speed = false,
  NoJumpCooldown = false,
  NoSlowdown = false,
  AutoJump = false,
  BunnyHop = false,
  Flight = false,
  NoClip = false,
  InvisibleV1 = false,
  InvisibleV2 = false,
}

local v10 = {
  SpeedAmount = 16,
  HopAmount = 50,
  FlightMethod = "CFrame",
  FlightAmount = 50,
}

local v11 = {
  FavoritesFile = "TamHubMaster/favorites.json",
  StoredIds = {},
  Favorites = {},
  CurrentPreviewModel = nil,
}

function v11:LoadFavorites()
  if isfile and isfile(self.FavoritesFile) then
    local ok, favorites = pcall(function()
      return httpService:JSONDecode(readfile(self.FavoritesFile))
    end)

    if ok then
      self.Favorites = favorites
    end
  end
end

function v11.SaveFavorites(p1)
  if writefile then
    if not isfolder("TamHubMaster") then
      makefolder("TamHubMaster")
    end

    writefile(p1.FavoritesFile, httpService:JSONEncode(p1.Favorites))
  end
end

local function f2(value3)
  local v12 = tonumber(value3)

  if v12 then
    return v12
  end

  if v11.StoredIds[value3] then
    return v11.StoredIds[value3]
  end

  local ok2, result = pcall(function() return players:GetUserIdFromNameAsync(value3) end)

  if ok2 then
    v11.StoredIds[value3] = result
    return result
  end

  return nil
end

local v13 = false
local v14 = false
local list = {}
local total = 0
local v15 = false
local v16 = false

getgenv().OldPos = nil
getgenv().FPDH = workspace.FallenPartsDestroyHeight

local tamHubCC = lighting:FindFirstChild("TamHub_CC")
  or Instance.new("ColorCorrectionEffect", lighting)

tamHubCC.Name = "TamHub_CC"

local tamHubTargetHighlight = Instance.new("Highlight")
tamHubTargetHighlight.Name = "TamHub_TargetHighlight"
tamHubTargetHighlight.Parent = coreGui

local function f3(humanoid)
  for _, value4 in ipairs(humanoid:GetPlayingAnimationTracks()) do
    if value4.Animation and value4.Animation.AnimationId == "rbxassetid://10470389827" then
      value4:Stop()
      value4:Destroy()
    end
  end
end

local highlight, connect

local function f4()
  if highlight then
    highlight:Destroy()
    highlight = nil
  end

  for _, value5 in pairs(list) do
    if value5 then
      value5:Destroy()
    end
  end

  list = {}

  if connect then
    connect:Disconnect()
    connect = nil
  end
end

local f5
local connect2, v17

local function f6()
  f5()
  local humanoid2 = (localPlayer.Character or localPlayer.CharacterAdded:Wait()):WaitForChild("Humanoid")

  v17 = task.spawn(function()
    while v13 and humanoid2 and humanoid2.Parent do
      f3(humanoid2)
      task.wait(0.05)
    end
  end)

  connect2 = humanoid2.AnimationPlayed:Connect(function(instance)
    if instance.Animation and instance.Animation.AnimationId == "rbxassetid://10470389827" then
      instance:Stop()
      instance:Destroy()
    end
  end)
end

function f5()
  if connect2 then
    connect2:Disconnect()
    connect2 = nil
  end

  if v17 then
    task.cancel(v17)
    v17 = nil
  end
end

local function makeAnimation()
  f4()
  local character = localPlayer.Character

  local humanoid3 = character
  humanoid3 = character and character:FindFirstChildOfClass("Humanoid")

  local v18 = not character
  local v19 = humanoid3

  if v18 or not v19 then
    return
  end

  local animation = Instance.new("Animation")
  animation.AnimationId = "rbxassetid://114586157428274"

  v19:LoadAnimation(animation):Play()

  highlight = Instance.new("Highlight")
  highlight.Adornee = character
  highlight.FillTransparency = 1
  highlight.OutlineTransparency = 0
  highlight.OutlineColor = Color3.fromRGB(255, 0, 255)
  highlight.Parent = character

  for _, value6 in pairs({ "UpperTorso", "LowerTorso", "HumanoidRootPart" }) do
    local findFirstChild = character:FindFirstChild(value6)

    if findFirstChild then
      local instance2 = Instance.new("Attachment", findFirstChild)

      local darkAura = Instance.new("ParticleEmitter", instance2)
      darkAura.Name = "DarkAura"
      darkAura.Rate = 30
      darkAura.Lifetime = NumberRange.new(1.2, 2)
      darkAura.Speed = NumberRange.new(2, 5)

      darkAura.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 3), NumberSequenceKeypoint.new(1, 0),
      })

      darkAura.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 1),
      })

      darkAura.Color = ColorSequence.new(Color3.fromRGB(15, 15, 15))
      darkAura.Rotation = NumberRange.new(0, 360)
      darkAura.RotSpeed = NumberRange.new(-90, 90)
      darkAura.SpreadAngle = Vector2.new(180, 180)
      darkAura.ZOffset = -1

      table.insert(list, darkAura)
    end
  end

  connect = runService.RenderStepped:Connect(function(delta)
    if v14 and highlight then
      total = total + delta * 0.5
      local v20 = math.sin(total)
      local v21 = math.sin(total + 2)
      local v22 = math.sin(total + 4)
      highlight.OutlineColor = Color3.new(v20 * 0.5 + 0.5, v21 * 0.5 + 0.5, v22 * 0.5 + 0.5)
    end
  end)
end

localPlayer.CharacterAdded:Connect(function()
  if v13 then
    task.wait(1)
    f6()
  end

  if v14 then
    task.wait(1)
    makeAnimation()
  end
end)

local function f7()
  local huge = math.huge
  local v23

  for _, value7 in pairs(players:GetPlayers()) do
    if value7 ~= localPlayer and value7.Character
      and value7.Character:FindFirstChild("HumanoidRootPart") then
      local screenPoint, onScreen = currentCamera:WorldToViewportPoint(value7.Character.HumanoidRootPart.Position)

      if onScreen then
        local magnitude = (Vector2.new(screenPoint.X, screenPoint.Y)
          - Vector2.new(getMouse.X, getMouse.Y)).Magnitude

        if magnitude < huge then
          huge = magnitude
          v23 = value7
        end
      end
    end
  end

  return v23
end

local function f8(p2)
  local list2 = {}

  if p2 then
    table.insert(list2, "None")
  end

  for _, value8 in pairs(players:GetPlayers()) do
    if value8 ~= localPlayer then
      table.insert(list2, value8.Name)
    end
  end

  return list2
end

local function makeBodyVelocity(findFirstChild2)
  local character2 = localPlayer.Character
  local humanoid4 = character2 and character2:FindFirstChildOfClass("Humanoid")
  local rootPart = humanoid4 and humanoid4.RootPart
  local character3 = findFirstChild2.Character

  if not character3 then
    return
  end

  local humanoid5 = character3:FindFirstChildOfClass("Humanoid")
  local rootPart2 = humanoid5 and humanoid5.RootPart
  local head = character3:FindFirstChild("Head")
  local accessory = character3:FindFirstChildOfClass("Accessory")
  local handle = accessory and accessory:FindFirstChild("Handle")
  local f9

  if character2 and humanoid4 and rootPart then
    if rootPart.Velocity.Magnitude < 50 then
      getgenv().OldPos = rootPart.CFrame
    end

    if humanoid5 and (humanoid5.Sit or humanoid5.Health <= 0) then
      return
    end

    if head then
      currentCamera.CameraSubject = head
    elseif handle then
      currentCamera.CameraSubject = handle
    elseif humanoid5 and rootPart2 then
      currentCamera.CameraSubject = humanoid5
    end

    if not character3:FindFirstChildWhichIsA("BasePart") then
      return
    end

    function f9(p3, p4, p5)
      rootPart.CFrame = CFrame.new(p3.Position) * p4 * p5
      character2:SetPrimaryPartCFrame(CFrame.new(p3.Position) * p4 * p5)

      rootPart.Velocity = Vector3.new(90000000, 900000000, 90000000)
      rootPart.RotVelocity = Vector3.new(900000000, 900000000, 900000000)
    end

    local function f10(p6)
      local total2 = 0
      local v24 = tick()

      if v15 then
        if not not findFirstChild2.Parent then
          if not not character3:IsAncestorOf(p6) then
            if not (humanoid5.Health <= 0) then
              local sit = humanoid5.Sit or tick() - v24 > 4
            end
          end
        end
      end

      local sit2

      repeat
        if rootPart and humanoid5 then
          if p6.Velocity.Magnitude < 50 then
            total2 = total2 + 100

            f9(
              p6,
              CFrame.new(0, 1.5, 0) + humanoid5.MoveDirection * p6.Velocity.Magnitude / 1.25,
              CFrame.Angles(math.rad(total2), 0, 0)
            )

            task.wait()

            f9(
              p6,
              CFrame.new(0, -1.5, 0) + humanoid5.MoveDirection * p6.Velocity.Magnitude / 1.25,
              CFrame.Angles(math.rad(total2), 0, 0)
            )

            task.wait()
          else
            f9(p6, CFrame.new(0, 1.5, humanoid5.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0))
            task.wait()
            f9(p6, CFrame.new(0, -1.5, -humanoid5.WalkSpeed), CFrame.Angles(0, 0, 0))
            task.wait()
          end
        end

        local v25 = not v15

        sit2 = v25

        sit2 = v25 or not findFirstChild2.Parent or not character3:IsAncestorOf(p6)
          or humanoid5.Health <= 0 or humanoid5.Sit or tick() - v24 > 4
      until sit2
    end

    workspace.FallenPartsDestroyHeight = (0 / 0)

    local bodyVelocity = Instance.new("BodyVelocity")
    bodyVelocity.Parent = rootPart
    bodyVelocity.Velocity = Vector3.new(0, 0, 0)
    bodyVelocity.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000)

    humanoid4:SetStateEnabled(Enum.HumanoidStateType.Seated, false)

    if rootPart2 then
      f10(rootPart2)
    elseif head then
      f10(head)
    elseif handle then
      f10(handle)
    end

    bodyVelocity:Destroy()
    humanoid4:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
    currentCamera.CameraSubject = humanoid4

    if getgenv().OldPos and not v16 then
      local magnitude2 = (rootPart.Position - getgenv().OldPos.p).Magnitude

      repeat
        rootPart.CFrame = getgenv().OldPos * CFrame.new(0, 0.5, 0)
        character2:SetPrimaryPartCFrame(getgenv().OldPos * CFrame.new(0, 0.5, 0))
        humanoid4:ChangeState("GettingUp")

        for _, value9 in pairs(character2:GetChildren()) do
          if value9:IsA("BasePart") then
            local vector2 = Vector3.new()
            local vector3 = Vector3.new()

            value9.Velocity = vector2
            value9.RotVelocity = vector3
          end
        end

        task.wait()
      until (rootPart.Position - getgenv().OldPos.p).Magnitude < 25

      workspace.FallenPartsDestroyHeight = getgenv().FPDH
    end
  end
end

local window = library:CreateWindow({
  Title = "27ms — ragebaiting & killing",
  Center = true,
  AutoShow = true,
})

local v26 = {
  Main = window:AddTab("Main"),
  Visual = window:AddTab("Visual"),
  Misc = window:AddTab("Miscellaneous"),
  Settings = window:AddTab("Settings"),
}

local serverInfo = v26.Main:AddLeftGroupbox("Server Info")
local name = "Loading..."

task.spawn(function()
  pcall(function() name = marketplaceService:GetProductInfo(game.PlaceId).Name end)
end)

local addLabel = serverInfo:AddLabel("Game Mode: " .. name)

local addLabel2 = serverInfo:AddLabel("Current Players: " .. #players:GetPlayers() .. " / "
  .. players.MaxPlayers)

serverInfo:AddLabel("Server ID: " .. game.JobId)

task.spawn(function()
  while task.wait(1) do
    addLabel:SetText("Game Mode: " .. name)
    addLabel2:SetText("Current Players: " .. #players:GetPlayers() .. " / " .. players.MaxPlayers)
  end
end)

serverInfo:AddButton("Copy Server Link", function()
  setclipboard("https://www.roblox.com/games/" .. game.PlaceId .. "?jobId=" .. game.JobId)
  library:Notify("Server link copied to clipboard!")
end)

serverInfo:AddButton("Join Discord", function()
  setclipboard("https://discord.gg/Km2D8mYzFc")
  library:Notify("Discord link copied to clipboard!")
end)

local movement = v26.Main:AddLeftGroupbox("Movement")

movement:AddToggle("MoveSpeed", {
  Text = "Speed Hack",
  Default = false,
  Callback = function(value10)
    v9.Speed = value10

    if not value10 and localPlayer.Character
      and localPlayer.Character:FindFirstChild("Humanoid") then
      localPlayer.Character.Humanoid.WalkSpeed = 16
    end
  end,
}):AddKeyPicker("SpeedKey", {
  Default = "None",
  NoUI = true,
  Text = "Speed Bind",
})

movement:AddSlider("SpeedAmount", {
  Text = "Speed Multiplier",
  Default = 16,
  Min = 16,
  Max = 150,
  Rounding = 1,
  Callback = function(value11) v10.SpeedAmount = value11 end,
})

movement:AddToggle("BHop", {
  Text = "Enhanced Bunny Hop",
  Default = false,
  Callback = function(value12) v9.BunnyHop = value12 end,
})

movement:AddSlider("HopAmount", {
  Text = "Jump Power",
  Default = 50,
  Min = 50,
  Max = 200,
  Rounding = 1,
  Callback = function(value13) v10.HopAmount = value13 end,
})

movement:AddToggle("MoveFlight", {
  Text = "Advanced Flight",
  Default = false,
  Callback = function(value14)
    v9.Flight = value14

    if not value14 and localPlayer.Character
      and localPlayer.Character:FindFirstChild("Humanoid") then
      localPlayer.Character.Humanoid.PlatformStand = false
    end
  end,
}):AddKeyPicker("FlightKey", {
  Default = "None",
  NoUI = true,
  Text = "Flight Bind",
})

movement:AddDropdown("FlightMethod", {
  Values = { "CFrame", "Velocity" },
  Default = 1,
  Text = "Flight Method",
  Callback = function(value15) v10.FlightMethod = value15 end,
})

movement:AddSlider("FlightAmount", {
  Text = "Flight Speed",
  Default = 50,
  Min = 10,
  Max = 300,
  Rounding = 1,
  Callback = function(value16) v10.FlightAmount = value16 end,
})

movement:AddToggle("NoJumpCD", {
  Text = "Infinite Jump",
  Default = false,
  Callback = function(value17) v9.NoJumpCooldown = value17 end,
})

movement:AddToggle("NoClipToggle", {
  Text = "Noclip",
  Default = false,
  Callback = function(value18)
    v9.NoClip = value18

    if not value18 and localPlayer.Character then
      for _, value19 in pairs(localPlayer.Character:GetDescendants()) do
        if value19:IsA("BasePart") then
          value19.CanCollide = true
        end
      end
    end
  end,
}):AddKeyPicker("NoClipKey", {
  Default = "None",
  NoUI = true,
  Text = "Noclip Bind",
})

movement:AddToggle("NoSlow", {
  Text = "No Slowdown (Anti-Stun)",
  Default = false,
  Callback = function(value20) v9.NoSlowdown = value20 end,
})

movement:AddToggle("AJump", {
  Text = "Auto Jump",
  Default = false,
  Callback = function(value21) v9.AutoJump = value21 end,
})

local exploits = v26.Main:AddLeftGroupbox("Exploits")

exploits:AddToggle("noDashCooldownToggle", {
  Text = "No Dash Cooldown",
  Default = false,
  Callback = function(value22) workspace:SetAttribute("NoDashCooldown", value22) end,
})

exploits:AddToggle("noFatigueToggle", {
  Text = "No Fatigue",
  Default = false,
  Callback = function(value23) workspace:SetAttribute("NoFatigue", value23) end,
})

exploits:AddToggle("emotesExtraSlotsToggle", {
  Text = "Emotes Extra Slots",
  Default = false,
  Callback = function(value24) localPlayer:SetAttribute("ExtraSlots", value24) end,
})

exploits:AddToggle("emotesSearchBarToggle", {
  Text = "Emotes Search Bar",
  Default = false,
  Callback = function(value25) localPlayer:SetAttribute("EmoteSearchBar", value25) end,
})

local serverTools = v26.Main:AddRightGroupbox("Server Tools")

serverTools:AddButton("Rejoin Server", function()
  teleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, localPlayer)
end)

serverTools:AddButton("Server Hop", function()
  local function f11()
    for _, value26 in pairs(httpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/"
      .. game.PlaceId .. "/servers/Public?sortOrder=Desc&limit=100")).data) do
      if value26.playing < value26.maxPlayers and value26.id ~= game.JobId then
        teleportService:TeleportToPlaceInstance(game.PlaceId, value26.id)
        break
      end
    end
  end

  f11()
end)

serverTools:AddButton("Hop to Low Player Server", function()
  local function f12()
    for _, value27 in pairs(httpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/"
      .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100")).data) do
      if value27.playing > 0 and value27.id ~= game.JobId then
        teleportService:TeleportToPlaceInstance(game.PlaceId, value27.id)
        break
      end
    end
  end

  f12()
end)

local teleportPlace = v26.Main:AddRightGroupbox("Teleport Place")

teleportPlace:AddButton("Middle", function()
  if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
    localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(148, 441, 27)
  end
end)

teleportPlace:AddButton("Atomic Room", function()
  if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
    localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1079, 155, 23003)
  end
end)

teleportPlace:AddButton("Death Counter Room", function()
  if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
    localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-92, 29, 20347)
  end
end)

teleportPlace:AddButton("Baseplate", function()
  if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
    localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(968, 20, 23088)
  end
end)

teleportPlace:AddButton("Mountain 1", function()
  if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
    localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(266, 699, 458)
  end
end)

teleportPlace:AddButton("Mountain 2", function()
  if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
    localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(551, 630, -265)
  end
end)

teleportPlace:AddButton("Mountain 3", function()
  if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
    localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-107, 642, -328)
  end
end)

local rage = v26.Main:AddRightGroupbox("Rage")
local findFirstChild3

local addDropdown = rage:AddDropdown("TargetDropdown", {
  Values = f8(true),
  Default = 1,
  Text = "Select Target Player",
  Callback = function(value28)
    if value28 == "None" then
      findFirstChild3 = nil
      currentCamera.CameraType = Enum.CameraType.Custom
      tamHubTargetHighlight.Adornee = nil
    else
      findFirstChild3 = players:FindFirstChild(value28)
    end
  end,
})

rage:AddLabel("Target Bind"):AddKeyPicker("TargetKeyToggle", {
  Default = "None",
  NoUI = true,
  Text = "Target Toggle Bind",
  Callback = function()
    if findFirstChild3 then
      findFirstChild3 = nil
      addDropdown:SetValue("None")
      currentCamera.CameraType = Enum.CameraType.Custom
      tamHubTargetHighlight.Adornee = nil
    else
      local v27 = f7()

      if v27 then
        findFirstChild3 = v27
        addDropdown:SetValue(v27.Name)
      end
    end
  end,
})

rage:AddToggle("FLow", {
  Text = "Find Low Players",
  Default = false,
  Callback = function(value29)
    v7 = value29

    if not value29 then
      findFirstChild3 = nil
      addDropdown:SetValue("None")
    end
  end,
}):AddKeyPicker("KeyFindLow", {
  Default = "None",
  NoUI = true,
  Text = "Find Low Players Bind",
})

rage:AddToggle("SoloHacker", {
  Text = "Smart Orbit",
  Default = false,
  Callback = function(value30) v4 = value30 end,
}):AddKeyPicker("KeySmartOrbit", {
  Default = "None",
  NoUI = true,
  Text = "Smart Orbit Bind",
})

rage:AddToggle("CamLock", {
  Text = "Camera Lock on Target",
  Default = false,
  Callback = function(value31)
    v5 = value31

    if not value31 then
      currentCamera.CameraType = Enum.CameraType.Custom
    end
  end,
}):AddKeyPicker("KeyCamLock", {
  Default = "None",
  NoUI = true,
  Text = "Camera Lock Bind",
})

rage:AddToggle("AntiVoid", {
  Text = "Enable Anti-Void",
  Default = false,
  Callback = function(value32) v6 = value32 end,
}):AddKeyPicker("KeyAntiVoid", {
  Default = "None",
  NoUI = true,
  Text = "Anti-Void Bind",
})

rage:AddLabel("Highlight Customization"):AddColorPicker("TargetHighlightColor", {
  Default = Color3.new(1, 0, 0),
  Callback = function(value33)
    tamHubTargetHighlight.FillColor = value33
    tamHubTargetHighlight.OutlineColor = value33
  end,
})

rage:AddSlider("OrbitDist", {
  Text = "Orbit Distance",
  Default = 5,
  Min = 0,
  Max = 50,
  Rounding = 1,
  Callback = function(value34) v1 = value34 end,
})

rage:AddSlider("OrbitSpeed", {
  Text = "Orbit Rotation Speed",
  Default = 20,
  Min = 0,
  Max = 100,
  Rounding = 1,
  Callback = function(value35) v2 = value35 end,
})

rage:AddSlider("CamDist", {
  Text = "CamLock Distance",
  Default = 12,
  Min = 5,
  Max = 50,
  Rounding = 1,
  Callback = function(value36) v3 = value36 end,
})

rage:AddDropdown("OrbitMode", {
  Values = { "ORBIT", "HEAD", "FEET" },
  Default = 1,
  Text = "Vertical Positioning",
  Callback = function(value37) v8 = value37 end,
})

rage:AddButton({
  Text = "STOP ALL SYSTEMS",
  Func = function()
    findFirstChild3 = nil
    v7 = false
    v15 = false
    v16 = false

    Toggles.FLow:SetValue(false)
    Toggles.SoloHacker:SetValue(false)
    Toggles.CamLock:SetValue(false)
    Toggles.AntiVoid:SetValue(false)
    Toggles.MoveSpeed:SetValue(false)
    Toggles.MoveFlight:SetValue(false)
    Toggles.FlingAllToggle:SetValue(false)
    Toggles.FlingPlayerToggle:SetValue(false)
    Toggles.QuickFlingToggle:SetValue(false)

    addDropdown:SetValue("None")
    currentCamera.CameraType = Enum.CameraType.Custom
    tamHubTargetHighlight.Adornee = nil
    library:Notify("All Systems Stopped", 2)
  end,
})

local quickKill = v26.Main:AddRightGroupbox("Quick Kill")
local findFirstChild4

quickKill:AddDropdown("FlingTargetDropdown", {
  Values = f8(true),
  Default = "None",
  Text = "Select Target",
  Callback = function(value38)
    if value38 == "None" then
      findFirstChild4 = nil
    elseif Toggles.FlingPlayerToggle.Value then
      findFirstChild4 = players:FindFirstChild(value38)

      if findFirstChild4 then
        task.spawn(function() makeBodyVelocity(findFirstChild4) end)
      end
    end
  end,
})

quickKill:AddToggle("QuickFlingToggle", {
  Text = "Quick Fling",
  Default = false,
  Callback = function(value39)
    if value39 then
      local v28 = f7()

      if v28 then
        findFirstChild4 = v28
        Options.FlingTargetDropdown:SetValue(v28.Name)
        Toggles.FlingPlayerToggle:SetValue(true)
      else
        library:Notify("No player found near cursor!", 2)
        Toggles.QuickFlingToggle:SetValue(false)
      end
    else
      Toggles.FlingPlayerToggle:SetValue(false)
    end
  end,
}):AddKeyPicker("QuickFlingKey", {
  Default = "None",
  NoUI = true,
  Text = "Quick Fling Bind",
  SyncToggleState = true,
})

quickKill:AddToggle("FlingPlayerToggle", {
  Text = "Fling Player",
  Default = false,
  Callback = function(value40)
    v15 = value40

    if value40 then
      local value41 = Options.FlingTargetDropdown.Value

      if value41 == "None" then
        library:Notify("Please select a target first!", 2)
        Toggles.FlingPlayerToggle:SetValue(false)
        return
      end

      findFirstChild4 = players:FindFirstChild(value41)

      if findFirstChild4 then
        task.spawn(function() makeBodyVelocity(findFirstChild4) end)
      end
    end
  end,
}):AddKeyPicker("FlingKey", {
  Default = "None",
  NoUI = true,
  Text = "Fling Player Bind",
  SyncToggleState = true,
})

quickKill:AddToggle("FlingAllToggle", {
  Text = "Fling All",
  Default = false,
  Callback = function(value42)
    v16 = value42

    if value42 then
      v15 = true

      task.spawn(function()
        while v16 do
          local flag = false

          for _, value43 in pairs(players:GetPlayers()) do
            if value43 ~= localPlayer and value43.Character
              and value43.Character:FindFirstChild("Humanoid")
              and value43.Character.Humanoid.Health > 0 and not value43.Character.Humanoid.Sit then
              findFirstChild4 = value43
              flag = true
              makeBodyVelocity(value43)

              if not v16 then
                break
              end

              task.wait(0.1)
            end
          end

          if not flag then
            task.wait(1)
          end

          task.wait()
        end

        v15 = false
      end)
    else
      v15 = false
    end
  end,
}):AddKeyPicker("FlingAllKey", {
  Default = "None",
  NoUI = true,
  Text = "Fling All Bind",
  SyncToggleState = true,
})

local playerESP = v26.Visual:AddLeftGroupbox("Player ESP")

playerESP:AddToggle("EspEnabled", { Text = "Enable Esp", Default = false }):AddColorPicker("EspColor", {
  Default = Color3.new(1, 1, 1),
  Title = "ESP Color",
})

playerESP:AddDivider()
playerESP:AddToggle("EspBoxes", { Text = "Show Boxes", Default = false })
playerESP:AddToggle("EspFill", { Text = "Fill Boxes", Default = false })
playerESP:AddToggle("EspNames", { Text = "Show Names", Default = false })
playerESP:AddToggle("EspDistance", { Text = "Show Distance", Default = false })
playerESP:AddToggle("EspHealth", { Text = "Show Health", Default = false })
playerESP:AddToggle("EspTracers", { Text = "Show Lines", Default = false })
playerESP:AddToggle("EspLook", { Text = "Show View Angles", Default = false })
playerESP:AddToggle("EspTeam", { Text = "Use Team Colors", Default = false })

local characterEffects = v26.Visual:AddLeftGroupbox("Character Effects")

characterEffects:AddToggle("AuraToggle", {
  Text = "Dark Aura (Client Only)",
  Default = false,
  Callback = function(value44)
    v14 = value44

    if value44 then
      makeAnimation()
    else
      f4()
    end
  end,
}):AddKeyPicker("AuraKey", {
  Default = "None",
  NoUI = true,
  Text = "Aura Toggle",
})

characterEffects:AddButton("Refresh Aura", function()
  if v14 then
    makeAnimation()
  end
end)

local avatarCustomizer = v26.Visual:AddRightGroupbox("Avatar Customizer")
local statusIdle = avatarCustomizer:AddLabel("Status: Idle")

avatarCustomizer:AddInput("AvatarUserInput", {
  Default = "",
  Numeric = false,
  Finished = false,
  Text = "Username or UserId",
  Placeholder = "Username/ID...",
  Callback = function(value45)
    local v29 = f2(value45)

    if v29 then
      statusIdle:SetText("Status: Resolved ID: " .. v29)
    else
      statusIdle:SetText("Status: Invalid Input")
    end
  end,
})

local viewportFrame = Instance.new("ViewportFrame")
viewportFrame.Size = UDim2.new(1, -10, 0, 150)
viewportFrame.BackgroundTransparency = 1
viewportFrame.Visible = true

local camera = Instance.new("Camera")
viewportFrame.CurrentCamera = camera
camera.Parent = viewportFrame

avatarCustomizer:AddBlank(5)

avatarCustomizer:AddButton("Apply Avatar", function()
  local v30 = f2(Options.AvatarUserInput.Value)

  if not v30 then
    return
  end

  statusIdle:SetText("Status: Applying...")

  local humanoid6 = localPlayer.Character
    and localPlayer.Character:FindFirstChildOfClass("Humanoid")

  if humanoid6 then
    local ok3, result2 = pcall(function()
      return players:GetHumanoidDescriptionFromUserIdAsync(v30)
    end)

    if ok3 then
      humanoid6:ApplyDescriptionClientServer(result2)
      statusIdle:SetText("Status: Applied!")
    else
      statusIdle:SetText("Status: Application Failed")
    end
  end
end)

avatarCustomizer:AddButton("Reset Avatar", function()
  local humanoid7 = localPlayer.Character
    and localPlayer.Character:FindFirstChildOfClass("Humanoid")

  if humanoid7 then
    local ok4, result3 = pcall(function()
      return players:GetHumanoidDescriptionFromUserIdAsync(localPlayer.UserId)
    end)

    if ok4 then
      humanoid7:ApplyDescriptionClientServer(result3)
      statusIdle:SetText("Status: Reset!")
    else
      statusIdle:SetText("Status: Reset Failed")
    end
  end
end)

local worldSettings = v26.Visual:AddRightGroupbox("World Settings")

worldSettings:AddToggle("LightRainbow", {
  Text = "Rainbow Colors",
  Default = false,
  Callback = function(value46)
    if not value46 then
      tamHubCC.TintColor = Color3.new(1, 1, 1)
    end
  end,
})

worldSettings:AddToggle("DisableShadows", {
  Text = "Brightness Mod",
  Default = false,
  Callback = function(value47) lighting.GlobalShadows = not value47 end,
})

worldSettings:AddToggle("RemoveFog", {
  Text = "Clear View",
  Default = false,
  Callback = function(value48)
    if value48 then
      lighting.FogEnd = 100000
      lighting.FogStart = 100000

      for _, value49 in pairs(lighting:GetDescendants()) do
        if value49:IsA("Atmosphere") or value49:IsA("Clouds") then
          value49.Parent = testService
        end
      end
    else
      lighting.FogEnd = 10000
      lighting.FogStart = 0

      for _, value50 in pairs(testService:GetChildren()) do
        if value50:IsA("Atmosphere") or value50:IsA("Clouds") then
          value50.Parent = lighting
        end
      end
    end
  end,
})

worldSettings:AddSlider("WorldTime", {
  Text = "Day/Night Cycle",
  Default = 12,
  Min = 0,
  Max = 24,
  Rounding = 1,
  Callback = function(value51) lighting.ClockTime = value51 end,
})

local screenEffects = v26.Visual:AddRightGroupbox("Screen Effects")

screenEffects:AddSlider("Brightness", {
  Text = "Brightness",
  Default = 0,
  Min = -1,
  Max = 1,
  Rounding = 2,
  Callback = function(value52) tamHubCC.Brightness = value52 end,
})

screenEffects:AddSlider("Saturation", {
  Text = "Color Boost",
  Default = 0,
  Min = -1,
  Max = 1,
  Rounding = 2,
  Callback = function(value53) tamHubCC.Saturation = value53 end,
})

screenEffects:AddSlider("Contrast", {
  Text = "Contrast",
  Default = 0,
  Min = -1,
  Max = 1,
  Rounding = 2,
  Callback = function(value54) tamHubCC.Contrast = value54 end,
})

screenEffects:AddSlider("Exposure", {
  Text = "Exposure",
  Default = 0,
  Min = -2,
  Max = 2,
  Rounding = 2,
  Callback = function(value55) lighting.ExposureCompensation = value55 end,
})

local invisible = v26.Misc:AddLeftGroupbox("Invisible")

invisible:AddToggle("InvisibleV1Toggle", {
  Text = "Invisible V1 (Void)",
  Default = false,
  Callback = function(value56)
    v9.InvisibleV1 = value56

    if not value56 and localPlayer.Character then
      local humanoid8 = localPlayer.Character:FindFirstChildOfClass("Humanoid")

      if humanoid8 then
        humanoid8.CameraOffset = Vector3.new(0, 0, 0)
      end
    end
  end,
}):AddKeyPicker("InvisibleV1Key", {
  Default = "None",
  NoUI = true,
  Text = "Invisible V1 Toggle",
  SyncToggleState = true,
})

invisible:AddToggle("InvisibleV2Toggle", {
  Text = "Invisible V2 (Transparency)",
  Default = false,
  Callback = function(value57)
    v9.InvisibleV2 = value57

    if not value57 and localPlayer.Character then
      local humanoid9 = localPlayer.Character:FindFirstChildOfClass("Humanoid")

      if humanoid9 then
        humanoid9.CameraOffset = Vector3.new(0, 0, 0)
      end

      for _, value58 in pairs(localPlayer.Character:GetDescendants()) do
        if value58:IsA("BasePart") and value58.Name ~= "HumanoidRootPart" then
          value58.Transparency = 0
        end
      end
    end
  end,
}):AddKeyPicker("InvisibleV2Key", {
  Default = "None",
  NoUI = true,
  Text = "Invisible V2 Toggle",
  SyncToggleState = true,
})

invisible:AddToggle("InvBlockToggle", {
  Text = "Invisible Block",
  Default = false,
  Callback = function(value59)
    v13 = value59

    if value59 then
      f6()
    else
      f5()
    end
  end,
}):AddKeyPicker("InvBlockKey", {
  Default = "None",
  NoUI = true,
  Text = "Invisible Block Toggle",
  SyncToggleState = true,
})

local automatedFarming = v26.Misc:AddLeftGroupbox("Automated Farming")

automatedFarming:AddButton("Farm Kill", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/minhnhatdepzai8-cloud/FARM-KILL/refs/heads/main/TSB"))()
end)

automatedFarming:AddButton("Farm Kill V2", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/minhnhatdepzai8-cloud/Farm-Kill-V2/refs/heads/main/TSB"))()
end)

automatedFarming:AddButton("Auto Farm", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/nullrush0/Auto-Farm/refs/heads/main/Lua"))()
end)

automatedFarming:AddButton("Khanh Ly Auto Farm Vip [Beta]", function()
  getgenv().TargetUsername = "NOMBREDELUSUARIO"
  loadstring(game:HttpGet("https://raw.githubusercontent.com/khoavipok/ScriptkhanhlyHUB/refs/heads/main/Khanhly%20strongest%20pranium"))()
end)

local usefulFeatures = v26.Misc:AddLeftGroupbox("Useful Features")

usefulFeatures:AddButton("Anti Counter", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/minhnhatdepzai8-cloud/Anti-Counter/refs/heads/main/Protected_2567879525890108.lua.txt"))()
end)

usefulFeatures:AddButton("Aimlock", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/MerebennieOfficial/ExoticJn/refs/heads/main/AIMLOCK"))()
end)

usefulFeatures:AddButton("Auto Block V11", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/Cyborg883/CombatGUI/refs/heads/main/TSBCombatGUI"))()
end)

usefulFeatures:AddButton("Aimlock Universal", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/MerebennieOfficial/Bestaimbot/refs/heafs/main/Merebennie"))()
end)

usefulFeatures:AddButton("Trash Can", function()
  loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/yes1nt/yes/refs/heads/main/Trashcan%20Man", true
  ))()
end)

local accessories = v26.Misc:AddLeftGroupbox("Accessories")

accessories:AddButton("Elemental Crystal", function()
  loadstring(game:HttpGet("https://pastebin.com/raw/rvmattjm"))()
end)

accessories:AddButton("Erisyphia Staff", function()
  loadstring(game:HttpGet("https://pastebin.com/raw/y4am2Jct"))()
end)

accessories:AddButton("Korblox & Headless", function()
  loadstring(game:HttpGet("https://pastebin.com/raw/2vWhiQLd"))()
end)

local universalScripts = v26.Misc:AddLeftGroupbox("Universal Scripts")

universalScripts:AddButton("Infinite Yield", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
end)

universalScripts:AddButton("Hitbox expander", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/tamarixr/tamhub/main/hitboxexpand.lua"))()
end)

universalScripts:AddButton("Nameless admin", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/FilteringEnabled/NamelessAdmin/main/Source"))()
end)

universalScripts:AddButton("Mobile keyboard", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/advxzivhsjjdhxhsidifvsh/mobkeyboard/main/main.txt"))()
end)

universalScripts:AddButton("Click tp", function()
  loadstring(game:HttpGet("https://pastebin.com/raw/Kg8BdFc8"))()
end)

local movesets = v26.Misc:AddRightGroupbox("Movesets")

movesets:AddButton("Saitama to Luffy", function()
  loadstring(game:HttpGet("https://github.com/aggiealledge/obfuscated-scripts/raw/refs/heads/main/Protected_7732857839120517.txt"))()
end)

movesets:AddButton("Garou to KJ", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/damir512/garoukjv1maybeidk/main/Protected_2460290213750059.txt"))()
end)

movesets:AddButton("Saitama to KJ", function()
  loadstring(game:HttpGet("https://gist.githubusercontent.com/GoldenHeads2/5fe3178dff916f988d319c3bd5e4fc01/raw/b250ee6f967c4e84195a76ab7915fb1d79b53326/gistfile1.txt"))()
end)

movesets:AddButton("Saitama to Chara", function()
  loadstring(game:HttpGet("https://paste.ee/r/0yYkO"))()
end)

movesets:AddButton("Saitama to True Nokotan", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/Nokotan/main/Protected_7052980838186105.txt"))()
end)

movesets:AddButton("Saitama to Sukuna", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/Sukuna/main/Protected_1229760773636502.txt"))()
end)

movesets:AddButton("Saitama to Guts", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/Guts/main/Protected_3838618451100543.txt"))()
end)

movesets:AddButton("Saitama to Toji", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/Toji/main/Protected_7936102146479743.txt"))()
end)

movesets:AddButton("Saitama to Muzan", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/Muzan/main/Protected_9013054593444211.txt"))()
end)

movesets:AddButton("Sonic to Cosmic Sonic", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/CosmicSonic/main/Protected_4474323281085446.txt"))()
end)

movesets:AddButton("Genos to Saitama", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/SaitamaV2/main/Protected_4317112028652613.txt"))()
end)

movesets:AddButton("Genos to Cid", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/Cid/main/Protected_5004746654763137.txt"))()
end)

movesets:AddButton("Garou to Gohan", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/Gohan/main/Protected_2112423719000109.txt"))()
end)

movesets:AddButton("Saitama to Gojo", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/Gojo/main/Protected_6579822602742918.txt"))()
end)

movesets:AddButton("Saitama to Saitama Ult", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/SaitamaUlt/main/Protected_3570659681423403.txt"))()
end)

movesets:AddButton("Garou to Metal Bat", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/MetalBat/main/Protected_4798369348981603.txt"))()
end)

movesets:AddButton("Metal Bat to Garou", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/GarouV2/main/Protected_6010534288009968.txt"))()
end)

movesets:AddButton("Garou to Madara", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/Madara/main/Protected_2901358941295982.txt"))()
end)

movesets:AddButton("Saitama to Rimuru", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/Rimuru/main/Protected_3962639145892552.txt"))()
end)

movesets:AddButton("Sonic to Flashy Flash", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/FlashyFlash/main/Protected_2484799014631388.txt"))()
end)

movesets:AddButton("Metal Bat to Zenitsu", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/Zenitsu/main/Protected_3489381395995537.txt"))()
end)

movesets:AddButton("Sonic to Minato", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/Minato/main/Protected_6726887570417926.txt"))()
end)

movesets:AddButton("Metal Bat to Hakari", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/Hakari/main/Protected_6589347895023405.txt"))()
end)

movesets:AddButton("Garou to Boros", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/Boros/main/Protected_4541571216960846.txt"))()
end)

movesets:AddButton("Garou to Mahoraga", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/Mahoraga/main/Protected_6578021469146201.txt"))()
end)

movesets:AddButton("Garou to Raiden", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/Raiden/main/Protected_1229760773636502.txt"))()
end)

movesets:AddButton("Metal Bat to Vergil", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/Vergil/main/Protected_4749323281085446.txt"))()
end)

movesets:AddButton("Saitama to Sans", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/Sans/main/Protected_1229760773636502.txt"))()
end)

movesets:AddButton("Saitama to Kars", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/Kars/main/Protected_6579822602742918.txt"))()
end)

movesets:AddButton("Saitama to Ichigo", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/Ichigo/main/Protected_6579822602742918.txt"))()
end)

movesets:AddButton("Saitama to Naruto", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/Naruto/main/Protected_6579822602742918.txt"))()
end)

movesets:AddButton("Saitama to Sasuke", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/Sasuke/main/Protected_6579822602742918.txt"))()
end)

movesets:AddButton("Saitama to Luffy Gear 5", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/LuffyGear5/main/Protected_6579822602742918.txt"))()
end)

movesets:AddButton("Saitama to Goku Ultra Instinct", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/GokuUI/main/Protected_6579822602742918.txt"))()
end)

movesets:AddButton("Saitama to Eren Yeager", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/ErenYeager/main/Protected_6579822602742918.txt"))()
end)

movesets:AddButton("Saitama to Tanjiro", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/Tanjiro/main/Protected_6579822602742918.txt"))()
end)

movesets:AddButton("Saitama to Denji", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/Denji/main/Protected_6579822602742918.txt"))()
end)

movesets:AddButton("Saitama to Jotaro", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/Jotaro/main/Protected_6579822602742918.txt"))()
end)

movesets:AddButton("Saitama to Dio", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JayXScript/Dio/main/Protected_6579822602742918.txt"))()
end)

local techs = v26.Misc:AddRightGroupbox("Techs")

techs:AddButton("Kiba Tech V4", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/MerebennieOfficial/ExoticJn/refs/heads/main/Kibav4"))()
end)

techs:AddButton("Reflex Tech", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/Cyborg883/FakeDash/refs/heads/main/Protected_5833389828844912.lua"))()
end)

techs:AddButton("Side Dash", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/Cyborg883/FakeDash/refs/heads/main/Protected_5833389828844912.lua"))()
end)

techs:AddButton("Lix Tech", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/MerebennieOfficial/ExoticJn/refs/heads/main/LixTech"))()
end)

techs:AddButton("Side Dash (Merebennie)", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/MerebennieOfficial/ExoticJn/refs/heads/main/SidedashAssist"))()
end)

techs:AddButton("Kiba Tech V3", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/yqantg-pixel/Find/refs/heads/main/Protected_1593573630798166.lua.txt"))()
end)

techs:AddButton("YQANTG V3.3", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/yqantg-pixel/Find/refs/heads/main/Protected_3334988263341522.lua.txt"))
end)

techs:AddButton("Merebennie HUB V1.1", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/MerebennieOfficial/ExoticJn/refs/heads/main/MerebennieHUB!"))()
end)

techs:AddButton("Auto Kyoto Combo", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/MerebennieOfficial/Links/refs/heads/main/Auto%20Kyoto"))()
end)

techs:AddButton("Auto Kyoto (Corex)", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/gamerscripter90/Thestrongesthgg-/main/Kyoto.lua.txt"))()
end)

techs:AddButton("Kibaz Tech", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/gamerscripter90/Kibaz/main/kibaztech.lua.txt"))()
end)

techs:AddButton("KIBAZ TECH V1", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/gamerscripter90/KIBAZ-TECH-/main/Kibaztechv1.lua.txt"))()
end)

techs:AddButton("Kitty Tech", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/Nhat473/Kitty-Tech/refs/heads/main/TSB"))()
end)

techs:AddButton("MinhNhat HUB", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/minhnhatdepzai8-cloud/MinhNhat-HUB-BY-YQANTG-/refs/heads/main/obfuscated_script-1757419791312.lua.txt"))()
end)

techs:AddButton("The Fish X", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/minhnhatdepzai8-cloud/TheFishX/refs/heads/main/obfuscated_script-1757331576860.lua.txt"))()
end)

techs:AddButton("Supa Tech V2", function()
  loadstring(game:HttpGet("https://api.getpolsec.com/scripts/hosted/2753546c83053761e44664d36ffe5035d6e20fc8aee1d19f0eb7b933974ae537.lua"))()
end)

techs:AddButton("Auto UPPERCUT", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/Nova2ezz/AutoUp/refs/heads/main/Protected_7487729880325869.lua"))()
end)

techs:AddButton("Oreo Tech", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/Cyborg883/OreoTech/refs/heads/main/Protected_6856895483929371.lua"))()
end)

techs:AddButton("Lethal Dash", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/Cyborg883/InstantLethal/refs/heads/main/Protected_5983112998592296.lua"))()
end)

techs:AddButton("Hokalaza", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/hehehe9028/THE-strongest-battleground/refs/heads/main/HOKALAZA%20The%20strongest%20battleground"))()
end)

techs:AddButton("Instant Twisted", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/Cyborg883/InstantTwistedRevamp/refs/heads/main/Protected_7455521176683315.lua"))()
end)

techs:AddButton("M1 Reset", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/minhnhatdepzai8-cloud/The-Strongest-BattleGround/refs/heads/main/M1RESET.lua.txt"))()
end)

local otherGUIs = v26.Misc:AddRightGroupbox("Other GUIs")

otherGUIs:AddButton("Phantasm Hub", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/ATrainz/Phantasm/refs/heads/main/Games/TSB.lua"))()
end)

otherGUIs:AddButton("Napoleon Hub", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/raydjs/napoleonHub/refs/heads/main/src.lua"))()
end)

otherGUIs:AddButton("SpeedHub X", function()
  loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/AhmadV99/Speed-Hub-X/main/Speed%20Hub%20X.lua", true
  ))()
end)

otherGUIs:AddButton("YetaHub V4", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/Yetazyyy/YETAHUB/refs/heads/main/TSBV4.lua"))()
end)

otherGUIs:AddButton("Corex Hub V5", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/gamerscripter90/Combathubusjd/main/Corexhubv5.lua.txt"))()
end)

otherGUIs:AddButton("Vexon Hub", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/DiosDi/VexonHub/refs/heads/main/VexonHub"))()
end)

local graphics = v26.Misc:AddRightGroupbox("Graphics")

graphics:AddButton("Miko Anti Lag", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/decosigma3-sketch/Antilagsuper/refs/heads/main/MikoAntiLag"))()
end)

graphics:AddButton("MAX PERFORMANCE", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/marianscriptKing/SUPER-MAX.lau/main/SUPER%20MAX%20PERFORMANCE"))()
end)

graphics:AddButton("FPS BOOST", function()
  loadstring(game:HttpGet("https://pastebin.com/raw/5TDGE64b"))()
end)

graphics:AddButton("Fps Booster V3 (Joshzzz)", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JoshzzAlteregooo/JoshzzAlteregooo/refs/heads/main/JoshzzNewFpsBooster"))()
end)

graphics:AddButton("Bloxstrap Initiate", function()
  loadstring(
    game:HttpGet("https://raw.githubusercontent.com/qwertyui-is-back/Bloxstrap/main/Initiate.lua"),
    "lol"
  )()
end)

graphics:AddButton("Fps Booster V1 (Merebennie)", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/MerebennieOfficial/ExoticJn/refs/heads/main/FpsBooster"))()
end)

graphics:AddButton("Fps Booster V2 (Merebennie)", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/MerebennieOfficial/ExoticJn/refs/heads/main/Fpsboosterv2"))()
end)

graphics:AddButton("Fps Boost (Louis)", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/minhnhatdepzai8-cloud/ItsLouisPlay-Fps-Booster/refs/heads/main/TSB"))()
end)

graphics:AddButton("Low GFX Universal", function()
  loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Low-GFX-38613"))()
end)

graphics:AddButton("Turbo Lite Lag Fix", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/TurboLite/Script/main/FixLag.lua"))()
end)

graphics:AddButton("Remove Skill Effects", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/louismich4el/ItsLouisPlayz-Scripts/main/TSB%20Anti%20Lag.lua"))()
end)

graphics:AddButton("Fix Lag TSB V2", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/minhnhatdepzai8-cloud/Fix-Lag-TSB-V2/refs/heads/main/MinhNhat"))()
end)

graphics:AddButton("Renderer Panel", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/JoshzzAlteregooo/JoshzzRendererPanel/refs/heads/main/RendererPanelUniversal"))()
end)

graphics:AddButton("Fps Boost v0.5 (Corex)", function()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/gamerscripter90/Fps-booster/main/Fpsbooster.lua.txt"))()
end)

local menu = v26.Settings:AddLeftGroupbox("Menu")
menu:AddButton("Unload Script", function() library:Unload() end)

menu:AddLabel("Menu bind"):AddKeyPicker("MenuKeybind", {
  Default = "RightShift",
  NoUI = true,
  Text = "Menu bind",
})

library.ToggleKeybind = Options.MenuKeybind
themeManager:SetLibrary(library)
saveManager:SetLibrary(library)
themeManager:SetFolder("TamHubMaster")

saveManager:SetFolder("TamHubMaster/configs")
saveManager:BuildConfigSection(v26.Settings)

themeManager:ApplyToTab(v26.Settings)
local v31 = 0

runService.Heartbeat:Connect(function()
  local character4 = localPlayer.Character
  local humanoid10 = character4 and character4:FindFirstChildOfClass("Humanoid")
  local humanoidRootPart = character4 and character4:FindFirstChild("HumanoidRootPart")

  if humanoidRootPart and humanoid10 then
    if Toggles.LightRainbow.Value then
      tamHubCC.TintColor = Color3.fromHSV(tick() % 5 / 5, 1, 1)
    end

    if v9.NoClip then
      for _, value60 in pairs(character4:GetDescendants()) do
        if value60:IsA("BasePart") then
          value60.CanCollide = false
        end
      end
    end

    if v7 and tick() - v31 >= 0.1 then
      v31 = tick()
      local flag2 = false

      if findFirstChild3 then
        local character5 = findFirstChild3.Character

        local humanoid11 = character5
        humanoid11 = character5 and character5:FindFirstChildOfClass("Humanoid")

        if not humanoid11 or humanoid11.Health <= 0 then
          flag2 = true
        end
      end

      if not findFirstChild3 or flag2 then
        local health = 100
        local v32

        for _, value61 in pairs(players:GetPlayers()) do
          if value61 ~= localPlayer and value61.Character
            and value61.Character:FindFirstChild("Humanoid") then
            local humanoid12 = value61.Character.Humanoid

            if humanoid12.Health > 0 and humanoid12.Health < health then
              health = humanoid12.Health
              v32 = value61
            end
          end
        end

        if v32 then
          findFirstChild3 = v32
          addDropdown:SetValue(v32.Name)
        end
      end
    end

    if v9.NoSlowdown then
      humanoid10.PlatformStand = false

      if character4:GetAttribute("Stunned") then
        character4:SetAttribute("Stunned", false)
      end

      if character4:GetAttribute("Busy") then
        character4:SetAttribute("Busy", false)
      end

      if humanoid10.WalkSpeed < 16 and not v9.Speed then
        humanoid10.WalkSpeed = 16
      end

      if humanoid10.JumpPower < 50 and not v9.BunnyHop then
        humanoid10.JumpPower = 50
      end
    end

    if v9.Speed then
      humanoid10.WalkSpeed = v10.SpeedAmount
    end

    if v9.NoJumpCooldown and userInputService:IsKeyDown(Enum.KeyCode.Space) then
      humanoid10:ChangeState(Enum.HumanoidStateType.Jumping)
    end

    if v9.AutoJump and humanoid10.FloorMaterial ~= Enum.Material.Air then
      humanoid10.Jump = true
    end

    if v9.BunnyHop and humanoid10.MoveDirection.Magnitude > 0
      and humanoid10.FloorMaterial ~= Enum.Material.Air then
      humanoidRootPart.Velocity = Vector3.new(
        humanoidRootPart.Velocity.X, v10.HopAmount, humanoidRootPart.Velocity.Z
      )
    end

    if v9.Flight then
      humanoid10.PlatformStand = true
      local lookVector = currentCamera.CFrame.LookVector
      local rightVector = currentCamera.CFrame.RightVector
      local vector4 = Vector3.new(0, 0, 0)

      if userInputService:IsKeyDown(Enum.KeyCode.W) then
        vector4 = vector4 + lookVector
      end

      if userInputService:IsKeyDown(Enum.KeyCode.S) then
        vector4 = vector4 - lookVector
      end

      if userInputService:IsKeyDown(Enum.KeyCode.A) then
        vector4 = vector4 - rightVector
      end

      if userInputService:IsKeyDown(Enum.KeyCode.D) then
        vector4 = vector4 + rightVector
      end

      local isKeyDown = userInputService:IsKeyDown(Enum.KeyCode.Space) and 1
        or userInputService:IsKeyDown(Enum.KeyCode.LeftControl) and -1 or 0

      if v10.FlightMethod == "CFrame" then
        humanoidRootPart.CFrame = humanoidRootPart.CFrame + vector4 * v10.FlightAmount / 25
          + Vector3.new(0, isKeyDown * v10.FlightAmount / 25, 0)

        humanoidRootPart.Velocity = Vector3.zero
      else
        humanoidRootPart.Velocity = vector4 * v10.FlightAmount
          + Vector3.new(0, isKeyDown * v10.FlightAmount, 0)
      end
    end

    if v9.InvisibleV1 then
      local cframe = humanoidRootPart.CFrame
      local cframe2 = cframe * CFrame.new(0, -200000, 0)
      humanoidRootPart.CFrame = cframe2
      humanoid10.CameraOffset = cframe2:ToObjectSpace(CFrame.new(cframe.Position)).Position
      runService.RenderStepped:Wait()

      if humanoidRootPart and humanoid10 then
        humanoidRootPart.CFrame = cframe
      end
    end

    if v9.InvisibleV2 then
      for _, value62 in pairs(character4:GetDescendants()) do
        if value62:IsA("BasePart") and value62.Transparency == 0 then
          value62.Transparency = 0.6
        end
      end

      local vector5 = Vector3.new(0, 0, 0)
      local cframe3 = humanoidRootPart.CFrame
      local cframe4 = cframe3 * CFrame.new(0, -7, 0)
      humanoid10.CameraOffset = cframe4:ToObjectSpace(CFrame.new(cframe3.Position)).Position
      humanoidRootPart.CFrame = cframe4
      runService.RenderStepped:Wait()

      if humanoid10 and humanoidRootPart then
        humanoid10.CameraOffset = vector5
        humanoidRootPart.CFrame = cframe3
      end
    end

    if findFirstChild3 then
      local character6 = findFirstChild3:IsA("Player") and findFirstChild3.Character
        or findFirstChild3

      local humanoidRootPart2 = character6
      humanoidRootPart2 = character6 and character6:FindFirstChild("HumanoidRootPart")

      if humanoidRootPart2 then
        tamHubTargetHighlight.Adornee = character6
        local position = humanoidRootPart2.Position
        local v33

        if v4 then
          local v34 = tick() * 350

          v33 = position + Vector3.new(
            math.sin(v34) * (v1 + math.random(-2, 2)), math.sin(tick() * 100) * 6,
            math.cos(v34) * (v1 + math.random(-2, 2))
          )
        elseif v8 == "ORBIT" then
          local v35 = tick() * v2
          v33 = position + Vector3.new(math.cos(v35) * v1, 0, math.sin(v35) * v1)
        elseif v8 == "HEAD" then
          v33 = position + Vector3.new(0, v1 + 3, 0)
        elseif v8 == "FEET" then
          v33 = position - Vector3.new(0, v1, 0)
        end

        if v33 then
          humanoidRootPart.CFrame = CFrame.lookAt(v33, position)
          humanoidRootPart.Velocity = Vector3.new(0, 0.05, 0)
        end

        if v5 then
          currentCamera.CameraType = Enum.CameraType.Scriptable

          currentCamera.CFrame = CFrame.new(position) * CFrame.Angles(0, 0, 0)
            * CFrame.Angles(0, 0, 0) * CFrame.new(0, 2, v3)
        end
      else
        tamHubTargetHighlight.Adornee = nil
      end
    else
      tamHubTargetHighlight.Adornee = nil
    end

    if v6 and humanoidRootPart.Position.Y < -500 then
      humanoidRootPart.CFrame = CFrame.new(
        humanoidRootPart.Position.X, 500, humanoidRootPart.Position.Z
      )
    end

    for key2, value63 in pairs(map) do
      local character7 = key2.Character

      local humanoidRootPart3 = character7
      humanoidRootPart3 = character7 and character7:FindFirstChild("HumanoidRootPart")

      local humanoid13 = character7
      humanoid13 = character7 and character7:FindFirstChild("Humanoid")

      if Toggles.EspEnabled.Value and humanoidRootPart3 and humanoid13 and humanoid13.Health > 0 then
        local screenPoint2, onScreen2 = currentCamera:WorldToViewportPoint(humanoidRootPart3.Position)
        local value64 = Options.EspColor.Value

        if Toggles.EspTeam.Value then
          if key2.TeamColor == localPlayer.TeamColor then
            value64 = Color3.new(0, 1, 0)
          else
            value64 = Color3.new(1, 0, 0)
          end
        end

        if onScreen2 then
          local v36 = 2000 / screenPoint2.Z
          local v37 = 3000 / screenPoint2.Z

          if Toggles.EspBoxes.Value then
            value63.Box.Size = Vector2.new(v36, v37)

            value63.Box.Position = Vector2.new(
              screenPoint2.X - v36 / 2, screenPoint2.Y - v37 / 2
            )

            value63.Box.Color = value64
            value63.Box.Visible = true

            if Toggles.EspFill.Value then
              value63.BoxFill.Size = value63.Box.Size
              value63.BoxFill.Position = value63.Box.Position
              value63.BoxFill.Color = value64
              value63.BoxFill.Visible = true
            else
              value63.BoxFill.Visible = false
            end
          else
            value63.Box.Visible = false
            value63.BoxFill.Visible = false
          end

          if Toggles.EspNames.Value then
            local rounded = math.floor((humanoidRootPart3.Position
              - humanoidRootPart.Position).Magnitude)

            value63.Name.Text = Toggles.EspDistance.Value
                and string.format("%s [%s]", key2.Name, rounded)
              or key2.Name

            value63.Name.Position = Vector2.new(screenPoint2.X, screenPoint2.Y - v37 / 2 - 15)
            value63.Name.Color = value64
            value63.Name.Visible = true
          else
            value63.Name.Visible = false
          end

          if Toggles.EspHealth.Value then
            local v38 = humanoid13.Health / humanoid13.MaxHealth
            local vector6 = Vector2.new(screenPoint2.X - v36 / 2 - 5, screenPoint2.Y + v37 / 2)

            value63.HealthBarOutline.From = vector6
            value63.HealthBarOutline.To = Vector2.new(vector6.X, vector6.Y - v37)
            value63.HealthBar.From = vector6
            value63.HealthBar.To = Vector2.new(vector6.X, vector6.Y - v37 * v38)
            value63.HealthBar.Color = Color3.new(1 - v38, v38, 0)
            value63.HealthBarOutline.Visible = true
            value63.HealthBar.Visible = true
          else
            value63.HealthBarOutline.Visible = false
            value63.HealthBar.Visible = false
          end

          if Toggles.EspTracers.Value then
            value63.Tracer.From = Vector2.new(
              currentCamera.ViewportSize.X / 2, currentCamera.ViewportSize.Y
            )

            value63.Tracer.To = Vector2.new(screenPoint2.X, screenPoint2.Y)
            value63.Tracer.Color = value64
            value63.Tracer.Visible = true
          else
            value63.Tracer.Visible = false
          end

          if Toggles.EspLook.Value and character7:FindFirstChild("Head") then
            local head2 = character7.Head
            local screenPoint3, onScreen3 = currentCamera:WorldToViewportPoint(head2.Position)

            local screenPoint4, onScreen4 = currentCamera:WorldToViewportPoint(head2.Position
              + head2.CFrame.LookVector * 10)

            if onScreen3 and onScreen4 then
              value63.LookLine.From = Vector2.new(screenPoint3.X, screenPoint3.Y)
              value63.LookLine.To = Vector2.new(screenPoint4.X, screenPoint4.Y)
              value63.LookLine.Color = value64
              value63.LookLine.Visible = true
            else
              value63.LookLine.Visible = false
            end
          else
            value63.LookLine.Visible = false
          end
        else
          for _, value65 in pairs(value63) do
            value65.Visible = false
          end
        end
      else
        for _, value66 in pairs(value63) do
          value66.Visible = false
        end
      end
    end
  end
end)

v11:LoadFavorites()

local function f13()
  addDropdown:SetValues(f8(true))
  Options.FlingTargetDropdown:SetValues(f8(true))
end

players.PlayerAdded:Connect(f13)
players.PlayerRemoving:Connect(f13)
