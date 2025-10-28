-- Rick's MLC GunLightPatch
-- Manually handle battery remove and insert, as the vanilla crafting system does not handle it correctly for GunLights.

RicksMLC_GunLightPatch = {}

--         OnTest = RicksMLC_GunLightPatch.GunLightBattery_OnTest,
function RicksMLC_GunLightPatch.GunLightBattery_OnTest(item)
    if item:getFullType() == "Base.GunLight" or item:getFullType() == "Base.Battery" then
        return true
    end
    return false
end

function RicksMLC_GunLightPatch.GunLightBatteryRemove_OnCreate(_craftProcessor, player)
    local keptItems = _craftProcessor:getAllKeepInputItems()
    local gunlight = nil
    local battery = nil
    for i = 0,keptItems:size()-1 do
        local item = keptItems:get(i)
        if item:getFullType() == "Base.GunLight" then
            gunlight = item
        end
    end
    if not gunlight then return end
    local outputList = _craftProcessor:getToOutputItems()
    for i = 0,outputList:size()-1 do
        local item = outputList:getInventoryItem(i)
        if item:getFullType() == "Base.Battery" then
            battery = item
            break
        end
    end
    if not battery then return end
    battery:setCurrentUsesFloat(gunlight:getCurrentUsesFloat())
    gunlight:setCurrentUsesFloat(0.0)
end

function RicksMLC_GunLightPatch.GunLightBatteryInsert_OnCreate(_craftProcessor, player)
    local entity = _craftProcessor
    local consumedItems = entity:getAllConsumedItems()
    local keptItems = entity:getAllKeepInputItems()
    local battery = nil
    local gunlight = nil
    for i = 0,consumedItems:size()-1 do
        local item = consumedItems:get(i)
        if item:getFullType() == "Base.Battery" then
            battery = item
            break
        end
    end
    if not battery then return end

    for i = 0,keptItems:size()-1 do
        local item = keptItems:get(i)
        if item:getFullType() == "Base.GunLight" then
            gunlight = item
            break
        end
    end

    if gunlight then
        gunlight:setCurrentUsesFloat(battery:getCurrentUsesFloat());
    end
end

-------------------------------------------------------
-- Patch vanilla Insert/Remove Battery recipes to not operate on a GunLight
function RicksMLC_GunLightPatch.Vanilla_OnTest(item)
    if item:getFullType() ~= "Base.GunLight" then
        return true
    end
    return false
end

Events.OnKeyPressed.Add(function(key)
    if key == Keyboard.KEY_F10 then
        RicksMLC_GunLightPatch.PatchOutVanillaRecipes()
    end
end)

function RicksMLC_GunLightPatch.PatchOutVanillaRecipes()
    DebugLog.log(DebugType.Mod, "RicksMLC_GunLightPatch.PatchOutVanillaRecipes() Patching vanilla battery recipes")
    local recipes = CraftRecipeManager.getRecipesForTag("InHandCraft")
    for i=0,recipes:size()-1 do
        local recipe = recipes:get(i)
        if recipe:getName() == "RemoveBattery" or recipe:getName() == "InsertBattery" then
            DebugLog.log(DebugType.Mod, "RicksMLC: Patching vanilla battery recipe: "..recipe:getName())
            -- FIXME: THIS IS A MYSTERY: How to set the OnTest function properly?
            -- recipe:setOnTest(RicksMLC_GunLightPatch.Vanilla_OnTest)
        end
    end
end

Events.OnGameStart.Add(RicksMLC_GunLightPatch.PatchOutVanillaRecipes)