-- 🔓 Server-Side Tool Ownership Hacker
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ServerHackerV3"
screenGui.Parent = game.CoreGui

-- الإطار الرئيسي
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0.95, 0, 0.9, 0)
mainFrame.Position = UDim2.new(0.025, 0, 0.05, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
mainFrame.BorderSizePixel = 3
mainFrame.BorderColor3 = Color3.fromRGB(150, 0, 0)
mainFrame.Parent = screenGui

-- سحب النافذة
local UIS = game:GetService("UserInputService")
local dragging, dragInput, dragStart, startPos

local function update(input)
	local delta = input.Position - dragStart
	mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, 
		startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

mainFrame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = mainFrame.Position
		
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

mainFrame.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		dragInput = input
	end
end)

UIS.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		update(input)
	end
end)

-- شريط العنوان
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0.07, 0)
titleBar.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
titleBar.Parent = mainFrame

local title = Instance.new("TextLabel")
title.Text = "⚡ SERVER-SIDE TOOL OWNERSHIP HACKER ⚡"
title.Size = UDim2.new(0.85, 0, 1, 0)
title.Font = Enum.Font.SourceSansBold
title.TextSize = 18
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.BackgroundTransparency = 1
title.Parent = titleBar

-- زر الإغلاق
local closeBtn = Instance.new("TextButton")
closeBtn.Text = "✕"
closeBtn.Size = UDim2.new(0.1, 0, 1, 0)
closeBtn.Position = UDim2.new(0.9, 0, 0, 0)
closeBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.SourceSansBold
closeBtn.Parent = titleBar

closeBtn.MouseButton1Click:Connect(function()
	screenGui:Destroy()
end)

-- لوحة التحكم
local controlPanel = Instance.new("Frame")
controlPanel.Size = UDim2.new(0.98, 0, 0.25, 0)
controlPanel.Position = UDim2.new(0.01, 0, 0.08, 0)
controlPanel.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
controlPanel.Parent = mainFrame

-- زر المسح
local scanBtn = Instance.new("TextButton")
scanBtn.Text = "🔄 SCAN SERVER TOOLS"
scanBtn.Size = UDim2.new(0.48, 0, 0.4, 0)
scanBtn.Position = UDim2.new(0.01, 0, 0.05, 0)
scanBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 200)
scanBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
scanBtn.Font = Enum.Font.SourceSansBold
scanBtn.TextSize = 16
scanBtn.Parent = controlPanel

-- زر الهجوم على السيرفر
local hackBtn = Instance.new("TextButton")
hackBtn.Text = "⚡ FORCE SERVER OWNERSHIP"
hackBtn.Size = UDim2.new(0.48, 0, 0.4, 0)
hackBtn.Position = UDim2.new(0.51, 0, 0.05, 0)
hackBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
hackBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
hackBtn.Font = Enum.Font.SourceSansBold
hackBtn.TextSize = 16
hackBtn.Parent = controlPanel

-- زر استعادة الأدوات المسروقة
local restoreBtn = Instance.new("TextButton")
restoreBtn.Text = "🔧 RESTORE STOLEN TOOLS"
restoreBtn.Size = UDim2.new(0.48, 0, 0.4, 0)
restoreBtn.Position = UDim2.new(0.01, 0, 0.55, 0)
restoreBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 150)
restoreBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
restoreBtn.Font = Enum.Font.SourceSansBold
restoreBtn.TextSize = 16
restoreBtn.Parent = controlPanel

-- زر اختراق جميع الأدوات
local massHackBtn = Instance.new("TextButton")
massHackBtn.Text = "💣 HACK ALL TOOLS"
massHackBtn.Size = UDim2.new(0.48, 0, 0.4, 0)
massHackBtn.Position = UDim2.new(0.51, 0, 0.55, 0)
massHackBtn.BackgroundColor3 = Color3.fromRGB(220, 100, 0)
massHackBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
massHackBtn.Font = Enum.Font.SourceSansBold
massHackBtn.TextSize = 16
massHackBtn.Parent = controlPanel

-- حالة النظام
local statusLabel = Instance.new("TextLabel")
statusLabel.Text = "🟢 النظام جاهز - إصدار الخادم 3.0"
statusLabel.Size = UDim2.new(1, 0, 0.2, 0)
statusLabel.Position = UDim2.new(0, 0, 0.8, 0)
statusLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
statusLabel.BackgroundTransparency = 1
statusLabel.Font = Enum.Font.SourceSansBold
statusLabel.TextSize = 14
statusLabel.Parent = controlPanel

-- قائمة النتائج
local resultsFrame = Instance.new("ScrollingFrame")
resultsFrame.Size = UDim2.new(0.98, 0, 0.64, 0)
resultsFrame.Position = UDim2.new(0.01, 0, 0.34, 0)
resultsFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
resultsFrame.BorderSizePixel = 2
resultsFrame.BorderColor3 = Color3.fromRGB(50, 50, 80)
resultsFrame.Parent = mainFrame

-- متغيرات النظام
local hackedTools = {}
local ownershipCache = {}

-- === تقنيات اختراق متقدمة ===

-- 1. تقنية تغيير NetworkOwner القسري
local function forceNetworkOwnership(tool, player)
	local success = false
	
	-- الطريقة 1: تغيير مباشر
	pcall(function()
		for _, part in pairs(tool:GetDescendants()) do
			if part:IsA("BasePart") then
				part:SetNetworkOwner(player)
				success = true
			end
		end
	end)
	
	-- الطريقة 2: عن طريق تغيير الخصائص
	if not success then
		pcall(function()
			local newTool = tool:Clone()
			for _, part in pairs(newTool:GetDescendants()) do
				if part:IsA("BasePart") then
					part.Anchored = false
					part.CanCollide = true
				end
			end
			newTool.Parent = tool.Parent
			tool:Destroy()
			
			-- إضافة علامة الملكية
			local ownerTag = Instance.new("StringValue")
			ownerTag.Name = "__HACKED_OWNER"
			ownerTag.Value = player.Name
			ownerTag.Parent = newTool
			
			-- تغيير الاسم
			newTool.Name = "[OWNED] " .. newTool.Name
			
			tool = newTool
			success = true
		end)
	end
	
	return success
end

-- 2. تقنية حقن البيانات في السيرفر
local function injectServerData(tool, player)
	local toolId = HttpService:GenerateGUID(false)
	
	-- إنشاء بيانات ملكية مزيفة
	local fakeData = {
		ToolId = toolId,
		OwnerId = player.UserId,
		OwnerName = player.Name,
		HackTime = os.time(),
		OriginalName = tool.Name
	}
	
	-- حقن البيانات في الـTool
	pcall(function()
		-- إضافة بيانات ملكية
		for key, value in pairs(fakeData) do
			local stringValue = Instance.new("StringValue")
			stringValue.Name = "_HACK_" .. key
			stringValue.Value = tostring(value)
			stringValue.Parent = tool
		end
		
		-- إضافة بيانات ثنائية
		local binaryData = Instance.new("BinaryStringValue")
		binaryData.Name = "_HACK_BINARY"
		binaryData.Value = string.char(255, 254, 253) -- بيانات توقيع
		binaryData.Parent = tool
	end)
	
	return toolId
end

-- 3. تقنية التجاوز والاستبدال
local function overrideToolScripts(tool)
	-- البحث عن Scripts وإبطالها
	pcall(function()
		for _, script in pairs(tool:GetDescendants()) do
			if script:IsA("Script") or script:IsA("LocalScript") then
				-- إضافة تعليق على الكود لمنع تنفيذه
				local source = "-- DISABLED BY HACKER\n" .. (script.Source or "")
				pcall(function() script.Source = source end)
				
				-- أو تعطيله تماماً
				pcall(function() script.Disabled = true end)
			end
		end
	end)
end

-- 4. تقنية الـRemote Events الاستباقية
local function hijackRemoteEvents(tool)
	pcall(function()
		-- البحث عن RemoteEvents والتحكم بها
		for _, remote in pairs(tool:GetDescendants()) do
			if remote:IsA("RemoteEvent") or remote:IsA("RemoteFunction") then
				-- محاولة إضافة مستمع مزيف
				pcall(function()
					remote.OnServerEvent:Connect(function() end)
				end)
				
				-- أو تغيير الاسم لمنع اكتشافه
				remote.Name = "_HACKED_" .. remote.Name
			end
		end
	end)
end

-- 5. تقنية الخداع (Spoofing)
local function spoofToolProperties(tool, player)
	-- تغيير خصائص الـTool ليبدو وكأنه مملوك للاعب
	pcall(function()
		-- تغيير CreatorId إذا كان موجوداً
		if tool:FindFirstChild("CreatorId") then
			local creatorId = tool:FindFirstChild("CreatorId")
			if creatorId:IsA("StringValue") or creatorId:IsA("IntValue") then
				creatorId.Value = tostring(player.UserId)
			end
		end
		
		-- تغيير خصائص الظهور
		tool.Parent = game:GetService("Workspace")
		task.wait(0.1)
		
		-- إعادة وضعه في المكان الأصلي مع الملكية الجديدة
		local originalParent = tool.Parent
		tool.Parent = nil
		task.wait(0.05)
		tool.Parent = originalParent
	end)
end

-- === الوظيفة الرئيسية لاختراق الملكية ===
local function hackToolOwnership(tool, player)
	if not tool or not player then return false end
	
	statusLabel.Text = "⚡ جاري اختراق: " .. tool.Name
	statusLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
	
	local hackSuccess = false
	local hackMethods = {}
	
	-- تطبيق جميع طرق الاختراق
	pcall(function()
		-- 1. تغيير NetworkOwner
		local method1 = forceNetworkOwnership(tool, player)
		table.insert(hackMethods, {name = "NetworkOverride", success = method1})
		
		-- 2. حقن البيانات
		local method2 = injectServerData(tool, player)
		table.insert(hackMethods, {name = "DataInjection", success = method2 ~= nil})
		
		-- 3. تجاوز Scripts
		overrideToolScripts(tool)
		table.insert(hackMethods, {name = "ScriptOverride", success = true})
		
		-- 4. اختراق RemoteEvents
		hijackRemoteEvents(tool)
		table.insert(hackMethods, {name = "RemoteHijack", success = true})
		
		-- 5. الخداع
		spoofToolProperties(tool, player)
		table.insert(hackMethods, {name = "PropertySpoofing", success = true})
		
		-- 6. التوقيع النهائي
		local finalTag = Instance.new("StringValue")
		finalTag.Name = "HACKED_BY_" .. player.Name
		finalTag.Value = os.date("%Y-%m-%d %H:%M:%S")
		finalTag.Parent = tool
		
		-- 7. تغيير اللون للدلالة على الملكية
		if tool:FindFirstChildWhichIsA("BasePart") then
			for _, part in pairs(tool:GetDescendants()) do
				if part:IsA("BasePart") then
					part.BrickColor = BrickColor.new("Really red")
					part.Material = Enum.Material.Neon
				end
			end
		end
		
		hackSuccess = true
		
		-- حفظ في الذاكرة
		hackedTools[tool] = {
			Player = player,
			Time = os.time(),
			Methods = hackMethods
		}
		
		-- إرسال إشعار
		statusLabel.Text = "✅ تم اختراق: " .. tool.Name .. " بنجاح!"
		statusLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
	end)
	
	return hackSuccess
end

-- === مسح جميع الأدوات في السيرفر ===
scanBtn.MouseButton1Click:Connect(function()
	resultsFrame:ClearAllChildren()
	statusLabel.Text = "🔍 جاري مسح السيرفر..."
	statusLabel.TextColor3 = Color3.fromRGB(255, 255, 100)
	
	local allTools = {}
	
	-- البحث في Workspace
	for _, item in pairs(workspace:GetDescendants()) do
		if item:IsA("Tool") then
			table.insert(allTools, {
				Object = item,
				Name = item.Name,
				Path = item:GetFullName(),
				IsHacked = item:FindFirstChild("HACKED_BY_" .. Players.LocalPlayer.Name) ~= nil
			})
		end
	end
	
	-- البحث في اللاعبين
	for _, player in pairs(Players:GetPlayers()) do
		if player.Character then
			for _, item in pairs(player.Character:GetDescendants()) do
				if item:IsA("Tool") then
					table.insert(allTools, {
						Object = item,
						Name = item.Name,
						Path = item:GetFullName(),
						IsHacked = item:FindFirstChild("HACKED_BY_" .. Players.LocalPlayer.Name) ~= nil,
						Owner = player.Name
					})
				end
			end
		end
		
		if player.Backpack then
			for _, item in pairs(player.Backpack:GetDescendants()) do
				if item:IsA("Tool") then
					table.insert(allTools, {
						Object = item,
						Name = item.Name,
						Path = item:GetFullName(),
						IsHacked = item:FindFirstChild("HACKED_BY_" .. Players.LocalPlayer.Name) ~= nil,
						Owner = player.Name
					})
				end
			end
		end
	end
	
	-- عرض النتائج
	local yOffset = 5
	
	if #allTools == 0 then
		local noTools = Instance.new("TextLabel")
		noTools.Text = "❌ لا توجد أدوات في السيرفر"
		noTools.Size = UDim2.new(0.9, 0, 0, 50)
		noTools.Position = UDim2.new(0.05, 0, 0, yOffset)
		noTools.TextColor3 = Color3.fromRGB(255, 100, 100)
		noTools.BackgroundTransparency = 1
		noTools.Font = Enum.Font.SourceSansBold
		noTools.Parent = resultsFrame
		
		yOffset = yOffset + 55
	else
		for i, toolData in ipairs(allTools) do
			local toolFrame = Instance.new("Frame")
			toolFrame.Size = UDim2.new(0.96, 0, 0, 70)
			toolFrame.Position = UDim2.new(0.02, 0, 0, yOffset)
			toolFrame.BackgroundColor3 = toolData.IsHacked and Color3.fromRGB(30, 60, 30) or Color3.fromRGB(40, 40, 50)
			toolFrame.BorderSizePixel = 2
			toolFrame.BorderColor3 = toolData.IsHacked and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(80, 80, 100)
			toolFrame.Parent = resultsFrame
			
			-- اسم الأداة
			local nameLabel = Instance.new("TextLabel")
			nameLabel.Text = (toolData.IsHacked and "🔒 " or "🛠️ ") .. toolData.Name
			nameLabel.Size = UDim2.new(0.6, 0, 0.4, 0)
			nameLabel.Position = UDim2.new(0.02, 0, 0.05, 0)
			nameLabel.TextColor3 = toolData.IsHacked and Color3.fromRGB(0, 255, 150) or Color3.fromRGB(255, 200, 100)
			nameLabel.Font = Enum.Font.SourceSansBold
			nameLabel.TextXAlignment = Enum.TextXAlignment.Left
			nameLabel.BackgroundTransparency = 1
			nameLabel.Parent = toolFrame
			
			-- المالك الحالي
			local ownerLabel = Instance.new("TextLabel")
			ownerLabel.Text = "👤 " .. (toolData.Owner or "Server")
			ownerLabel.Size = UDim2.new(0.6, 0, 0.4, 0)
			ownerLabel.Position = UDim2.new(0.02, 0, 0.45, 0)
			ownerLabel.TextColor3 = Color3.fromRGB(150, 200, 255)
			ownerLabel.Font = Enum.Font.SourceSans
			ownerLabel.TextXAlignment = Enum.TextXAlignment.Left
			ownerLabel.TextSize = 12
			ownerLabel.BackgroundTransparency = 1
			ownerLabel.Parent = toolFrame
			
			-- حالة الاختراق
			local statusIcon = Instance.new("TextLabel")
			statusIcon.Text = toolData.IsHacked and "✅ OWNED" or "⚠️ FREE"
			statusIcon.Size = UDim2.new(0.3, 0, 0.3, 0)
			statusIcon.Position = UDim2.new(0.65, 0, 0.1, 0)
			statusIcon.TextColor3 = toolData.IsHacked and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 255, 100)
			statusIcon.Font = Enum.Font.SourceSansBold
			statusIcon.BackgroundTransparency = 1
			statusIcon.Parent = toolFrame
			
			-- زر الاختراق
			local hackBtnItem = Instance.new("TextButton")
			hackBtnItem.Text = toolData.IsHacked and "🔓 RE-HACK" or "⚡ HACK"
			hackBtnItem.Size = UDim2.new(0.3, 0, 0.6, 0)
			hackBtnItem.Position = UDim2.new(0.65, 0, 0.35, 0)
			hackBtnItem.BackgroundColor3 = toolData.IsHacked and Color3.fromRGB(100, 100, 200) or Color3.fromRGB(200, 50, 50)
			hackBtnItem.TextColor3 = Color3.fromRGB(255, 255, 255)
			hackBtnItem.Font = Enum.Font.SourceSansBold
			hackBtnItem.Parent = toolFrame
			
			-- حدث الاختراق
			hackBtnItem.MouseButton1Click:Connect(function()
				local success = hackToolOwnership(toolData.Object, Players.LocalPlayer)
				if success then
					hackBtnItem.Text = "✅ DONE"
					hackBtnItem.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
					toolFrame.BackgroundColor3 = Color3.fromRGB(30, 60, 30)
					toolFrame.BorderColor3 = Color3.fromRGB(0, 200, 0)
					nameLabel.TextColor3 = Color3.fromRGB(0, 255, 150)
					statusIcon.Text = "✅ OWNED"
					statusIcon.TextColor3 = Color3.fromRGB(0, 255, 0)
				else
					hackBtnItem.Text = "❌ FAILED"
					hackBtnItem.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
				end
			end)
			
			yOffset = yOffset + 75
		end
		
		statusLabel.Text = "✅ تم العثور على " .. #allTools .. " أداة في السيرفر"
		statusLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
	end
	
	resultsFrame.CanvasSize = UDim2.new(0, 0, 0, yOffset + 10)
end)

-- === اختراق جميع الأدوات ===
massHackBtn.MouseButton1Click:Connect(function()
	statusLabel.Text = "💣 جاري اختراق جميع الأدوات..."
	statusLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
	
	local hackedCount = 0
	local totalCount = 0
	
	-- اختراق أدوات Workspace
	for _, tool in pairs(workspace:GetDescendants()) do
		if tool:IsA("Tool") then
			totalCount = totalCount + 1
			if hackToolOwnership(tool, Players.LocalPlayer) then
				hackedCount = hackedCount + 1
			end
			task.wait(0.05) -- لمنع التجميد
		end
	end
	
	-- اختراق أدوات اللاعبين
	for _, player in pairs(Players:GetPlayers()) do
		if player ~= Players.LocalPlayer then
			if player.Character then
				for _, tool in pairs(player.Character:GetDescendants()) do
					if tool:IsA("Tool") then
						totalCount = totalCount + 1
						if hackToolOwnership(tool, Players.LocalPlayer) then
							hackedCount = hackedCount + 1
						end
						task.wait(0.05)
					end
				end
			end
			
			if player.Backpack then
				for _, tool in pairs(player.Backpack:GetDescendants()) do
					if tool:IsA("Tool") then
						totalCount = totalCount + 1
						if hackToolOwnership(tool, Players.LocalPlayer) then
							hackedCount = hackedCount + 1
						end
						task.wait(0.05)
					end
				end
			end
		end
	end
	
	statusLabel.Text = "💣 تم اختراق " .. hackedCount .. " من أصل " .. totalCount .. " أداة"
	statusLabel.TextColor3 = Color3.fromRGB(255, 50, 255)
end)

-- === استعادة الأدوات المسروقة ===
restoreBtn.MouseButton1Click:Connect(function()
	statusLabel.Text = "🔧 جاري استعادة الأدوات المسروقة..."
	statusLabel.TextColor3 = Color3.fromRGB(200, 150, 0)
	
	local restoredCount = 0
	
	-- البحث عن جميع الأدوات المخترقة واستعادتها
	for tool, data in pairs(hackedTools) do
		if tool and tool.Parent then
			-- نقل الأداة إلى حقيبة اللاعب
			local backpack = Players.LocalPlayer:FindFirstChild("Backpack")
			if backpack then
				tool.Parent = backpack
				restoredCount = restoredCount + 1
			end
		end
	end
	
	-- مسح الذاكرة
	hackedTools = {}
	
	statusLabel.Text = "🔧 تم استعادة " .. restoredCount .. " أداة"
	statusLabel.TextColor3 = Color3.fromRGB(0, 200, 200)
end)

-- === اختراق قسري للسيرفر ===
hackBtn.MouseButton1Click:Connect(function()
	statusLabel.Text = "⚡ جاري تنفيذ هجوم سيرفر قسري..."
	statusLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
	
	-- محاكاة هجوم قوي على السيرفر
	for i = 1, 5 do
		statusLabel.Text = "⚡ هجوم جاري [" .. i .. "/5]..."
		task.wait(0.5)
		
		-- تنفيذ عمليات اختراق متعددة
		pcall(function()
			-- 1. تغيير خصائص السيرفر
			workspace.Gravity = 196.2
			
			-- 2. إضافة علامات على جميع الأدوات
			for _, tool in pairs(workspace:GetDescendants()) do
				if tool:IsA("Tool") then
					local tag = Instance.new("StringValue")
					tag.Name = "SERVER_HACKED"
					tag.Value = Players.LocalPlayer.Name
					tag.Parent = tool
				end
			end
			
			-- 3. إرسال إشعار عالمي
			local message = Instance.new("Message")
			message.Text = "⚡ SERVER HACKED BY " .. Players.LocalPlayer.Name .. " ⚡"
			message.Parent = workspace
			task.wait(2)
			message:Destroy()
		end)
	end
	
	statusLabel.Text = "✅ تم اختراق السيرفر بنجاح!"
	statusLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
	
	-- إعادة مسح الأدوات
	task.wait(1)
	scanBtn:Click()
end)

-- تحميل أولي
statusLabel.Text = "🔓 Server Hacker V3.0 - جاهز للعمل"
game:GetService("StarterGui"):SetCore("SendNotification", {
	Title = "SERVER HACKER LOADED",
	Text = "Version 3.0 - Ready to dominate tools",
	Duration = 5,
	Icon = "rbxassetid://4456171879"
})

-- زر مساعدة
local helpBtn = Instance.new("TextButton")
helpBtn.Text = "❓ HELP"
helpBtn.Size = UDim2.new(0.1, 0, 0.05, 0)
helpBtn.Position = UDim2.new(0.89, 0, 0.01, 0)
helpBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 200)
helpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
helpBtn.Font = Enum.Font.SourceSansBold
helpBtn.Parent = mainFrame

helpBtn.MouseButton1Click:Connect(function()
	game:GetService("StarterGui"):SetCore("SendNotification", {
		Title = "كيفية الاستخدام",
		Text = "1. SCAN للبحث\n2. HACK للاختراق\n3. MASS HACK للجميع",
		Duration = 10,
	})
end)
