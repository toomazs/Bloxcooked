local Players = game:GetService("Players")

local CameraController = {}
CameraController.__index = CameraController

function CameraController.new()
	local self = setmetatable({}, CameraController)

	self.player = Players.LocalPlayer
	self.camera = workspace.CurrentCamera
	self.enabled = false

	self.fixedPosition = Vector3.new(0, 30, 25)
	self.lookAtPosition = Vector3.new(0, 0, 0)
	self.fieldOfView = 70

	return self
end

function CameraController:Enable()
	if self.enabled then return end

	self.enabled = true
	self.camera.CameraType = Enum.CameraType.Scriptable

	self.camera.CFrame = CFrame.new(self.fixedPosition, self.lookAtPosition)
	self.camera.FieldOfView = self.fieldOfView

	print("[CameraController] Câmera fixa ativada em", self.fixedPosition)
end

function CameraController:Disable()
	if not self.enabled then return end

	self.enabled = false

	self.camera.CameraType = Enum.CameraType.Custom

	print("[CameraController] Câmera normal restaurada")
end

function CameraController:SetFixedPosition(position: Vector3)
	self.fixedPosition = position
	if self.enabled then
		self.camera.CFrame = CFrame.new(self.fixedPosition, self.lookAtPosition)
	end
end

function CameraController:SetLookAtPosition(position: Vector3)
	self.lookAtPosition = position
	if self.enabled then
		self.camera.CFrame = CFrame.new(self.fixedPosition, self.lookAtPosition)
	end
end

function CameraController:SetFieldOfView(fov: number)
	self.fieldOfView = fov
	if self.enabled then
		self.camera.FieldOfView = self.fieldOfView
	end
end

return CameraController
