local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local Window = Rayfield:CreateWindow({Name = "Atton'un Atölyesi | Tam Hedef", KeySystem = false})
local Tab = Window:CreateTab("Görev Hileleri", 4483362458)

-- Videodaki "FINAL" tabelasını hedefleyen özel fonksiyon
local function GoToFinal()
    local found = false
    for _, obj in pairs(workspace:GetDescendants()) do
        -- Sadece "FINAL" yazan veya ona benzeyen parçayı ara
        if obj:IsA("BasePart") and (obj.Name == "FINAL" or obj.Name:find("Final")) then
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = obj.CFrame + Vector3.new(0, 3, 0) -- İçine girmemek için biraz yukarı
            found = true
            break
        end
    end
    if not found then Rayfield:Notify({Title = "Hata", Content = "FINAL noktası bulunamadı!", Duration = 3}) end
end

Tab:CreateButton({Name = "FINAL'a Işınlan", Callback = GoToFinal})
