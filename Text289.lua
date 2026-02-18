local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local HumFolder = Workspace:WaitForChild("Hum")
local kit = Workspace:WaitForChild("Kit")
local garge = kit:WaitForChild("Garge")
local door = garge:WaitForChild("Door")
local button = garge:WaitForChild("Button")

local CLOSED_SIZE = Vector3.new(11.138, 5.964, 0.094)
local TELEPORT_OFFSET = Vector3.new(0,3,0)

-------------------------------------------------
-- ROOT
-------------------------------------------------
local function getRoot()
	local char = player.Character
	if not char then return nil end
	return char:FindFirstChild("HumanoidRootPart")
		or char:FindFirstChild("Torso")
		or char:FindFirstChild("UpperTorso")
end

-------------------------------------------------
-- TELEPORT
-------------------------------------------------
local function teleportTo(pos)
	local root = getRoot()
	if root then
		root.CFrame = CFrame.new(pos)
	end
end

-------------------------------------------------
-- FIRE PROMPT
-------------------------------------------------
local function fireDoorPrompt()
	local prompt = button:FindFirstChildOfClass("ProximityPrompt")
	if prompt and prompt.Enabled then
		pcall(function()
			fireproximityprompt(prompt)
		end)
	end
end

-------------------------------------------------
-- CHECK DOOR CLOSED
-------------------------------------------------
local function isDoorClosed()
	return (door.Size - CLOSED_SIZE).Magnitude <= 0.01
end

local function waitUntilClosed()
	while not isDoorClosed() do
		door:GetPropertyChangedSignal("Size"):Wait()
	end
end

-------------------------------------------------
-- CICLO SECUNDARIO DE OLDMNA
-------------------------------------------------
local function handleOldMna()
	while true do
		local oldMan = HumFolder:FindFirstChild("OldMna")
		if oldMan then
			-- Teleport cerca del botón
			teleportTo(button.Position + TELEPORT_OFFSET)
			task.wait(0.2)

			-- Cerrar puerta
			fireDoorPrompt()
			waitUntilClosed()

			-- Esperar 3 segundos con la puerta cerrada
			task.wait(3)

			-- Abrir puerta
			fireDoorPrompt()

			-- Esperar 1 segundo antes de repetir el ciclo
			task.wait(1)
		else
			-- Esperar un poco si OldMna no está presente
			task.wait(1)
		end
	end
end

-------------------------------------------------
-- INICIAR CICLO
-------------------------------------------------
task.spawn(handleOldMna)
