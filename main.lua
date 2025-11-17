local mod = RegisterMod("Conjoined Babies", 1)

local CONJOINED_COUNTER_COLLECTIBLE = Isaac.GetItemIdByName("conjoined counter")

local LIL_HAUNT = CollectibleType.COLLECTIBLE_LIL_HAUNT
local CHARGED_BABY = CollectibleType.COLLECTIBLE_CHARGED_BABY
local LIL_MONSTRO = CollectibleType.COLLECTIBLE_LIL_MONSTRO
local LIL_GISH = CollectibleType.COLLECTIBLE_LITTLE_GISH

local CONJOINED_COUNTER = 0

-- List of babies that will count to conjoined
local conjoinedTriggerItems = {
    LIL_HAUNT,
    CHARGED_BABY,
    LIL_MONSTRO,
    LIL_GISH
}


---@param player (EntityPlayer) 
---@param cacheFlag (CacheFlag)
function mod:OnCacheEvaluate(player, cacheFlag)

   
    if cacheFlag == CacheFlag.CACHE_FAMILIARS then


        -- counting how much babies the player have to conjoined get triggered
        local TOTAL_TRIGGER_FAMILIARS = 0
        for _, itemID in ipairs(conjoinedTriggerItems) do
            TOTAL_TRIGGER_FAMILIARS = TOTAL_TRIGGER_FAMILIARS + player:GetCollectibleNum(itemID)
        end

        
        
        -- couting conjoined 
        if TOTAL_TRIGGER_FAMILIARS > CONJOINED_COUNTER and CONJOINED_COUNTER < 3 then

            CONJOINED_COUNTER = CONJOINED_COUNTER + 1
        
            player:AddCollectible(CONJOINED_COUNTER_COLLECTIBLE, 0, true)

            player:RemoveCollectible(CONJOINED_COUNTER_COLLECTIBLE, true, ActiveSlot.SLOT_PRIMARY, false)
        end
    end
end

mod:AddCallback(ModCallbacks.MC_EVALUATE_CACHE, mod.OnCacheEvaluate)

mod:AddCallback(ModCallbacks.MC_PRE_GAME_EXIT, function()
    CONJOINED_COUNTER = 0
end
)
mod:AddCallback(ModCallbacks.MC_POST_GAME_END, function()
    CONJOINED_COUNTER = 0
end
)