local TweenService = game:GetService("TweenService")

local OptionsMenu = {}

function OptionsMenu.create(parent: ScreenGui)
	local optionsFrame = Instance.new("Frame")
	optionsFrame.Name = "OptionsMenu"
	optionsFrame.Size = UDim2.new(1, 0, 1, 0)
	optionsFrame.BackgroundColor3 = Color3.fromRGB(255, 120, 60)
	optionsFrame.BorderSizePixel = 0
	optionsFrame.Visible = false
	optionsFrame.Parent = parent

	local gradient = Instance.new("UIGradient")
	gradient.Color = ColorSequence.new{
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 140, 80)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 100, 40))
	}
	gradient.Rotation = 45
	gradient.Parent = optionsFrame

	local titleLabel = Instance.new("TextLabel")
	titleLabel.Name = "Title"
	titleLabel.Size = UDim2.new(0.6, 0, 0.15, 0)
	titleLabel.Position = UDim2.new(0.2, 0, 0.1, 0)
	titleLabel.BackgroundTransparency = 1
	titleLabel.Text = "OPÇÕES"
	titleLabel.Font = Enum.Font.GothamBold
	titleLabel.TextSize = 72
	titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	titleLabel.TextStrokeTransparency = 0.3
	titleLabel.TextStrokeColor3 = Color3.fromRGB(150, 40, 20)
	titleLabel.Parent = optionsFrame

	local placeholderLabel = Instance.new("TextLabel")
	placeholderLabel.Name = "Placeholder"
	placeholderLabel.Size = UDim2.new(0.6, 0, 0.3, 0)
	placeholderLabel.Position = UDim2.new(0.2, 0, 0.3, 0)
	placeholderLabel.BackgroundTransparency = 1
	placeholderLabel.Text = "Volume da música\nEfeitos sonoros\nQualidade gráfica\n\n(Em breve...)"
	placeholderLabel.Font = Enum.Font.Gotham
	placeholderLabel.TextSize = 26
	placeholderLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	placeholderLabel.TextStrokeTransparency = 0.8
	placeholderLabel.Parent = optionsFrame

	local backButton = Instance.new("TextButton")
	backButton.Name = "BackButton"
	backButton.Size = UDim2.new(0.35, 0, 0.12, 0)
	backButton.Position = UDim2.new(0.325, 0, 0.75, 0)
	backButton.BackgroundColor3 = Color3.fromRGB(230, 70, 50)
	backButton.BorderSizePixel = 0
	backButton.Text = "VOLTAR"
	backButton.Font = Enum.Font.GothamBold
	backButton.TextSize = 38
	backButton.TextColor3 = Color3.fromRGB(255, 255, 255)
	backButton.AutoButtonColor = false
	backButton.Parent = optionsFrame

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0.15, 0)
	corner.Parent = backButton

	backButton.MouseEnter:Connect(function()
		TweenService:Create(backButton, TweenInfo.new(0.15, Enum.EasingStyle.Quad), {
			BackgroundColor3 = Color3.fromRGB(250, 90, 70),
			Size = UDim2.new(0.37, 0, 0.12, 0)
		}):Play()
	end)

	backButton.MouseLeave:Connect(function()
		TweenService:Create(backButton, TweenInfo.new(0.15, Enum.EasingStyle.Quad), {
			BackgroundColor3 = Color3.fromRGB(230, 70, 50),
			Size = UDim2.new(0.35, 0, 0.12, 0)
		}):Play()
	end)

	return {
		Frame = optionsFrame,
		BackButton = backButton
	}
end

return OptionsMenu
