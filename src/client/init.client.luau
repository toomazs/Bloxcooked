local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterGui = game:GetService("StarterGui")

local MainMenu = require(script.UI.MainMenu)
local OptionsMenu = require(script.UI.OptionsMenu)
local CreditsMenu = require(script.UI.CreditsMenu)
local CameraController = require(script.CameraController)
local GameStateManager = require(script.GameStateManager)

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

task.wait(0.5)
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.EmotesMenu, false)

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "BloxCookedUI"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

local cameraController = CameraController.new()
local stateManager = GameStateManager.new(cameraController)

local mainMenu = MainMenu.create(screenGui)
local optionsMenu = OptionsMenu.create(screenGui)
local creditsMenu = CreditsMenu.create(screenGui)

local function showOnlyMenu(menuName: string)
	mainMenu.Frame.Visible = (menuName == "Main")
	optionsMenu.Frame.Visible = (menuName == "Options")
	creditsMenu.Frame.Visible = (menuName == "Credits")
end

mainMenu.PlayButton.Activated:Connect(function()
	print("[BloxCooked] Iniciando jogo...")
	showOnlyMenu("None")
	stateManager:SetState("Playing")
end)

mainMenu.OptionsButton.Activated:Connect(function()
	print("[BloxCooked] Abrindo opções...")
	showOnlyMenu("Options")
	stateManager:SetState("Options")
end)

mainMenu.CreditsButton.Activated:Connect(function()
	print("[BloxCooked] Abrindo créditos...")
	showOnlyMenu("Credits")
	stateManager:SetState("Credits")
end)

optionsMenu.BackButton.Activated:Connect(function()
	print("[BloxCooked] Voltando ao menu...")
	showOnlyMenu("Main")
	stateManager:SetState("Menu")
end)

creditsMenu.BackButton.Activated:Connect(function()
	print("[BloxCooked] Voltando ao menu...")
	showOnlyMenu("Main")
	stateManager:SetState("Menu")
end)

showOnlyMenu("Main")
stateManager:SetState("Menu")

print("[BloxCooked] Sistema de menu inicializado!")
print("[BloxCooked] Bem-vindo ao BloxCooked - Um jogo estilo Overcooked!")
