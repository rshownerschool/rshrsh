local IMAGE_ID = "rbxassetid://117161647220952" -- put your image id here

local function addSurfaceImage(part)
	if not part:IsA("BasePart") then return end

	for _, face in ipairs(Enum.NormalId:GetEnumItems()) do
		local surfaceGui = Instance.new("SurfaceGui")
		surfaceGui.Name = "SurfaceImage_" .. face.Name
		surfaceGui.Face = face
		surfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
		surfaceGui.PixelsPerStud = 50
		surfaceGui.Parent = part

		local image = Instance.new("ImageLabel")
		image.Size = UDim2.new(1, 0, 1, 0)
		image.BackgroundTransparency = 1
		image.Image = IMAGE_ID
		image.Parent = surfaceGui
	end
end


-- Apply to everything already in workspace
for _, obj in ipairs(workspace:GetDescendants()) do
	addSurfaceImage(obj)
end

-- Apply to new parts added later
workspace.DescendantAdded:Connect(function(obj)
	addSurfaceImage(obj)
end)
