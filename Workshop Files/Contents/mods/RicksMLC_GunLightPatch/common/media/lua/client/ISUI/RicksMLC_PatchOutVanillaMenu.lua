-- Remove the vanilla recipes related to GunLight battery insert/remove

require "ISInventoryPaneContextMenu"

local function isRecipeValidForContextMenu(item, recipe)
    if item:getFullType() == "Base.GunLight" or item:getFullType() == "Base.Battery" then
        if (recipe:getName() == "RemoveBattery" or recipe:getName() == "InsertBattery") then
            return false
        end
    end
    if item:getFullType() == "Base.Battery" then
        if (recipe:getName() == "RicksMLCGunLightPatchRemoveBattery" or recipe:getName() == "RicksMLCGunLightPatchInsertBattery") then
            return false
        end
    end
    return true
end

local old_ISInventoryPaneContextMenu_addNewCraftingDynamicalContextMenu = ISInventoryPaneContextMenu.addNewCraftingDynamicalContextMenu
function ISInventoryPaneContextMenu.addNewCraftingDynamicalContextMenu(selectedItem, context, recipeList, player, containerList)
    
    if not (selectedItem:getFullType() == "Base.GunLight" or selectedItem:getFullType() == "Base.Battery") then
        return old_ISInventoryPaneContextMenu_addNewCraftingDynamicalContextMenu(selectedItem, context, recipeList, player, containerList)
    end

    local filteredRecipeList = ArrayList.new()
    for i=0, recipeList:size()-1 do
        local recipe = recipeList:get(i)
        if isRecipeValidForContextMenu(selectedItem, recipe) then
            filteredRecipeList:add(recipe)
        end
    end
    return old_ISInventoryPaneContextMenu_addNewCraftingDynamicalContextMenu(selectedItem, context, filteredRecipeList, player, containerList)
end