local TweenService = game:GetService("TweenService")

local CreditsMenu = {}

function CreditsMenu.create(parent: ScreenGui)
	local creditsFrame = Instance.new("Frame")
	creditsFrame.Name = "CreditsMenu"
	creditsFrame.Size = UDim2.new(1, 0, 1, 0)
	creditsFrame.BackgroundColor3 = Color3.fromRGB(255, 120, 60)
	creditsFrame.BorderSizePixel = 0
	creditsFrame.Visible = false
	creditsFrame.Parent = parent

	local gradient = Instance.new("UIGradient")
	gradient.Color = ColorSequence.new{
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 140, 80)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 100, 40))
	}
	gradient.Rotation = 45
	gradient.Parent = creditsFrame

	local titleLabel = Instance.new("TextLabel")
	titleLabel.Name = "Title"
	titleLabel.Size = UDim2.new(0.6, 0, 0.15, 0)
	titleLabel.Position = UDim2.new(0.2, 0, 0.1, 0)
	titleLabel.BackgroundTransparency = 1
	titleLabel.Text = "CRÉDITOS"
	titleLabel.Font = Enum.Font.GothamBold
	titleLabel.TextSize = 72
	titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	titleLabel.TextStrokeTransparency = 0.3
	titleLabel.TextStrokeColor3 = Color3.fromRGB(150, 40, 20)
	titleLabel.Parent = creditsFrame

	local creditsText = Instance.new("TextLabel")
	creditsText.Name = "CreditsText"
	creditsText.Size = UDim2.new(0.8, 0, 0.4, 0)
	creditsText.Position = UDim2.new(0.1, 0, 0.3, 0)
	creditsText.BackgroundTransparency = 1
	creditsText.Text = [[
BLOXCOOKED

─────────────────

Desenvolvimento: Eduardo Tomaz e Thiago Andréo
Engine: Roblox Studio
Framework: Rojo 7

]]
	creditsText.Font = Enum.Font.Gotham
	creditsText.TextSize = 24
	creditsText.TextColor3 = Color3.fromRGB(255, 255, 255)
	creditsText.TextYAlignment = Enum.TextYAlignment.Top
	creditsText.TextStrokeTransparency = 0.8
	creditsText.Parent = creditsFrame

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
	backButton.Parent = creditsFrame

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
		Frame = creditsFrame,
		BackButton = backButton
	}
end

return CreditsMenu
