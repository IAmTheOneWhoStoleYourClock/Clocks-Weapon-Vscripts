// This plugin was made without the assitance of AI, all stupidity is entirely on me.

//
// Known issues:
// 
// None, which probably means it has some grevious issue I missed.
//

// NOTE: THIS PLUGIN IS INTENDED TO BE USED WITH TASER ATTRIBUTE SELF SPLICING
// if you have no idea what that means, @theclockstealer in #modding-discussion in the TF2C discord server, because it's complicated!

Convars.RegisterConvar("cvs_notasercharge_default", "0", "Should the taser not start with boost by default?", 0)

IncludeScript("lib/clocksutils.nut");

if (!("lasthealweapon" in getroottable())) {
	lasthealweapon <- array(PLAYERCAP, null)
	carryoverholder <- array(PLAYERCAP, null)
}

::CrossbowWhatevers <- {
	function OnGameEvent_arrow_impact(params)
	{
		local healer = EntIndexToHScript(params.shooter)
		local healed = EntIndexToHScript(params.attachedEntity)
		if (!healer || !healer.IsPlayer() || !healed || !healed.IsPlayer() || healer.GetTeam() != healed.GetTeam())
		{
			return
		}

		local healflat = GetWearableAttribute(healer,"bolt heal flat", 0)
		if (healflat)
		{
			SendGlobalGameEvent("player_healed", { patient = healed.GetUserID(), healer = healer.GetUserID(), amount = healed.TakeHealth(healflat,0) })
		}
	}
}
__CollectGameEventCallbacks(CrossbowWhatevers)

IncludeScript("lib/mapbasehookcollector.nut")