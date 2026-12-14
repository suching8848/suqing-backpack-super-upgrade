-- One shared client listener, whether the optional upgrade modules load alone or together.
-- No timed actions, material selection, inventory moves or save data writes here.
if isServer() or isClient() then return end
require "ExSuQingBackpackSuperUpgrade/Core"
local mod = ExSuQingBackpackSuperUpgrade
local role = "ex"
local U = SuQingBagCheck
if U then
    if U.revision == 1 then U.providers[role] = mod end
    return
end
U = { revision = 1, providers = {}, reported = {} }
SuQingBagCheck = U
U.providers[role] = mod

local function text(key, ...)
    return getText("IGUI_SuQingBag_" .. key, ...)
end

local function reportOnce(key, errorMessage)
    if U.reported[key] then return end
    U.reported[key] = true
    print("[SuQingBagCheck] " .. key .. " " .. tostring(errorMessage))
end

local function knoxActive(player)
    if not U.knox or not Knox or not player or type(Knox.forPlayer) ~= "function" then return false end
    local ok, enabled = pcall(Knox.forPlayer, player:getPlayerNum(), "inventory")
    return ok and enabled == true
end

-- Knox displays the character's real root inventory as Pockets. The B42 crafting
-- panel collects its sources from vanilla inventory tabs, which may still be stale.
-- Keep all native filters and ordering. Never import nested bags or extra loot.
local function ensureRoot(panel)
    local logic = panel.logic
    if not logic or not logic.getContainers or not logic.setContainers
        or not knoxActive(panel.player) or not ArrayList then return false end
    if logic.isCraftActionInProgress and logic:isCraftActionInProgress() then return false end
    local list = logic:getContainers()
    local root = panel.player:getInventory()
    if not list or not root or list:contains(root) then return false end
    local added = ArrayList.new()
    added:add(root)
    added:addAll(list)
    logic:setContainers(added)
    if panel.tooltipLogic then panel.tooltipLogic:setContainers(added) end
    if panel.recipesPanel then panel.recipesPanel:updateContainers(added) end
    if panel.inventoryPanel then panel.inventoryPanel:updateContainers(added) end
    reportOnce("pockets", "restored missing player inventory in handcraft sources")
    return true
end

local function installPanel()
    if U.panelHook or not ISHandCraftPanel or type(ISHandCraftPanel.updateContainers) ~= "function" then return end
    local original = ISHandCraftPanel.updateContainers
    U.panelHook = function(self, ...)
        local changed = original(self, ...)
        local ok, repaired = pcall(ensureRoot, self)
        if not ok then reportOnce("handcraft", repaired)
        elseif repaired then return true end
        return changed
    end
    ISHandCraftPanel.updateContainers = U.panelHook
end

-- Trigger the existing refresh path. Knox computes bag size from effective capacity
-- itself. Never rescale a grid here or rewrite custom cell layouts.
function U.refresh(player)
    if not knoxActive(player) then return end
    if ISHandCraftPanel then ISHandCraftPanel.drawDirty = true end
    local screen = KnoxScreen and KnoxScreen.instance
    if screen and screen.markAllDirty and screen.player and screen:player() == player then
        local ok, msg = pcall(screen.markAllDirty, screen)
        if not ok then reportOnce("grid", msg) end
    end
end

local function changed()
    if ISHandCraftPanel and getSpecificPlayer and knoxActive(getSpecificPlayer(0)) then ISHandCraftPanel.drawDirty = true end
end

local function install()
    if isClient() or isServer() or not Knox or not KnoxGrid or not getModInfoByID
        or not getActivatedMods then return end
    local mods = getActivatedMods()
    if not mods or not (mods:contains("KnoxInventoryBeta") or mods:contains("\\KnoxInventoryBeta")) then return end
    local info = getModInfoByID("KnoxInventoryBeta") or getModInfoByID("\\KnoxInventoryBeta")
    if not info or not info.getModVersion or tostring(info:getModVersion()) ~= "1.0-beta"
        or type(Knox.forPlayer) ~= "function" or type(KnoxGrid.containerKey) ~= "function" then
        reportOnce("unreviewed", "retaining native panel")
        return
    end
    U.knox = true
    installPanel()
    if not U.listeners then
        U.listeners = true
        Events.OnContainerUpdate.Add(changed)
        Events.OnClothingUpdated.Add(changed)
    end
end

local function matching(item)
    if not item or not instanceof(item, "InventoryContainer") then return end
    local ex, ordinary, auto = U.providers.ex, U.providers.normal, U.providers.auto
    if ex and ex.IsSupported(item) and (ex.upgradeTypes[item:getFullType()] or ex.GetRecord(item)) then
        return ex, "ex"
    end
    if ordinary and ordinary.IsManaged(item) then return ordinary, "normal" end
    if auto and auto.IsManaged(item) then return auto, "auto" end
end

local function describe(player, item)
    local provider, kind = matching(item)
    if not provider then return "unsupported" end
    if kind == "ex" then
        local ok, why = provider.CanUpgrade(item, player)
        return ok and "readyEX" or why, provider.cost.skill
    end
    local state = provider.GetState(item)
    local tier = state and state.nextLevel
    local ok, why = provider.CanUpgrade(item, player, tier or 1)
    if not ok then return why, tier and provider.tiers[tier].skill end
    return "readyTier", tier
end

local function check(player, item)
    if isServer() or isClient() then return end
    local key, arg = describe(player, item)
    local ex = U.providers.ex
    local active = knoxActive(player)
    local inv = player:getInventory()
    local root = item:getContainer() == inv and inv:getItems():contains(item)
    local tabs = "unknown"
    if active and ISInventoryPaneContextMenu and ISInventoryPaneContextMenu.getContainers then
        local ok, list = pcall(ISInventoryPaneContextMenu.getContainers, player)
        if ok and list then tabs = tostring(list:contains(inv)) end
    end
    local msg = getTextOrNull("IGUI_SuQingBag_" .. tostring(key)) and text(key, tostring(arg or "")) or text("other", tostring(key))
    print("[SuQingBagCheck] item=" .. tostring(item:getFullType()) .. " result=" .. tostring(key)
        .. " root=" .. tostring(root) .. " vanillaRoot=" .. tabs .. " knox=" .. tostring(active)
        .. " capacityReady=" .. tostring(ex and ex.Capacity and ex.Capacity.IsReady())
        .. " conversionsReady=" .. tostring(ex and ex.Conversions and ex.Conversions.IsReady()))
    if HaloTextHelper then HaloTextHelper.addText(player, msg) end
    if root then U.refresh(player) end
end

local function onMenu(playerNum, context, items)
    if isServer() or isClient() or not items or not context then return end
    local player = getSpecificPlayer(playerNum)
    if not player then return end
    local first = items[1]
    if type(first) == "table" and first.items then first = first.items[1] end
    if not matching(first) then return end
    context:addOption(text("menu"), player, check, first)
end

Events.OnFillInventoryObjectContextMenu.Add(onMenu)
Events.OnGameStart.Add(install)

