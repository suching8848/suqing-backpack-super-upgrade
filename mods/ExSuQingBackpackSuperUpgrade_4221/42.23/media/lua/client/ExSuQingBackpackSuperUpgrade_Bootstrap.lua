-- Modules belong to EX alone; the ordinary upgrade mod is optional.
require "TimedActions/ISInventoryTransferAction"
require "ExSuQingBackpackSuperUpgrade/Core"
require "ExSuQingBackpackSuperUpgrade/Capacity"
require "ExSuQingBackpackSuperUpgrade/Conversions"

local X = ExSuQingBackpackSuperUpgrade
Events.OnGameStart.Add(function()
    if not X.IsSinglePlayer() then
        print("[ExSuQingBackpackSuperUpgrade] single player only; EX inactive")
        return
    end
    -- Other audited capacity bridges finish during OnGameStart. Report only
    -- after their callbacks have completed. Never stack a second wrapper.
    local function settled()
        Events.OnTick.Remove(settled)
        if X.Capacity.installedEffective and not X.Capacity.installedTransfer then
            X.Capacity.Install()
        end
        if not X.Conversions.installed and LB_SewPatchesAction then X.Conversions.Install() end
        if not X.Conversions.installedVariant then X.Conversions.InstallVariant() end
        print("[ExSuQingBackpackSuperUpgrade] settled " .. X.version
        .. " capacityReady=" .. tostring(X.Capacity.IsReady())
        .. " conversionsReady=" .. tostring(X.Conversions.IsReady())
        .. " positionReady=" .. tostring(X.Conversions.IsVariantReady())
            .. "; no physical-stat writes; no personal-save migration")
    end
    Events.OnTick.Add(settled)
end)
