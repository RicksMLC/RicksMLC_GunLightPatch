-- Remove the vanilla recipes related to GunLight battery insert/remove

require "ISInventoryPaneContextMenu"

local old_ISInventoryPaneContextMenu_addNewCraftingDynamicalContextMenu = ISInventoryPaneContextMenu.addNewCraftingDynamicalContextMenu
function ISInventoryPaneContextMenu.addNewCraftingDynamicalContextMenu(selectedItem, context, recipeList, player, containerList)
    
    if selectedItem:getFullType() ~= "Base.GunLight" then
        return old_ISInventoryPaneContextMenu_addNewCraftingDynamicalContextMenu(selectedItem, context, recipeList, player, containerList)
    end

    local filteredRecipeList = ArrayList.new()
    for i=0, recipeList:size()-1 do
        local recipe = recipeList:get(i)
        if recipe:getName() ~= "RemoveBattery" and recipe:getName() ~= "InsertBattery" then
            filteredRecipeList:add(recipe)
        end
    end
    return old_ISInventoryPaneContextMenu_addNewCraftingDynamicalContextMenu(selectedItem, context, filteredRecipeList, player, containerList)
end