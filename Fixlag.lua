local Lighting = game:GetService("Lighting")
local Terrain = game:GetService("Workspace").Terrain

-- Fix Sky & Lighting
for _, v in pairs(Lighting:GetChildren()) do
    if v:IsA("Sky") or v:IsA("Atmosphere") or v:IsA("Clouds") then
        v:Destroy()
    end
end
Lighting.FogEnd = 2000
Lighting.FogColor = Color3.fromRGB(150, 150, 150)
Lighting.Ambient = Color3.fromRGB(100, 100, 100)
Lighting.OutdoorAmbient = Color3.fromRGB(100, 100, 100)
Lighting.GlobalShadows = false

-- Fix Terrain & Grass
Terrain.Decoration = false
Terrain.WaterWaveSize = 0
Terrain.WaterWaveSpeed = 0
Terrain.WaterReflectance = 0
Terrain.WaterTransparency = 0

-- Fix Objects & Trees
for _, v in pairs(game:GetService("Workspace"):GetDescendants()) do
    if v:IsA("BasePart") then
        v.Material = Enum.Material.Plastic
        v.Reflectance = 0
    end
    if v:IsA("Model") then
        local name = v.Name:lower()
        if name:find("tree") or name:find("grass") or name:find("bush") or name:find("leaf") then
            v:Destroy()
        end
    end
    if v:IsA("ParticleEmitter") or v:IsA("Trail") then
        v.Enabled = false
    end
end

settings().Rendering.QualityLevel = 1
