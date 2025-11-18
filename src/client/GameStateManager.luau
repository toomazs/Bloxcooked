local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")

local GameStateManager = {}
GameStateManager.__index = GameStateManager

export type GameState = "Menu" | "Playing" | "Options" | "Credits"

function GameStateManager.new(cameraController)
	local self = setmetatable({}, GameStateManager)

	self.currentState = "Menu" :: GameState
	self.cameraController = cameraController
	self.player = Players.LocalPlayer

	return self
end

function GameStateManager:SetState(newState: GameState)
	print("[GameStateManager] Mudando estado de", self.currentState, "para", newState)

	local oldState = self.currentState
	self.currentState = newState

	if newState == "Playing" then
		self:EnterPlayingState()
	elseif newState == "Menu" then
		self:EnterMenuState()
	end
end

function GameStateManager:EnterPlayingState()
	self.cameraController:Enable()

	local playerGui = self.player:WaitForChild("PlayerGui")
	pcall(function()
		StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, true)
	end)

	print("[GameStateManager] Entrando no modo de jogo - câmera fixa ativada")
end

function GameStateManager:EnterMenuState()
	self.cameraController:Disable()

	local playerGui = self.player:WaitForChild("PlayerGui")
	pcall(function()
		StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, true)
	end)

	print("[GameStateManager] Voltando ao menu")
end

function GameStateManager:GetState(): GameState
	return self.currentState
end

return GameStateManager
