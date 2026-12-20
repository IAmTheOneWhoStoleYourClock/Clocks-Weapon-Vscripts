// This plugin was made without the assitance of AI, all stupidity is entirely on me.

IncludeScript("lib/clocksutils.nut")

PrecacheScriptSound("DisciplineDevice.PowerUp")

function SpeedPadSetup(self)
{
	local scope = self.GetScriptScope()
	scope.cooldown <- Time()
	scope.speedlevels <- ProcessStringAttrib(GetWearableAttributeString(scope.builder, "speedpad duration per level", "5 6 7 10"))
	scope.speedconds <- ProcessStringAttrib(GetWearableAttributeString(scope.builder, "speedpad cond per level", "32 32 32 32"))
	scope.playerattribs <- []
	scope.weaponattribs <- []
	for (local i = 1; i <= scope.maxlevel; i++)
	{
		local level = i.tostring()
		scope.playerattribs.append(ProcessStringAttrib(GetWearableAttributeString(scope.builder, "speedpad player attribs level " + level, "")))
		scope.weaponattribs.append(ProcessStringAttrib(GetWearableAttributeString(scope.builder, "speedpad weapon attribs level " + level, "")))
	}
}

function SpeedPadCheck(self)
{
	if (!self || !self.IsValid() || !self.GetScriptScope())
	{
		return -1
	}
	local scope = self.GetScriptScope()
	local disabled = NetProps.GetPropBool(self, "m_bPlasmaDisable") || NetProps.GetPropBool(self, "m_bHasSapper")
	if (scope.active && !disabled)
	{
		NetProps.SetPropBool(self, "m_bDisabled", true)
		self.ResetSequence(self.LookupSequence("ACT_OBJ_RUNNING"))
		self.SetPlaybackRate(min(0.6,self.GetPlaybackRate()+0.05))
		if (scope.cooldown <= Time())
		{
			local level = scope.currlevel - 1
			local player = Entities.FindByClassnameWithinBox(null, "player", Vector(-30,-30,0) + self.GetOrigin(), Vector(30,30,20) + self.GetOrigin())
			while (player && (player.GetCondDuration(32) > 1 || (player.GetTeam() != self.GetTeam() && !player.InCond(3))))
			{
				player = Entities.FindByClassnameWithinBox(player, "player", Vector(-30,-30,0) + self.GetOrigin(), Vector(30,30,20) + self.GetOrigin())
			}
			if (player)
			{
				if (scope.speedconds[level] == 32 && player.InCond(32))
				{
					EmitSoundOnClient("DisciplineDevice.PowerUp", player) // If we are reapplying it, play the sound anyways.
				}
				if (scope.speedconds[level] > 0)
				{
					player.AddCondEx(scope.speedconds[level], scope.speedlevels[level], self)
				}
				NetProps.SetPropInt(self, "m_iTimesUsed", NetProps.GetPropInt(self, "m_iTimesUsed") + 1)
				if (scope.playerattribs[level][0] != "")
				{
					for (local i = 0; i < scope.playerattribs[level].len(); i += 2)
					{
						player.AddCustomAttribute(scope.playerattribs[level][i], scope.playerattribs[level][i+1], scope.speedlevels[level])
					}
				}
				if (scope.weaponattribs[level][0] != "")
				{
					for (local i = 0; i < scope.weaponattribs[level].len(); i += 2)
					{
						player.AddCustomAttribute(scope.weaponattribs[level][i], scope.weaponattribs[level][i+1], scope.speedlevels[level])
					}
				}
				scope.cooldown <- Time() + 1
			}
		}
	}
	return 0.05
}
