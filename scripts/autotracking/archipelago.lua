-- this is an example/default implementation for AP autotracking
-- it will use the mappings defined in item_mapping.lua and location_mapping.lua to track items and locations via their ids
-- it will also keep track of the current index of on_item messages in CUR_INDEX
-- addition it will keep track of what items are local items and which one are remote using the globals LOCAL_ITEMS and GLOBAL_ITEMS
-- this is useful since remote items will not reset but local items might
-- if you run into issues when touching A LOT of items/locations here, see the comment about Tracker.AllowDeferredLogicUpdate in autotracking.lua
ScriptHost:LoadScript("scripts/autotracking/item_mapping.lua")
ScriptHost:LoadScript("scripts/autotracking/location_mapping.lua")
Tracker:FindObjectForCode("WID1"):SetOverlay("Act 1")
Tracker:FindObjectForCode("WID2"):SetOverlay("Act 2")
Tracker:FindObjectForCode("WID3"):SetOverlay("Act 3")
Tracker:FindObjectForCode("WIN1"):SetOverlay("Act 1")
Tracker:FindObjectForCode("WIN2"):SetOverlay("Act 2")
Tracker:FindObjectForCode("SCD1"):SetOverlay("Act 1")
Tracker:FindObjectForCode("SCD2"):SetOverlay("Act 2")
Tracker:FindObjectForCode("SCD3"):SetOverlay("Act 3")
Tracker:FindObjectForCode("SCN1"):SetOverlay("Act 1")
Tracker:FindObjectForCode("SCN2"):SetOverlay("Act 2")
Tracker:FindObjectForCode("SCB"):SetOverlay("Boss")
Tracker:FindObjectForCode("RRD1"):SetOverlay("Act 1")
Tracker:FindObjectForCode("RRD2"):SetOverlay("Act 2")
Tracker:FindObjectForCode("RRD3"):SetOverlay("Act 3")
Tracker:FindObjectForCode("RRN1"):SetOverlay("Act 1")
Tracker:FindObjectForCode("RRB"):SetOverlay("Boss")
Tracker:FindObjectForCode("CED1"):SetOverlay("Act 1")
Tracker:FindObjectForCode("CED2"):SetOverlay("Act 2")
Tracker:FindObjectForCode("CEN1"):SetOverlay("Act 1")
Tracker:FindObjectForCode("CEB"):SetOverlay("Boss")
Tracker:FindObjectForCode("DRD1"):SetOverlay("Act 1")
Tracker:FindObjectForCode("DRD2"):SetOverlay("Act 2")
Tracker:FindObjectForCode("DRD3"):SetOverlay("Act 3")
Tracker:FindObjectForCode("DRN1"):SetOverlay("Act 1")
Tracker:FindObjectForCode("DRN2"):SetOverlay("Act 2")
Tracker:FindObjectForCode("DRB"):SetOverlay("Boss")
Tracker:FindObjectForCode("ASD1"):SetOverlay("Act 1")
Tracker:FindObjectForCode("ASD2"):SetOverlay("Act 2")
Tracker:FindObjectForCode("ASN1"):SetOverlay("Act 1")
Tracker:FindObjectForCode("ASB"):SetOverlay("Boss")
Tracker:FindObjectForCode("ASD1"):SetOverlay("Act 1")
Tracker:FindObjectForCode("ASD2"):SetOverlay("Act 2")
Tracker:FindObjectForCode("ASN1"):SetOverlay("Act 1")
Tracker:FindObjectForCode("SSD1"):SetOverlay("Act 1")
Tracker:FindObjectForCode("SSD2"):SetOverlay("Act 2")
Tracker:FindObjectForCode("SSN1"):SetOverlay("Act 1")
Tracker:FindObjectForCode("JJD1"):SetOverlay("Act 1")
Tracker:FindObjectForCode("JJD2"):SetOverlay("Act 2")
Tracker:FindObjectForCode("JJD3"):SetOverlay("Act 3")
Tracker:FindObjectForCode("JJN1"):SetOverlay("Act 1")
Tracker:FindObjectForCode("JJN2"):SetOverlay("Act 2")
Tracker:FindObjectForCode("JJB"):SetOverlay("Boss")
Tracker:FindObjectForCode("EGGB"):SetOverlay("Act")
Tracker:FindObjectForCode("EGGN"):SetOverlay("Boss")
Tracker:FindObjectForCode("EGGD"):SetOverlay("Final")
-- used for hint tracking to quickly map hint status to a value from the Highlight enum
HINT_STATUS_MAPPING = {}
if Highlight then
	HINT_STATUS_MAPPING = {
		[20] = Highlight.Avoid,
		[40] = Highlight.None,
		[10] = Highlight.NoPriority,
		[0] = Highlight.Unspecified,
		[30] = Highlight.Priority,
	}
end

CUR_INDEX = -1
SLOT_DATA = nil
LOCAL_ITEMS = {}
GLOBAL_ITEMS = {}
function ApoCur()
    if Tracker:FindObjectForCode("ApoCur").Active then
        Tracker:FindObjectForCode("@Apotos Day Entrance Field/Windmill Isle Day Act 2/Completion").AvailableChestCount = Tracker:FindObjectForCode("@Apotos Day Entrance Field/Windmill Isle Day Act 2/Completion").AvailableChestCount - 1
    elseif Tracker:FindObjectForCode("ApoCur").Active == false then
        Tracker:FindObjectForCode("@Apotos Day Entrance Field/Windmill Isle Day Act 2/Completion").AvailableChestCount = Tracker:FindObjectForCode("@Apotos Day Entrance Field/Windmill Isle Day Act 2/Completion").AvailableChestCount + 1
    end
end
ScriptHost:AddWatchForCode("Apo2Cur", "ApoCur", ApoCur)
function MazCur()
    if Tracker:FindObjectForCode("MazCur").Active then
        Tracker:FindObjectForCode("@Mazuri Day Entrance Field/Savannah Citadel Day Act 1/Completion").AvailableChestCount = Tracker:FindObjectForCode("@Mazuri Day Entrance Field/Savannah Citadel Day Act 1/Completion").AvailableChestCount - 1
    elseif Tracker:FindObjectForCode("MazCur").Active == false then
        Tracker:FindObjectForCode("@Mazuri Day Entrance Field/Savannah Citadel Day Act 1/Completion").AvailableChestCount = Tracker:FindObjectForCode("@Mazuri Day Entrance Field/Savannah Citadel Day Act 1/Completion").AvailableChestCount + 1
    end
end
ScriptHost:AddWatchForCode("Maz1Cur", "MazCur", MazCur)
function SpaCur()
    if Tracker:FindObjectForCode("SpaCur").Active then
        Tracker:FindObjectForCode("@Spagonia Day Entrance Field/Rooftop Run Day Act 1/Completion").AvailableChestCount = Tracker:FindObjectForCode("@Spagonia Day Entrance Field/Rooftop Run Day Act 1/Completion").AvailableChestCount - 1
    elseif Tracker:FindObjectForCode("SpaCur").Active == false then
        Tracker:FindObjectForCode("@Spagonia Day Entrance Field/Rooftop Run Day Act 1/Completion").AvailableChestCount = Tracker:FindObjectForCode("@Spagonia Day Entrance Field/Rooftop Run Day Act 1/Completion").AvailableChestCount + 1
    end
end
ScriptHost:AddWatchForCode("Spa1Cur", "SpaCur", SpaCur)
function HolCur()
    if Tracker:FindObjectForCode("HolCur").Active then
        Tracker:FindObjectForCode("@Holoska Day Entrance Field/Cool Edge Day Act 1/Completion").AvailableChestCount = Tracker:FindObjectForCode("@Holoska Day Entrance Field/Cool Edge Day Act 1/Completion").AvailableChestCount - 1
    elseif Tracker:FindObjectForCode("HolCur").Active == false then
        Tracker:FindObjectForCode("@Holoska Day Entrance Field/Cool Edge Day Act 1/Completion").AvailableChestCount = Tracker:FindObjectForCode("@Holoska Day Entrance Field/Cool Edge Day Act 1/Completion").AvailableChestCount + 1
    end
end
ScriptHost:AddWatchForCode("Hol1Cur", "HolCur", HolCur)
function ChuCur()
    if Tracker:FindObjectForCode("ChuCur").Active then
        Tracker:FindObjectForCode("@Chun-Nan Day Entrance Field/Dragon Road Day Act 1/Completion").AvailableChestCount = Tracker:FindObjectForCode("@Chun-Nan Day Entrance Field/Dragon Road Day Act 1/Completion").AvailableChestCount - 1
    elseif Tracker:FindObjectForCode("ChuCur").Active == false then
        Tracker:FindObjectForCode("@Chun-Nan Day Entrance Field/Dragon Road Day Act 1/Completion").AvailableChestCount = Tracker:FindObjectForCode("@Chun-Nan Day Entrance Field/Dragon Road Day Act 1/Completion").AvailableChestCount + 1
    end
end
ScriptHost:AddWatchForCode("Chu1Cur", "ChuCur", ChuCur)
function ShaCur()
    if Tracker:FindObjectForCode("ShaCur").Active then
        Tracker:FindObjectForCode("@@Shamar Day Entrance Field/Arid Sands Day Act 1/Completion").AvailableChestCount = Tracker:FindObjectForCode("@Shamar Day Entrance Field/Arid Sands Day Act 1/Completion").AvailableChestCount - 1
    elseif Tracker:FindObjectForCode("ShaCur").Active == false then
        Tracker:FindObjectForCode("@Shamar Day Entrance Field/Arid Sands Day Act 1/Completion").AvailableChestCount = Tracker:FindObjectForCode("@Shamar Day Entrance Field/Arid Sands Day Act 1/Completion").AvailableChestCount + 1
    end
end
ScriptHost:AddWatchForCode("Sha1Cur", "ShaCur", ShaCur)
function EmpCur()
    if Tracker:FindObjectForCode("EmpCur").Active then
        Tracker:FindObjectForCode("@Empire City Day Entrance Field/Skyscraper Scamper Day Act 1/Completion").AvailableChestCount = Tracker:FindObjectForCode("@Empire City Day Entrance Field/Skyscraper Scamper Day Act 1/Completion").AvailableChestCount - 1
    elseif Tracker:FindObjectForCode("EmpCur").Active == false then
        Tracker:FindObjectForCode("@Empire City Day Entrance Field/Skyscraper Scamper Day Act 1/Completion").AvailableChestCount = Tracker:FindObjectForCode("@Empire City Day Entrance Field/Skyscraper Scamper Day Act 1/Completion").AvailableChestCount + 1
    end
end
ScriptHost:AddWatchForCode("Emp1Cur", "EmpCur", EmpCur)
function AdaCur()
    if Tracker:FindObjectForCode("AdaCur").Active then
        Tracker:FindObjectForCode("@Adabat Day Entrance Field/Jungle Joyride Day Act 1/Completion").AvailableChestCount = Tracker:FindObjectForCode("@Adabat Day Entrance Field/Jungle Joyride Day Act 1/Completion").AvailableChestCount - 1
    elseif Tracker:FindObjectForCode("AdaCur").Active == false then
        Tracker:FindObjectForCode("@Adabat Day Entrance Field/Jungle Joyride Day Act 1/Completion").AvailableChestCount = Tracker:FindObjectForCode("@Adabat Day Entrance Field/Jungle Joyride Day Act 1/Completion").AvailableChestCount + 1
    end
end
ScriptHost:AddWatchForCode("Ada1Cur", "AdaCur", AdaCur)
-- gets the data storage key for hints for the current player
-- returns nil when not connected to AP
function getHintDataStorageKey()
	if AutoTracker:GetConnectionState("AP") ~= 3 or Archipelago.TeamNumber == nil or Archipelago.TeamNumber == -1 or Archipelago.PlayerNumber == nil or Archipelago.PlayerNumber == -1 then
		if AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
			print("Tried to call getHintDataStorageKey while not connect to AP server")
		end
		return nil
	end
	return string.format("_read_hints_%s_%s", Archipelago.TeamNumber, Archipelago.PlayerNumber)
end

-- resets an item to its initial state
function resetItem(item_code, item_type)
	local obj = Tracker:FindObjectForCode(item_code)
	if obj then
		item_type = item_type or obj.Type
		if AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
			print(string.format("resetItem: resetting item %s of type %s", item_code, item_type))
		end
		if item_type == "toggle" or item_type == "toggle_badged" then
			obj.Active = false
		elseif item_type == "progressive" or item_type == "progressive_toggle" then
			obj.CurrentStage = 0
			obj.Active = false
		elseif item_type == "consumable" then
			obj.AcquiredCount = 0
		elseif item_type == "custom" then
		-- your code for your custom lua items goes here
		elseif item_type == "static" and AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
			print(string.format("resetItem: tried to reset static item %s", item_code))
		elseif item_type == "composite_toggle" and AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
			print(string.format(
				"resetItem: tried to reset composite_toggle item %s but composite_toggle cannot be accessed via lua." ..
				"Please use the respective left/right toggle item codes instead.", item_code))
		elseif AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
			print(string.format("resetItem: unknown item type %s for code %s", item_type, item_code))
		end
	elseif AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
		print(string.format("resetItem: could not find item object for code %s", item_code))
	end
end

-- advances the state of an item
function incrementItem(item_code, item_type, multiplier)
	local obj = Tracker:FindObjectForCode(item_code)
	if obj then
		item_type = item_type or obj.Type
		if AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
			print(string.format("incrementItem: code: %s, type %s", item_code, item_type))
		end
		if item_type == "toggle" or item_type == "toggle_badged" then
			obj.Active = true
		elseif item_type == "progressive" or item_type == "progressive_toggle" then
			if obj.Active then
				obj.CurrentStage = obj.CurrentStage + 1
			else
				obj.Active = true
			end
		elseif item_type == "consumable" then
			obj.AcquiredCount = obj.AcquiredCount + obj.Increment * multiplier
		elseif item_type == "custom" then
		-- your code for your custom lua items goes here
		elseif item_type == "static" and AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
			print(string.format("incrementItem: tried to increment static item %s", item_code))
		elseif item_type == "composite_toggle" and AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
			print(string.format(
				"incrementItem: tried to increment composite_toggle item %s but composite_toggle cannot be access via lua." ..
				"Please use the respective left/right toggle item codes instead.", item_code))
		elseif AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
			print(string.format("incrementItem: unknown item type %s for code %s", item_type, item_code))
		end
	elseif AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
		print(string.format("incrementItem: could not find object for code %s", item_code))
	end
end

-- apply everything needed from slot_data, called from onClear
function apply_slot_data(slot_data)
-- put any code here that slot_data should affect (toggling setting items for example)
end

-- called right after an AP slot is connected
function onClear(slot_data)
-- use bulk update to pause logic updates until we are done resetting all items/locations
	Tracker.BulkUpdate = true
	if AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
		print(string.format("called onClear, slot_data:\n%s", dump_table(slot_data)))
	end
	CUR_INDEX = -1
	-- reset locations
	for _, mapping_entry in pairs(LOCATION_MAPPING) do
		for _, location_table in ipairs(mapping_entry) do
			if location_table then
				local location_code = location_table[1]
				if location_code then
					if AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
						print(string.format("onClear: clearing location %s", location_code))
					end
					if location_code:sub(1, 1) == "@" then
						local obj = Tracker:FindObjectForCode(location_code)
						if obj then
							obj.AvailableChestCount = obj.ChestCount
							if obj.Highlight then
								obj.Highlight = Highlight.None
							end
						elseif AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
							print(string.format("onClear: could not find location object for code %s", location_code))
						end
					else
					-- reset hosted item
						local item_type = location_table[2]
						resetItem(location_code, item_type)
					end
				elseif AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
					print(string.format("onClear: skipping location_table with no location_code"))
				end
			elseif AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
				print(string.format("onClear: skipping empty location_table"))
			end
		end
	end
	-- reset items
	for _, mapping_entry in pairs(ITEM_MAPPING) do
		for _, item_table in ipairs(mapping_entry) do
			if item_table then
				local item_code = item_table[1]
				local item_type = item_table[2]
				if item_code then
					resetItem(item_code, item_type)
				elseif AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
					print(string.format("onClear: skipping item_table with no item_code"))
				end
			elseif AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
				print(string.format("onClear: skipping empty item_table"))
			end
		end
	end

    if slot_data['act_items'] then
        local obj = Tracker:FindObjectForCode("ActItems")
        local stage = slot_data['act_items']
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['medal_items'] then
        local obj = Tracker:FindObjectForCode("MedalItems")
        local stage = slot_data['medal_items']
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['goal_stage'] then
        local obj = Tracker:FindObjectForCode("GoalLVL")
        local stage = slot_data['goal_stage']
        if obj then
            obj.CurrentStage = stage
        end
    end
	if slot_data["sanities"] then
		local sanity = slot_data["sanities"]
		for position, value in pairs(sanity) do
    		if value == "Medals" then
        local obj = Tracker:FindObjectForCode("Medals")
        		obj.CurrentStage = 1
    		elseif value == "Media" then
        local obj = Tracker:FindObjectForCode("Media")
        		obj.CurrentStage = 1
    		end
		end
	end
	if slot_data["removed_groups"] then
		local removed = slot_data["removed_groups"]
		for position, value in pairs(removed) do
    		if value == "Night Locations" then
        local obj = Tracker:FindObjectForCode("Night")
        		obj.CurrentStage = 1
    		elseif value == "Day Locations" then
        local obj = Tracker:FindObjectForCode("Day")
        		obj.CurrentStage = 1
    		elseif value == "Shops" then
        local obj = Tracker:FindObjectForCode("Shops")
        		obj.CurrentStage = 1
    		elseif value == "Missions" then
        local obj = Tracker:FindObjectForCode("Missions")
        		obj.CurrentStage = 1
    		end
		end
	end
    if slot_data['act_levels']["0"] then
        local obj = Tracker:FindObjectForCode("Zone0")
        local stage = slot_data['act_levels']["0"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["1"] then
        local obj = Tracker:FindObjectForCode("Zone1")
        local stage = slot_data['act_levels']["1"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["2"] then
        local obj = Tracker:FindObjectForCode("Zone2")
        local stage = slot_data['act_levels']["2"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["3"] then
        local obj = Tracker:FindObjectForCode("Zone3")
        local stage = slot_data['act_levels']["3"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["4"] then
        local obj = Tracker:FindObjectForCode("Zone4")
        local stage = slot_data['act_levels']["4"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["5"] then
        local obj = Tracker:FindObjectForCode("Zone5")
        local stage = slot_data['act_levels']["5"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["6"] then
        local obj = Tracker:FindObjectForCode("Zone6")
        local stage = slot_data['act_levels']["6"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["7"] then
        local obj = Tracker:FindObjectForCode("Zone7")
        local stage = slot_data['act_levels']["7"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["8"] then
        local obj = Tracker:FindObjectForCode("Zone8")
        local stage = slot_data['act_levels']["8"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["9"] then
        local obj = Tracker:FindObjectForCode("Zone9")
        local stage = slot_data['act_levels']["9"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["10"] then
        local obj = Tracker:FindObjectForCode("Zone10")
        local stage = slot_data['act_levels']["10"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["11"] then
        local obj = Tracker:FindObjectForCode("Zone11")
        local stage = slot_data['act_levels']["11"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["12"] then
        local obj = Tracker:FindObjectForCode("Zone12")
        local stage = slot_data['act_levels']["12"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["13"] then
        local obj = Tracker:FindObjectForCode("Zone13")
        local stage = slot_data['act_levels']["13"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["14"] then
        local obj = Tracker:FindObjectForCode("Zone14")
        local stage = slot_data['act_levels']["14"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["15"] then
        local obj = Tracker:FindObjectForCode("Zone15")
        local stage = slot_data['act_levels']["15"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["16"] then
        local obj = Tracker:FindObjectForCode("Zone16")
        local stage = slot_data['act_levels']["16"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["17"] then
        local obj = Tracker:FindObjectForCode("Zone17")
        local stage = slot_data['act_levels']["17"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["18"] then
        local obj = Tracker:FindObjectForCode("Zone18")
        local stage = slot_data['act_levels']["18"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["19"] then
        local obj = Tracker:FindObjectForCode("Zone19")
        local stage = slot_data['act_levels']["19"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["20"] then
        local obj = Tracker:FindObjectForCode("Zone20")
        local stage = slot_data['act_levels']["20"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["21"] then
        local obj = Tracker:FindObjectForCode("Zone21")
        local stage = slot_data['act_levels']["21"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["22"] then
        local obj = Tracker:FindObjectForCode("Zone22")
        local stage = slot_data['act_levels']["22"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["23"] then
        local obj = Tracker:FindObjectForCode("Zone23")
        local stage = slot_data['act_levels']["23"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["24"] then
        local obj = Tracker:FindObjectForCode("Zone24")
        local stage = slot_data['act_levels']["24"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["25"] then
        local obj = Tracker:FindObjectForCode("Zone25")
        local stage = slot_data['act_levels']["25"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["26"] then
        local obj = Tracker:FindObjectForCode("Zone26")
        local stage = slot_data['act_levels']["26"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["27"] then
        local obj = Tracker:FindObjectForCode("Zone27")
        local stage = slot_data['act_levels']["27"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["28"] then
        local obj = Tracker:FindObjectForCode("Zone28")
        local stage = slot_data['act_levels']["28"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["29"] then
        local obj = Tracker:FindObjectForCode("Zone29")
        local stage = slot_data['act_levels']["29"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["30"] then
        local obj = Tracker:FindObjectForCode("Zone30")
        local stage = slot_data['act_levels']["30"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["31"] then
        local obj = Tracker:FindObjectForCode("Zone31")
        local stage = slot_data['act_levels']["31"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["32"] then
        local obj = Tracker:FindObjectForCode("Zone32")
        local stage = slot_data['act_levels']["32"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["33"] then
        local obj = Tracker:FindObjectForCode("Zone33")
        local stage = slot_data['act_levels']["33"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["34"] then
        local obj = Tracker:FindObjectForCode("Zone34")
        local stage = slot_data['act_levels']["34"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["35"] then
        local obj = Tracker:FindObjectForCode("Zone35")
        local stage = slot_data['act_levels']["35"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["36"] then
        local obj = Tracker:FindObjectForCode("Zone36")
        local stage = slot_data['act_levels']["36"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["37"] then
        local obj = Tracker:FindObjectForCode("Zone37")
        local stage = slot_data['act_levels']["37"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["38"] then
        local obj = Tracker:FindObjectForCode("Zone38")
        local stage = slot_data['act_levels']["38"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["39"] then
        local obj = Tracker:FindObjectForCode("Zone39")
        local stage = slot_data['act_levels']["39"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["40"] then
        local obj = Tracker:FindObjectForCode("Zone40")
        local stage = slot_data['act_levels']["40"]
        if obj then
            obj.CurrentStage = stage
        end
    end
    if slot_data['act_levels']["41"] then
        local obj = Tracker:FindObjectForCode("Zone41")
        local stage = slot_data['act_levels']["41"]
        if obj then
            obj.CurrentStage = stage
        end
    end

	apply_slot_data(slot_data)
	LOCAL_ITEMS = {}
	GLOBAL_ITEMS = {}
	-- manually run snes interface functions after onClear in case we need to update them (i.e. because they need slot_data)
	if PopVersion < "0.20.1" or AutoTracker:GetConnectionState("SNES") == 3 then
	-- add snes interface functions here
	end
	-- setup data storage tracking for hint tracking
	local data_strorage_keys = {}
	if PopVersion >= "0.32.0" then
		data_strorage_keys = { getHintDataStorageKey() }
	end
	-- subscribes to the data storage keys for updates
	-- triggers callback in the SetNotify handler on update
	Archipelago:SetNotify(data_strorage_keys)
	-- gets the current value for the data storage keys
	-- triggers callback in the Retrieved handler when result is received
	Archipelago:Get(data_strorage_keys)
  Tracker.BulkUpdate = false

end

-- called when an item gets collected
function onItem(index, item_id, item_name, player_number)
	if AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
		print(string.format("called onItem: %s, %s, %s, %s, %s", index, item_id, item_name, player_number, CUR_INDEX))
	end
	if not AUTOTRACKER_ENABLE_ITEM_TRACKING then
		return
	end
	if index <= CUR_INDEX then
		return
	end
	local is_local = player_number == Archipelago.PlayerNumber
	CUR_INDEX = index
	local mapping_entry = ITEM_MAPPING[item_id]
	if not mapping_entry then
		if AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
			print(string.format("onItem: could not find item mapping for id %s", item_id))
		end
		return
	end
	for _, item_table in pairs(mapping_entry) do
		if item_table then
			local item_code = item_table[1]
			local item_type = item_table[2]
			local multiplier = item_table[3] or 1
			if item_code then
				incrementItem(item_code, item_type, multiplier)
				-- keep track which items we touch are local and which are global
				if is_local then
					if LOCAL_ITEMS[item_code] then
						LOCAL_ITEMS[item_code] = LOCAL_ITEMS[item_code] + 1
					else
						LOCAL_ITEMS[item_code] = 1
					end
				else
					if GLOBAL_ITEMS[item_code] then
						GLOBAL_ITEMS[item_code] = GLOBAL_ITEMS[item_code] + 1
					else
						GLOBAL_ITEMS[item_code] = 1
					end
				end
			elseif AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
				print(string.format("onClear: skipping item_table with no item_code"))
			end
		elseif AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
			print(string.format("onClear: skipping empty item_table"))
		end
	end
	if AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
		print(string.format("local items: %s", dump_table(LOCAL_ITEMS)))
		--print(string.format("global items: %s", dump_table(GLOBAL_ITEMS)))
	end
	-- track local items via snes interface
	if PopVersion < "0.20.1" or AutoTracker:GetConnectionState("SNES") == 3 then
	-- add snes interface functions for local item tracking here
	end
end

-- called when a location gets cleared
function onLocation(location_id, location_name)
	if AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
		print(string.format("called onLocation: %s, %s", location_id, location_name))
	end
	if not AUTOTRACKER_ENABLE_LOCATION_TRACKING then
		return
	end
	local mapping_entry = LOCATION_MAPPING[location_id]
	if not mapping_entry then
		if AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
			print(string.format("onLocation: could not find location mapping for id %s", location_id))
		end
		return
	end
	for _, location_table in pairs(mapping_entry) do
		if location_table then
			local location_code = location_table[1]
			if location_code then
				local obj = Tracker:FindObjectForCode(location_code)
				if obj then
					if location_code:sub(1, 1) == "@" then
						obj.AvailableChestCount = obj.AvailableChestCount - 1
					else
					-- increment hosted item
						local item_type = location_table[2]
						incrementItem(location_code, item_type)
					end
				elseif AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
					print(string.format("onLocation: could not find object for code %s", location_code))
				end
			elseif AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
				print(string.format("onLocation: skipping location_table with no location_code"))
			end
		elseif AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
			print(string.format("onLocation: skipping empty location_table"))
		end
	end
end

-- called when a locations is scouted
function onScout(location_id, location_name, item_id, item_name, item_player)
	if AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
		print(string.format("called onScout: %s, %s, %s, %s, %s", location_id, location_name, item_id, item_name,
			item_player))
	end
-- not implemented yet :(
end

-- called when a bounce message is received
function onBounce(json)
	if AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
		print(string.format("called onBounce: %s", dump_table(json)))
	end
-- your code goes here
end

-- called whenever Archipelago:Get returns data from the data storage or
-- whenever a subscribed to (via Archipelago:SetNotify) key in data storgae is updated
-- oldValue might be nil (always nil for "_read" prefixed keys and via retrieved handler (from Archipelago:Get))
function onDataStorageUpdate(key, value, oldValue)
    print(string.format("%s, %s, %s", key, value, oldValue))
--if you plan to only use the hints key, you can remove this if
	if key == getHintDataStorageKey() then
		onHintsUpdate(value)
	end
end

-- called whenever the hints key in data storage updated
-- NOTE: this should correctly handle having multiple mapped locations in a section.
--       if you only map sections 1 to 1 you can simplfy this. for an example see
--       https://github.com/Cyb3RGER/sm_ap_tracker/blob/main/scripts/autotracking/archipelago.lua
function onHintsUpdate(hints)
-- Highlight is only supported since version 0.32.0
	if PopVersion < "0.32.0" or not AUTOTRACKER_ENABLE_LOCATION_TRACKING then
		return
	end
	local player_number = Archipelago.PlayerNumber
	-- get all new highlight values per section
	local sections_to_update = {}
	for _, hint in ipairs(hints) do
	-- we only care about hints in our world
		if hint.finding_player == player_number then
			updateHint(hint, sections_to_update)
		end
	end
	-- update the sections
	for location_code, highlight_code in pairs(sections_to_update) do
	-- find the location object
		local obj = Tracker:FindObjectForCode(location_code)
		-- check if we got the location and if it supports Highlight
		if obj and obj.Highlight then
			obj.Highlight = highlight_code
		end
	end
end

-- update section highlight based on the hint
function updateHint(hint, sections_to_update)
-- get the highlight enum value for the hint status
	local hint_status = hint.status
	local highlight_code = nil
	if hint_status then
		highlight_code = HINT_STATUS_MAPPING[hint_status]
	end
	if not highlight_code then
		if AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
			print(string.format("updateHint: unknown hint status %s for hint on location id %s", hint.status,
				hint.location))
		end
		-- try to "recover" by checking hint.found (older AP versions without hint.status)
		if hint.found == true then
			highlight_code = Highlight.None
		elseif hint.found == false then
			highlight_code = Highlight.Unspecified
		else
			return
		end
	end
	-- get the location mapping for the location id
	local mapping_entry = LOCATION_MAPPING[hint.location]
	if not mapping_entry then
		if AUTOTRACKER_ENABLE_DEBUG_LOGGING_AP then
			print(string.format("updateHint: could not find location mapping for id %s", hint.location))
		end
		return
	end
	--get the "highest" highlight value pre section
	for _, location_table in pairs(mapping_entry) do
		if location_table then
			local location_code = location_table[1]
			-- skip hosted items, they don't support Highlight
			if location_code and location_code:sub(1, 1) == "@" then
			-- see if we already set a Highlight for this section
				local existing_highlight_code = sections_to_update[location_code]
				if existing_highlight_code then
				-- make sure we only replace None or "increase" the highlight but never overwrite with None
				-- this so sections with mulitple mapped locations show the "highest" Highlight and
				-- only show no Highlight when all hints are found
					if existing_highlight_code == Highlight.None or (existing_highlight_code < highlight_code and highlight_code ~= Highlight.None) then
						sections_to_update[location_code] = highlight_code
					end
				else
					sections_to_update[location_code] = highlight_code
				end
			end
		end
	end
end

-- add AP callbacks
-- un-/comment as needed
Archipelago:AddClearHandler("clear handler", onClear)
if AUTOTRACKER_ENABLE_ITEM_TRACKING then
	Archipelago:AddItemHandler("item handler", onItem)
end
if AUTOTRACKER_ENABLE_LOCATION_TRACKING then
	Archipelago:AddLocationHandler("location handler", onLocation)
end
Archipelago:AddRetrievedHandler("retrieved handler", onDataStorageUpdate)
Archipelago:AddSetReplyHandler("set reply handler", onDataStorageUpdate)
-- Archipelago:AddScoutHandler("scout handler", onScout)
-- Archipelago:AddBouncedHandler("bounce handler", onBounce)
