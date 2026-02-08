local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

-- 1. الواجهة (الزر والقائمة)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Abu_Qaht_Final_BlackScreen"
ScreenGui.Parent = game.CoreGui

local OpenBtn = Instance.new("TextButton", ScreenGui)
OpenBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
OpenBtn.Position = UDim2.new(0.02, 0, 0.45, 0)
OpenBtn.Size = UDim2.new(0, 60, 0, 60)
OpenBtn.Text = "أبو\nقحط"
OpenBtn.TextColor3 = Color3.new(1, 1, 1)
OpenBtn.Font = Enum.Font.SourceSansBold
OpenBtn.TextSize = 14
Instance.new("UICorner", OpenBtn).CornerRadius = UDim.new(1, 0)
Instance.new("UIStroke", OpenBtn).Color = Color3.fromRGB(85, 60, 160)

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
MainFrame.Position = UDim2.new(0.1, 0, 0.4, 0)
MainFrame.Size = UDim2.new(0, 240, 0, 130)
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true
Instance.new("UICorner", MainFrame)

-- 2. الشاشة السوداء (جاري الوصول......)
local BlackFrame = Instance.new("Frame", ScreenGui)
BlackFrame.Size = UDim2.new(1, 0, 1, 0)
BlackFrame.BackgroundColor3 = Color3.new(0, 0, 0)
BlackFrame.ZIndex = 999
BlackFrame.Visible = false 

local StatusText = Instance.new("TextLabel", BlackFrame)
StatusText.Size = UDim2.new(1, 0, 1, 0)
StatusText.BackgroundTransparency = 1
StatusText.Text = "جاري الوصول......"
StatusText.TextColor3 = Color3.new(1, 1, 1)
StatusText.Font = Enum.Font.SourceSansBold
StatusText.TextSize = 45 -- نص كبير وواضح

-- 3. ميزة الأخذ التلقائي (المنقي)
task.spawn(function()
    while true do
        task.wait(0.1)
        local char = game.Players.LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if hrp then
            for _, obj in pairs(game.Workspace:GetDescendants()) do
                if obj:IsA("ProximityPrompt") then
                    local name = obj.Parent.Name:lower()
                    if name:find("vip") or name:find("gate") or name:find("door") or name:find("steal") or name:find("button") then
                        local dist = (hrp.Position - obj.Parent.Position).Magnitude
                        if dist <= obj.MaxActivationDistance then
                            fireproximityprompt(obj)
                        end
                    end
                end
            end
        end
    end
end)

-- 4. نظام الحركة والفيزياء
local isMoving = false
local noclipConn
local function setPhysics(state)
    local char = game.Players.LocalPlayer.Character
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if state then
        noclipConn = RunService.Stepped:Connect(function()
            if hrp then hrp.Velocity = Vector3.new(0,0,0) end
            for _, v in pairs(char:GetDescendants()) do
                if v:IsA("BasePart") then v.CanCollide = false end
            end
        end)
    else
        if noclipConn then noclipConn:Disconnect() noclipConn = nil end
        for _, v in pairs(char:GetDescendants()) do
            if v:IsA("BasePart") then v.CanCollide = true end
        end
    end
end

-- 5. وظيفة الانطلاق (سرعة 500)
local function startArrival()
    local char = game.Players.LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp or isMoving then return end

    local targets = {}
    for _, v in pairs(game.Workspace:GetDescendants()) do
        if v:IsA("BasePart") and (v.Name:lower():find("gate") or v.Name:lower():find("vip") or v.Name:lower():find("area")) then
            table.insert(targets, v)
        end
    end

    if #targets > 0 then
        isMoving = true
        MainFrame.Visible = false
        BlackFrame.Visible = true -- تفعيل الشاشة السوداء
        
        setPhysics(true)

        -- 1. التوجه لأقرب بوابة أولاً
        table.sort(targets, function(a, b)
            return (hrp.Position - a.Position).Magnitude < (hrp.Position - b.Position).Magnitude
        end)
        
        local nearest = targets[1]
        local t1 = TweenService:Create(hrp, TweenInfo.new(0.6), {CFrame = CFrame.new(nearest.Position + Vector3.new(0, 5, 0))})
        t1:Play() t1.Completed:Wait()
        task.wait(0.2)

        -- 2. الانطلاق بسرعة 500 للنهاية
        table.sort(targets, function(a, b) return a.Position.Magnitude < b.Position.Magnitude end)
        local final = targets[#targets]
        local dist = (hrp.Position - final.Position).Magnitude
        
        local t2 = TweenService:Create(hrp, TweenInfo.new(dist/500, Enum.EasingStyle.Linear), {CFrame = CFrame.new(final.Position + Vector3.new(0, 7, 0))})
        t2:Play()
        
        t2.Completed:Connect(function()
            setPhysics(false)
            isMoving = false
            BlackFrame.Visible = false -- إخفاء الشاشة السوداء عند الوصول النهائي
        end)
    end
end

-- 6. تشغيل الأزرار
OpenBtn.MouseButton1Click:Connect(function() MainFrame.Visible = not MainFrame.Visible end)

local ActionBtn = Instance.new("TextButton", MainFrame)
ActionBtn.Size = UDim2.new(0.9, 0, 0, 50)
ActionBtn.Position = UDim2.new(0.05, 0, 0.35, 0)
ActionBtn.BackgroundColor3 = Color3.fromRGB(85, 60, 160)
ActionBtn.Text = "🚀 بـدء الـوصـول"
ActionBtn.TextColor3 = Color3.new(1, 1, 1)
ActionBtn.Font = Enum.Font.SourceSansBold
ActionBtn.TextSize = 18
Instance.new("UICorner", ActionBtn)

ActionBtn.MouseButton1Click:Connect(startArrival)
