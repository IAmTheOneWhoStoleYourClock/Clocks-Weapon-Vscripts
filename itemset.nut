// This plugin was made without the assitance of AI, all stupidity is entirely on me.

//
// Known issues:
// 
// None, which probably means it has some grevious issue I missed.
//

IncludeScript("lib/clocksutils.nut")

::ItemsetEventTable <- {
	function OnGameEvent_post_inventory_application(params)
	{
		local player = GetPlayerFromUserID(params.userid)
		player.ValidateScriptScope()
		for (local i = 0; i < MAXWEAPONS; i++)
		{
			local held_weapon = NetProps.GetPropEntityArray(player, "m_hMyWeapons", i) 
			if (held_weapon == null)
				continue
			local setbonus = held_weapon.GetAttributeString("itemset 1", "")
			local i = 1
			while (setbonus != "")
			{
				local found = true
				local required = ProcessStringAttrib(setbonus)
				for (local i = 0; i < required.len(); i++)
				{
					if (typeof required[i] == "float")
					{
						if (!GetWeaponByDefIndex(player, required[i]))
						{
							found = false
							break
						}
					}
					else
					{
						if (!GetWeaponByName(player, required[i]))
						{
							found = false
							break
						}
					}
				}
				if (found)
				{
					local attribs = ProcessStringAttrib(held_weapon.GetAttributeString("itemset attribs " + i, ""))
					if (attribs[0] != "")
					{
						for (local i = 0; i < attribs.len(); i += 2)
						{
							player.AddCustomAttribute(attribs[i], attribs[i+1], 0)
						}
					}

					local weaponattribs = ProcessStringAttrib(held_weapon.GetAttributeString("itemset attribs weapon " + i, ""))
					if (weaponattribs[0] != "")
					{
						for (local i = 0; i < weaponattribs.len(); i += 2)
						{
							if (typeof weaponattribs[i+1] == "string")
							{
								held_weapon.AddAttributeString(weaponattribs[i], weaponattribs[i+1])
							}
							else
							{
								held_weapon.AddAttribute(weaponattribs[i], weaponattribs[i+1], 0)
							}
						}
					}
				}
				else
				{
					// This shouldn't work but mostly does???
					local attribs = ProcessStringAttrib(held_weapon.GetAttributeString("itemset attribs " + i, ""))
					if (attribs[0] != "")
					{
						for (local i = 0; i < attribs.len(); i += 2)
						{
							player.RemoveCustomAttribute(attribs[i])
						}
					}
					local weaponattribs = ProcessStringAttrib(held_weapon.GetAttributeString("itemset attribs weapon " + i, ""))
					if (weaponattribs[0] != "")
					{
						for (local i = 0; i < weaponattribs.len(); i += 2)
						{
							held_weapon.RemoveAttribute(weaponattribs[i])
						}
					}
				}
				
				i += 1
				setbonus = held_weapon.GetAttributeString("itemset " + i, "")
			}
		}
		local wd = 0
		for (local wearable = player.FirstMoveChild(); wearable != null && wd < 50; wearable = wearable.NextMovePeer())
		{
			wd += 1
			if (!startswith(wearable.GetClassname(),"tf_wearable") || NetProps.GetPropInt(wearable, "m_bDisguiseWearable"))
				continue
			local setbonus = wearable.GetAttributeString("itemset", "")
			if (setbonus != "")
			{
				local found = true
				local required = ProcessStringAttrib(setbonus)
				for (local i = 0; i < required.len(); i++)
				{
					if (typeof required[i] == "float")
					{
						if (!GetWeaponByDefIndex(player, required[i]))
						{
							found = false
							break
						}
					}
					else
					{
						if (!GetWeaponByName(player, required[i]))
						{
							found = false
							break
						}
					}
				}
				if (found)
				{
					local attribs = ProcessStringAttrib(held_weapon.GetAttributeString("itemset attribs", ""))
					for (local i = 0; i < attribs.len(); i += 2)
					{
						target.AddCustomAttribute(attribs[i], attribs[i+1], 0)
					}
				}
				else
				{
					// This shouldn't work but mostly does???
					local attribs = ProcessStringAttrib(held_weapon.GetAttributeString("itemset attribs " + i, ""))
					if (attribs[0] != "")
					{
						for (local i = 0; i < attribs.len(); i += 2)
						{
							player.RemoveCustomAttribute(attribs[i])
						}
					}
				}
			}
		}
	}
}

__CollectGameEventCallbacks(ItemsetEventTable)

IncludeScript("lib/mapbasehookcollector.nut")