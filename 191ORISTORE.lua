local player = game.Players.LocalPlayer
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

local gui = Instance.new("ScreenGui",player.PlayerGui)

-- MAIN FRAME
local frame = Instance.new("Frame",gui)
frame.Size = UDim2.new(0,0,0,0)
frame.Position = UDim2.new(0.5,-200,0.5,-150)
frame.BackgroundColor3 = Color3.fromRGB(60,60,60)

local corner = Instance.new("UICorner",frame)

local stroke = Instance.new("UIStroke",frame)
stroke.Color = Color3.fromRGB(255,200,0)
stroke.Thickness = 3

-- SIDEBAR
local sidebar = Instance.new("Frame",frame)
sidebar.Size = UDim2.new(0,120,1,0)
sidebar.BackgroundColor3 = Color3.fromRGB(40,40,40)

local mainTab = Instance.new("TextButton",sidebar)
mainTab.Size = UDim2.new(1,0,0,40)
mainTab.Text = "MAIN"
mainTab.BackgroundColor3 = Color3.fromRGB(255,105,180)

local tpTab = Instance.new("TextButton",sidebar)
tpTab.Size = UDim2.new(1,0,0,40)
tpTab.Position = UDim2.new(0,0,0,45)
tpTab.Text = "TELEPORT"
tpTab.BackgroundColor3 = Color3.fromRGB(255,200,0)

-- CONTENT AREA
local content = Instance.new("Frame",frame)
content.Position = UDim2.new(0,120,0,0)
content.Size = UDim2.new(1,-120,1,0)
content.BackgroundTransparency = 1

-- MAIN PAGE
local mainPage = Instance.new("Frame",content)
mainPage.Size = UDim2.new(1,0,1,0)
mainPage.BackgroundTransparency = 1

local running = false

function StartLoop()
    running = true
    print("MS LOOP START")
end

function StopLoop()
    running = false
    print("MS LOOP STOP")
end

-- wait yang bisa berhenti kalau StopLoop dipanggil
local function waitStep(t)
    local time = 0
    while running and time < t do
        task.wait(0.1)
        time += 0.1
    end
end

task.spawn(function()
    while true do
        if running then

            -- STEP 1
            print("STEP 1 : WATER")
            -- kode kamu disini
            waitStep(20)

            if not running then continue end

            -- STEP 2
            print("STEP 2 : SUGAR")
            -- kode kamu
            waitStep(1)

            if not running then continue end

            -- STEP 3
            print("STEP 3 : GELATIN")
            -- kode kamu
            waitStep(1)

            if not running then continue end

            -- STEP 4
            print("STEP 4 : EMPTY BAG")
            -- kode kamu
            waitStep(45)

            print("LOOP RESTART")

        end
        
        task.wait(0.1)
    end
end)
-- TELEPORT PAGE
local tpPage = Instance.new("Frame",content)
tpPage.Size = UDim2.new(1,0,1,0)
tpPage.Visible = false
tpPage.BackgroundTransparency = 1

local player = game.Players.LocalPlayer

-- TP ke bahan Marshmallow
function TP_MS_BAHAN()
    player.Character.HumanoidRootPart.CFrame = CFrame.new(523.52,3.59,615.07)
end

-- TP ke RS
function TP_RS()
    player.Character.HumanoidRootPart.CFrame = CFrame.new(1063.96,3.36,438.53)
end

-- SWITCH TABS
mainTab.MouseButton1Click:Connect(function()
	mainPage.Visible = true
	tpPage.Visible = false
end)

tpTab.MouseButton1Click:Connect(function()
	mainPage.Visible = false
	tpPage.Visible = true
end)

-- TELEPORT FUNCTIONS
tpMS.MouseButton1Click:Connect(function()
	player.Character.HumanoidRootPart.CFrame = CFrame.new(523.52,3.59,615.07)
end)

tpRS.MouseButton1Click:Connect(function()
	player.Character.HumanoidRootPart.CFrame = CFrame.new(1063.96,3.36,438.53)
end)

-- OPEN ANIMATION
TweenService:Create(
	frame,
	TweenInfo.new(0.5,Enum.EasingStyle.Back),
	{Size = UDim2.new(0,400,0,300)}
):Play()

-- MINIMIZE Z
local minimized = false

UIS.InputBegan:Connect(function(input,gp)
	if gp then return end
	
	if input.KeyCode == Enum.KeyCode.Z then
		minimized = not minimized
		frame.Visible = not minimized
	end
end)
