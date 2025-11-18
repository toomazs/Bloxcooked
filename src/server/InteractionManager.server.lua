local ProximityPromptService = game:GetService("ProximityPromptService")

local function attachItemToPlayer(item, player)
	local character = player.Character
	if not character then return end
	
	local hand = character:FindFirstChild("RightHand") or character:FindFirstChild("Right Arm")
	
	if hand then
		item.CFrame = hand.CFrame
		
		item.CanCollide = false
		item.Anchored = false 

		local weld = Instance.new("WeldConstraint")
		weld.Part0 = hand
		weld.Part1 = item
		weld.Parent = item 

		item.ProximityPrompt.Enabled = false
		
		print(player.Name .. " pegou o " .. item.Name)
	end
end

ProximityPromptService.PromptTriggered:Connect(function(promptObject, player)
	local item = promptObject.Parent
	
	attachItemToPlayer(item, player)
end)