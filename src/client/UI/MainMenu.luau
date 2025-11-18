local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local MainMenu = {}

function MainMenu.create(parent: ScreenGui)
	local mainFrame = Instance.new("Frame")
	mainFrame.Name = "MainMenu"
	mainFrame.Size = UDim2.new(1, 0, 1, 0)
	mainFrame.BackgroundColor3 = Color3.fromRGB(255, 120, 60)
	mainFrame.BorderSizePixel = 0
	mainFrame.Parent = parent

	local gradient = Instance.new("UIGradient")
	gradient.Color = ColorSequence.new{
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 140, 80)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 100, 40))
	}
	gradient.Rotation = 45
	gradient.Parent = mainFrame

	local titleLabel = Instance.new("TextLabel")
	titleLabel.Name = "Title"
	titleLabel.Size = UDim2.new(0.8, 0, 0.2, 0)
	titleLabel.Position = UDim2.new(0.1, 0, 0.08, 0)
	titleLabel.BackgroundTransparency = 1
	titleLabel.Text = "BLOXCOOKED"
	titleLabel.Font = Enum.Font.GothamBold
	titleLabel.TextSize = 96
	titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	titleLabel.TextStrokeTransparency = 0.3
	titleLabel.TextStrokeColor3 = Color3.fromRGB(150, 40, 20)
	titleLabel.Parent = mainFrame

	local buttonsContainer = Instance.new("Frame")
	buttonsContainer.Name = "ButtonsContainer"
	buttonsContainer.Size = UDim2.new(0.4, 0, 0.5, 0)
	buttonsContainer.Position = UDim2.new(0.3, 0, 0.35, 0)
	buttonsContainer.BackgroundTransparency = 1
	buttonsContainer.Parent = mainFrame

	local listLayout = Instance.new("UIListLayout")
	listLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	listLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	listLayout.Padding = UDim.new(0.05, 0)
	listLayout.SortOrder = Enum.SortOrder.LayoutOrder
	listLayout.Parent = buttonsContainer

	local function createButton(name: string, text: string, order: number)
		local button = Instance.new("TextButton")
		button.Name = name
		button.Size = UDim2.new(0.9, 0, 0.22, 0)
		button.BackgroundColor3 = Color3.fromRGB(230, 70, 50)
		button.BorderSizePixel = 0
		button.Text = text
		button.Font = Enum.Font.GothamBold
		button.TextSize = 42
		button.TextColor3 = Color3.fromRGB(255, 255, 255)
		button.LayoutOrder = order
		button.AutoButtonColor = false
		button.Parent = buttonsContainer

		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0.15, 0)
		corner.Parent = button

		local shadow = Instance.new("ImageLabel")
		shadow.Name = "Shadow"
		shadow.Size = UDim2.new(1, 6, 1, 6)
		shadow.Position = UDim2.new(0, -3, 0, 3)
		shadow.AnchorPoint = Vector2.new(0, 0)
		shadow.BackgroundTransparency = 1
		shadow.Image = "rbxasset://textures/ui/GuiImagePlaceholder.png"
		shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
		shadow.ImageTransparency = 0.7
		shadow.ZIndex = button.ZIndex - 1
		shadow.Parent = button

		local shadowCorner = Instance.new("UICorner")
		shadowCorner.CornerRadius = UDim.new(0.15, 0)
		shadowCorner.Parent = shadow

		button.MouseEnter:Connect(function()
			local tween = TweenService:Create(button, TweenInfo.new(0.15, Enum.EasingStyle.Quad), {
				BackgroundColor3 = Color3.fromRGB(250, 90, 70),
				Size = UDim2.new(0.95, 0, 0.22, 0)
			})
			tween:Play()
		end)

		button.MouseLeave:Connect(function()
			local tween = TweenService:Create(button, TweenInfo.new(0.15, Enum.EasingStyle.Quad), {
				BackgroundColor3 = Color3.fromRGB(230, 70, 50),
				Size = UDim2.new(0.9, 0, 0.22, 0)
			})
			tween:Play()
		end)

		return button
	end

	local playButton = createButton("PlayButton", "JOGAR", 1)
	local optionsButton = createButton("OptionsButton", "OPÇÕES", 2)
	local creditsButton = createButton("CreditsButton", "CRÉDITOS", 3)

	return {
		Frame = mainFrame,
		PlayButton = playButton,
		OptionsButton = optionsButton,
		CreditsButton = creditsButton
	}
end

return MainMenu
