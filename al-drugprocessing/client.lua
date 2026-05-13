local ESX = exports['es_extended']:getSharedObject()
local targets = {}
local objs = {}
local zones = {}
local plants = {}
local isHarvesting = false
local tablesToRemove = {
    [`prop_tool_bench02`] = true
}
local isInside = false


function Notify(text, type)
    lib.notify({
        title = 'Drug Processing',
        description = text,
        type = type or 'error',
        position = 'top',
        duration = 5000,
    })
end


RegisterNetEvent('esx:playerLoaded', function()
    for k,v in pairs(Config.Locations) do
        SetupZones(k)
        SetupTargets(k)
    end
    CreatePlants()
end)


function DistCheck(coord1, coord2, dist)
    return #(coord1 - coord2) <= dist and true or false
end

AddEventHandler('onResourceStop', function(resource)
    if GetCurrentResourceName() == resource then
        DestroyInside()
        for k,v in pairs(zones) do
            v:destroy()
        end
    end
end)

function DestroyInside()
    for k,v in pairs(targets) do
        exports.ox_target:removeZone(v)
        targets[k] = nil
    end

    for k,v in pairs(objs) do
        if DoesEntityExist(v) then 
            DeleteEntity(v)
        end
        objs[k] = nil
    end

    for k,v in pairs(Config.Harvest) do
        if plants[k] then
            for id, plant in pairs(plants[k]) do
                if DoesEntityExist(plant) then 
                    DeleteEntity(plant)
                end
                plants[k][id] = nil
            end
        end
    end
end

-- AddEventHandler('onResourceStart', function(r)
--     if GetCurrentResourceName() ~= r then return end
--     for k,v in pairs(Config.Locations) do
--         SetupZones(k)
--         SetupTargets(k)
--     end
--     CreatePlants()
-- end)

function CreatePlants()
    for index, _ in pairs(Config.Harvest) do
        if not plants[index] then plants[index] = {} end
        CreateThread(function()
            while true do
                if #plants[index] < 20 then
                    lib.requestModel(Config.plantData[index].model)
                    local plantCoords = GeneratePlantCoords(Config.Harvest[index][math.random(#Config.Harvest[index])], index)
                    if plantCoords then
                        plants[index][#plants[index]+1] = CreateObject(Config.plantData[index].model, plantCoords.x, plantCoords.y, plantCoords.z, false, true, false)
                        local currentIndex = #plants[index]
                        local plantEntity = plants[index][currentIndex]
                        PlaceObjectOnGroundProperly(plantEntity)
                        FreezeEntityPosition(plantEntity, true)
                        exports['ox_target']:addLocalEntity(plantEntity, {
                            {
                                icon = 'fas fa-plant-wilt',
                                label = "Harvest Plant",
                                canInteract = function()
                                    return not isHarvesting
                                end,
                                onSelect = function(data)
                                    isHarvesting = true
                                    Config.Locations[index].harvest.targets[1].coords = data.coords
                                    Interaction(Config.Locations[index].harvest,'harvest', 1, index)
                                    DeleteEntity(plantEntity)
                                    table.remove(plants[index], currentIndex)
                                end,
                                distance = 2.5,
                            },
                        })
                        SetModelAsNoLongerNeeded(Config.plantData[index].model)
                    end
                end
                Wait(1000)
            end
        end)
    end
end

function SetupInsideHarvest(index)
    if not Config.Harvest[index] then return end
    if not plants[index] then plants[index] = {} end

    CreateThread(function()
        while isInside do 
            local objects = GetGamePool("CObject")
            local pedCoords = GetEntityCoords(PlayerPedId())
            for _, entity in pairs(objects) do
                if DistCheck(GetEntityCoords(entity), pedCoords, 100.0) then
                    local model = GetEntityModel(entity)
                    if tablesToRemove[tonumber(model)] then
                        SetEntityAsMissionEntity(entity, false, false)
                        DeleteEntity(entity)
                    end
                end
            end
            Wait(7000)
        end
    end)
end


function Interaction(drug, typeOfFarm, targetId, index)
    local location, item, itemToRemove, process = nil, nil, nil, nil
    for k, v in pairs(drug.targets) do
        if #(GetEntityCoords(PlayerPedId()) - vector3(v.coords.x, v.coords.y, v.coords.z)) <= 5.0 then
            location, item, itemToRemove, process = vector3(v.coords.x, v.coords.y, v.coords.z), v.neededItems, v.returnItems, v.progress
        end
    end

    if not location or not item or not itemToRemove or not process then
        Notify('You aren\'t close enough', 'error')
        return
    end

    if #item > 0 then
        for k, v in pairs(item) do
            if exports.ox_inventory:Search('count', k) == 0 then return Notify('You do not have ' .. v.. ' ' .. k) end
        end
    end
    
    if lib.progressBar({
        position = 'bottom',
        duration = process.duration,
        label = process.label,
        useWhileDead = false,
        canCancel = true,
        disable = {
            move = true,
            combat = true
        },
        anim = {
            dict = typeOfFarm == 'harvest' and Config.plantData[index].harvest.dict or 'mini@repair',
            clip = typeOfFarm == 'harvest' and Config.plantData[index].harvest.anim or 'fixing_a_ped',
            flag = typeOfFarm == 'harvest' and 0 or 49
        }})
    then
        TriggerServerEvent('al-drugprocessing:PUF', typeOfFarm, targetId, index) 
    end

    if typeOfFarm == 'harvest' then
        isHarvesting = false
        drug.targets[targetId].coords = nil
    end
end


function SetupZones(index)
    if not Config.Zones[index] then return end
    zones[index] = PolyZone:Create(Config.Zones[index], {
        name = 'drug_processing_zone_' .. index,
        debugPoly = Config.Debug,
    })

    zones[index]:onPlayerInOut(function(isPointInside)
        isInside = isPointInside
        if isPointInside then
            TriggerServerEvent('al-drugprocessing:enterZone', index)
            if Config.Harvest[index] then
                SetupInsideHarvest(index)
            end
        else
            for k,v in pairs(Config.Harvest) do
                if plants[k] then
                    for id, plant in pairs(plants[k]) do
                        if DoesEntityExist(plant) then 
                            DeleteEntity(plant)
                        end
                        plants[k][id] = nil
                    end
                end
            end
        end
    end)

    if Config.Enter[index] then
        SetupTeleport(index)
    end
end

function SetupTeleport(index)
    local data = Config.Enter[index]
    if not Config.Locations[index] then return end
    if not Config.Locations[index].teleport then Config.Locations[index].teleport = {} end
    if not data or not data.coords or not data.teleport then return end
    Config.Locations[index].teleport.enter = exports.ox_target:addBoxZone({
        coords = vector3(data.coords.x, data.coords.y, data.coords.z),
        size = vec3(2.5, 2.5, 2.5),
        rotation = data.coords.w,
        debug = Config.Debug,
        options = {
            {
                icon = "fas fa-door-open",
                label = "Enter",
                onSelect = function(data)
                    teleportPlayer(index, false)
                end,
            }
        },
        distance = 2.5,
    })

    Config.Locations[index].teleport.leave = exports.ox_target:addBoxZone({
        name = index.."_leave",
        coords = vector3(data.teleport.x, data.teleport.y, data.teleport.z),
        size = vec3(2.5, 2.5, 2.5),
        rotation = data.teleport.w,
        debug = Config.Debug,
        options = {
            {
                icon = "fas fa-door-open",
                label = "Leave",
                onSelect = function(data)
                    teleportPlayer(index, true)
                end,
            }
        },
        distance = 2.5,
    })
end

function teleportPlayer(index, isLeaving)
    local data = Config.Enter[index]
    if not data or not data.teleport or not data.coords then return end
    local playerPed = PlayerPedId()

    local coords = isLeaving and data.coords or data.teleport
    DoScreenFadeOut(800)
    Wait(1000)
    SetEntityCoords(playerPed, coords.x, coords.y, coords.z)
    SetEntityHeading(playerPed, coords.w)
    Wait(500)
    DoScreenFadeIn(800)
end

function SetupTargets(index)
    if not Config.Locations[index] then return end
    
    local selectedZone = Config.Locations[index]

    for k, v in pairs (selectedZone) do
        if not v then goto continue end
        if k == "harvest" then goto continue end
        if v.model then
            for _,b in pairs(v.model) do
            lib.requestModel(b.obj)
            objs[#objs+1] = CreateObject(b.obj, b.coords.x, b.coords.y, b.coords.z-1, false, false, false)
            SetEntityHeading(objs[#objs], b.coords.w)
            FreezeEntityPosition(objs[#objs], true)
            SetEntityInvincible(objs[#objs], true)
            SetModelAsNoLongerNeeded(b.obj)
            end
        end

        if v.targets then
            for a,b in pairs(v.targets) do
                exports.ox_target:addSphereZone({
                    name = tostring(a).."-"..tostring(b),
                    coords = b.coords,
                    radius = 0.4,
                    debug = Config.Debug,
                    options = {
                        label = b.progress.label,
                        icon = b.progress.icon or 'fas fa-pills',
                        onSelect = function()
                            Interaction(v,k,a,index)
                        end
                    },
                })
                targets[#targets+1] = tostring(a).."-"..tostring(b)
            end
        end
        ::continue::
    end
end


function ValidatePlantCoord(plantCoord, index)
    local materials = {
        ['0xE47A3E41'] = true,
        ['0x4F747B87'] = true,
        ['0xB34E900D'] = true,
        ['0x0D4C07E2'] = true,
        ['0x42251DC0'] = true
    }

    for _, v in pairs(plants[index]) do
        local dist = #(plantCoord - GetEntityCoords(v))
        if dist < 5 then
            return false
        end
    end

    local rayTest = StartShapeTestLosProbe(plantCoord.x, plantCoord.y, plantCoord.z, plantCoord.x, plantCoord.y, plantCoord.z-3, 1, 511, 7)
    local startTimer = GetGameTimer()
    local retval, _, _, _, materialHash = GetShapeTestResultIncludingMaterial(rayTest)
    while retval == 1 and (GetGameTimer() - startTimer < 1000) do
        Wait(1)
        retval, _, _, _, materialHash = GetShapeTestResultIncludingMaterial(rayTest)
    end
    if retval == 1 or retval == 0 then return false end
    if retval == 2 then
        local hashStr = string.format("0x%08X", (materialHash < 0) and (materialHash + 0x100000000) or materialHash)
        if not materials[hashStr] then
            return false
        end
    end
    return true
end

function GetCoordZPlant(x, y, height)
	local foundGround, z = GetGroundZFor_3dCoord(x, y, height, true)
	if foundGround then
		return z
	end
	return false
end

function GeneratePlantCoords(coords, index)
    if not Config.Harvest[index] then return end
    local startTime = GetGameTimer()
    while GetGameTimer() - startTime < 20000 do
        Wait(50)
        local modX = math.random(-15, 15)
        local modY = math.random(-15, 15)
        local plantCoordX = coords.x + modX
        local plantCoordY = coords.y + modY
        local coordZ = GetCoordZPlant(plantCoordX, plantCoordY, coords.z)
        if coordZ then
            local coord = vector3(plantCoordX, plantCoordY, coordZ)
            if ValidatePlantCoord(coord, index) then
                return coord
            end
        end
    end
    return nil
end

