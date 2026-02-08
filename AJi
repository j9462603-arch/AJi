local MarketplaceService = Game:GetService("MarketplaceService")

-- إعدادات البوابة
local gate = script.Parent -- يفترض أن السكربت داخل الجزء (Part)
local gamePassId = 12345678 -- استبدل هذا الرقم بـ ID القيم باس الخاص بك

gate.Touched:Connect(function(hit)
	local character = hit.Parent
	local player = game.Players:GetPlayerFromCharacter(character)
	
	if player then
		-- التحقق إذا كان اللاعب يملك القيم باس
		local hasPass = false
		
		local success, message = pcall(function()
			hasPass = MarketplaceService:UserOwnsGamePassAsync(player.UserId, gamePassId)
		end)
		
		if success and hasPass then
			-- جعل البوابة شفافة وتسمح بالمرور
			gate.CanCollide = false
			gate.Transparency = 0.5 -- درجة الشفافية (0.5 تعني شبه شفاف)
			
			wait(3) -- المدة التي تبقى فيها البوابة مفتوحة
			
			-- إعادة البوابة لحالتها الطبيعية
			gate.CanCollide = true
			gate.Transparency = 0 -- عودة البوابة صلبة وغير شفافة
		else
			-- اختيارياً: يمكنك إضافة تنبيه للاعب هنا أنه لا يملك الـ VIP
			print("اللاعب لا يملك صلاحية الـ VIP")
		end
	end
end)
