// This plugin was made without the assitance of AI, all stupidity is entirely on me.

//
// Known issues:
// 
// If you're trying to debug this code, my sincerest apologies.
//

Convars.RegisterConvar("cvs_stuart_madness", "10", "Some very rare insane events can happen, set to 0 if anything is sacred. Inputted value is chance out of 1000000", 0)

IncludeScript("lib/clocksutils.nut");

::StuartT <- {
	function OnGameEvent_weapon_equipped(params)
	{
		local staurt = EntIndexToHScript(params.entindex)
		if (staurt.GetAttribute("stuart", 0))
		{
			// For the enemy attributes
			local stuart2 = staurt.GetOrCreatePrivateScriptScope()
			stuart2.StuartW <- []
			foreach(stuart3 in StuartWB)
			{
				stuart2.StuartW.append(stuart3.slice())
			}
		}
	}
	function OnGameEvent_player_shoot(params)
	{
		local stuart3 = GetPlayerFromUserID(params.userid)
		local stuart = stuart3.GetActiveWeapon()
		local stuart2 = stuart.GetAttribute("stuart", 0)
		if (stuart2)
		{
			stuart3.AddCustomAttribute("stuart2", 1, 0.1)
			FunctionInTime(Stuart, 0, [stuart, stuart3])
		}
	}
}

function Stuart(stuart, stuart2)
{
	if (RandomInt(1, 1000000) != Convars.GetInt("cvs_stuart_madness"))
	{
		local stuarts = stuart.GetOrCreatePrivateScriptScope()
		local stuartw = 0
		local stuarti
		foreach (stuarti in stuarts.StuartW)
		{
			stuartw += stuarti[0]
		}
		local stuartr = RandomInt(1, stuartw)
		local stuartc = 0
		stuarti = 0
		while (stuartr - stuarts.StuartW[stuarti][0] > stuartc)
		{
			stuartc += stuarts.StuartW[stuarti][0]
			stuarti += 1
		}
		StuartR(stuart)
		stuarts.StuartW[stuarti][1](stuart,stuart2)
	}
	else
	{
		local stuarts = stuart.GetOrCreatePrivateScriptScope()
		local stuartw = 0
		local stuarti
		foreach (stuarti in StuartWBU)
		{
			stuartw += stuarti[0]
		}
		local stuartr = RandomInt(1, stuartw)
		local stuartc = 0
		stuarti = 0
		while (stuartr - StuartWBU[stuarti][0] > stuartc)
		{
			stuartc += StuartWBU[stuarti][0]
			stuarti += 1
		}
		StuartR(stuart)
		StuartWBU[stuarti][1](stuart,stuart2)
	}
}

function StuartN(stuart,stuart2)
{
	stuart.AddAttribute("fire rate penalty HIDDEN", RandomFloat(0.8, 2), 0)
	stuart.GetScriptScope().StuartW[2][0] = StuartWB[2][0]
}

function StuartSh(stuart,stuart2)
{
	stuart.AddAttribute("bullets per shot bonus", 5, 0)
	stuart.AddAttribute("damage penalty", 0.5, 0)
	stuart.AddAttribute("spread penalty", 2, 0)
	stuart.GetScriptScope().StuartW[2][0] = StuartWB[2][0] * 10
}

function StuartSt(stuart,stuart2)
{
	stuart.SetClip1(max(stuart.Clip1() - 15,0))
}

function StuartExp(stuart,stuart2)
{
	local staurt3 = Entities.CreateByClassname("tf_projectile_pipe")
	NetProps.SetPropEntity(staurt3, "m_hLauncher", stuart)
	staurt3.SetOrigin(stuart2.GetOrigin() + Vector(0, 0, 30))
	staurt3.SetOwner(stuart2)
	staurt3.SetThrower(stuart2)
	//pipe.GetDamage() // Not sure if this does anything, but i'm also not sure it doesn't do anything?
	staurt3.SetDamage(120)
	staurt3.GetDamageRadius()
	NetProps.SetPropEntity(staurt3, "m_hOriginalLauncher", stuart2) // Gives it the correct explosion effect.
	staurt3.AcceptInput("detonate", "", stuart, stuart2)
}

function StuartR(stuart)
{
	stuart.RemoveAttribute("bullets per shot bonus")
	stuart.RemoveAttribute("damage penalty")
	stuart.RemoveAttribute("spread penalty")
	stuart.RemoveAttribute("override projectile type")
	stuart.AddAttribute("Projectile speed decreased", 1, 0)
	stuart.RemoveAttribute("projectile scale increased")
	stuart.RemoveAttribute("MOOF")
}

function StuartRo(stuart,stuart2)
{
	stuart.AddAttribute("override projectile type", 2, 0)
	stuart.AddAttribute("damage penalty", 2, 0)
	stuart.AddAttribute("use large smoke explosion", 0, 0)
}

function StuartRb(stuart,stuart2)
{
	stuart.AddAttribute("override projectile type", 2, 0)
	stuart.AddAttribute("damage penalty", 4, 0)
	stuart.AddAttribute("Projectile speed decreased", -1, 0)
	stuart.AddAttribute("use large smoke explosion", 0, 0)
}

function StuartRn(stuart,stuart2)
{
	stuart.AddAttribute("override projectile type", 2, 0)
	stuart.AddAttribute("damage penalty", 20, 0)
	stuart.AddAttribute("Projectile speed decreased", 0.3, 0)
	stuart.AddAttribute("projectile scale increased", 3, 0)
	stuart.AddAttribute("use large smoke explosion", 1, 0)
}

function StuartA(stuart,stuart2)
{
	stuart.AddAttribute("bullets per shot bonus", 25, 0)
	stuart.AddAttribute("damage penalty", 1.5, 0)
	stuart.AddAttribute("spread penalty", 50, 0)
}

function StuartRe(stuart,stuart2)
{
	stuart.SetClip1(stuart.Clip1() + 10)
}

function StuartNu(stuart,stuart2)
{
	stuart.AddAttribute("Blast radius increased", 3, 0)
	stuart.AddAttribute("blast dmg to self increased", 5, 0)
	DispatchParticleEffect( "explosionTrail_seeds_mvm", stuart2.GetOrigin(), stuart2.GetAbsAngles(), stuart2)
	DispatchParticleEffect( "fluidSmokeExpl_ring_mvm", stuart2.GetOrigin(), stuart2.GetAbsAngles(), stuart2)
	local stuart3 = Entities.CreateByClassname("tf_projectile_pipe")
	NetProps.SetPropEntity(stuart3, "m_hLauncher", stuart)
	stuart3.SetOrigin(stuart2.GetOrigin() + Vector(0, 0, 30))
	stuart3.SetOwner(stuart2)
	stuart3.SetThrower(stuart2)
	//pipe.GetDamage() // Not sure if this does anything, but i'm also not sure it doesn't do anything?
	stuart3.SetDamage(300)
	stuart3.GetDamageRadius()
	NetProps.SetPropEntity(stuart3, "m_hOriginalLauncher", stuart2) // Gives it the correct explosion effect.
	stuart3.AcceptInput("detonate", "", stuart, stuart2)
	stuart.Kill()
}

function StuartC(stuart,stuart2)
{
	EmitSoundOnClient("Weapon_CompoundBow.SinglePull", stuart2)
	stuart2.AddCustomAttribute("stuart2", 1, 1.1)
	stuart.SetNextPrimaryAttack(Time() + 1)
	stuart.AddAttribute("bullets per shot bonus", 15, 0)
	stuart.AddAttribute("damage penalty", 0.5, 0)
	stuart.AddAttribute("spread penalty", 2.5, 0)
}

function StuartG(stuart,stuart2)
{
	stuart.AddAttribute("override projectile type", 3, 0)
	stuart.AddAttribute("damage penalty", 2.5, 0)
	stuart.AddAttribute("MOOF", 2048, 0)
	stuart.AddAttribute("use large smoke explosion", 0, 0)
}

function StuartGb(stuart,stuart2)
{
	stuart.AddAttribute("override projectile type", 3, 0)
	stuart.AddAttribute("damage penalty", 5, 0)
	stuart.AddAttribute("projectile scale increased", 1.6, 0)
	stuart.AddAttribute("MOOF", 1000, 0)
	stuart.AddAttribute("use large smoke explosion", 0, 0)
}

function StuartStuart(stuart,stuart2)
{
	printl("STUARTSTUARTSTUARTSTUARTSTUARTSTUARTSTUARTSTUARTSTUARTSTUARTSTUARTSTUARTSTUARTSTUARTSTUARTSTUARTSTUARTSTUART")
	local stuartstu = SpawnEntityFromTable("game_text", {
		message = "STUART SAYS: LET'S SEE A LITTLE MORE ME!",
		x = -1,
		y = -1,
		effect = 0,
		color = "255 255 255",
		color2 = "200 200 40",
		fadein = 0,
		channel = 3,
		holdtime = 5
	});
	stuartstu.AcceptInput("Display", "",stuart2,null)
	EntFireByHandle(stuartstu, "Kill", "", 5, null, null)

	local staurt = Entities.FindByClassname(null, "player")
	local stuartd = 0
	while (staurt != null && stuartd < 101)
	{
		if (staurt.GetPlayerClass() != Constants.ETFClass.TF_CLASS_SPY)
		{
			staurt.GenerateAndWearItem("STUART")
		}
		else
		{
			staurt.GenerateAndWearItem("STUART_SECONDARY")
		}
		staurt = Entities.FindByClassname(staurt, "player")
		stuartd++
	}
}

function StuartSi(stuart,stuart2)
{
	stuart2.AddCustomAttribute("hand scale", RandomFloat(0.75, 1.5),0)
}

function StuartH(stuart,stuart2)
{
	stuart2.AddCustomAttribute("hidden maxhealth non buffed", RandomInt(-10, 10),0)
}

function StuartGr(stuart,stuart2)
{
	stuart2.AddCustomAttribute("gravity mod wearer increased", RandomFloat(0.85, 1.15),0)
}

function StuartJ(stuart,stuart2)
{
	stuart2.ForceButtons(2)
	FunctionInTime(StuartUJ, 0, [stuart2])
}

function StuartUJ(stuart2)
{
	stuart2.UnforceButtons(2)
}

function StuartL(stuart,stuart2)
{
	stuart2.ApplyAbsVelocityImpulse(Vector(RandomInt(-100, 100),RandomInt(-100, 100),750))
}

function StuartLH(stuart,stuart2)
{
	stuart2.ApplyAbsVelocityImpulse(Vector(RandomInt(-1000, 1000),RandomInt(-1000, 1000),750))
}

function StuartFM(stuart,stuart2)
{
	stuart.AddAttribute("fire rate penalty", RandomFloat(0.75, 1.25), 0)
}

function StuartF(stuart,stuart2)
{
	printl("STUARTFASTSTUARTGOSTUARTFASTSTUARTGOSTUARTFASTSTUARTGOSTUARTFASTSTUARTGOSTUARTFASTSTUARTGO")
	local stuartstu = SpawnEntityFromTable("game_text", {
		message = "STUART SAYS: HURRY UP!",
		x = -1,
		y = -1,
		effect = 0,
		color = "255 255 255",
		color2 = "200 200 40",
		fadein = 0,
		channel = 3,
		holdtime = 5
	});
	stuartstu.AcceptInput("Display", "",stuart2,null)
	EntFireByHandle(stuartstu, "Kill", "", 5, null, null)

	local staurt = Entities.FindByClassname(null, "player")
	local stuartd = 0
	while (staurt != null && stuartd < 101)
	{
		staurt.AddCustomAttribute("stuart  2", 2, 60)
		staurt = Entities.FindByClassname(staurt, "player")
		stuartd++
	}
}

function StuartDa(stuart,stuart2)
{
	printl("STUARTDEATHSTUARTDEATHSTUARTDEATHSTUARTDEATHSTUARTDEATH")
	local stuartstu = SpawnEntityFromTable("game_text", {
		message = "STUART SAYS: LET ME SEE CARNAGE!",
		x = -1,
		y = -1,
		effect = 0,
		color = "255 255 255",
		color2 = "200 200 40",
		fadein = 0,
		channel = 3,
		holdtime = 5
	});
	stuartstu.AcceptInput("Display", "",stuart2,null)
	EntFireByHandle(stuartstu, "Kill", "", 5, null, null)

	local staurt = Entities.FindByClassname(null, "player")
	local stuartd = 0
	while (staurt != null && stuartd < 101)
	{
		AddTimedWearerAttribute(staurt,"stuart   2", 2,60)
		staurt = Entities.FindByClassname(staurt, "player")
		stuartd++
	}
}

function StuartGir(stuart,stuart2)
{
	printl("STUARTGIRAFFESTUARTGIRAFFESTUARTGIRAFFESTUARTGIRAFFESTUARTGIRAFFESTUARTGIRAFFE")
	local stuartstu = SpawnEntityFromTable("game_text", {
		message = "STUART SAYS: I like giraffes",
		x = -1,
		y = -1,
		effect = 0,
		color = "255 255 255",
		color2 = "200 200 40",
		fadein = 0,
		channel = 3,
		holdtime = 5
	});
	stuartstu.AcceptInput("Display", "",stuart2,null)
	EntFireByHandle(stuartstu, "Kill", "", 5, null, null)

	local staurt = Entities.FindByClassname(null, "player")
	local stuartd = 0
	while (staurt != null && stuartd < 101)
	{
		staurt.AddCustomAttribute("torso scale",5,60)
		staurt = Entities.FindByClassname(staurt, "player")
		stuartd++
	}
}

function StuartLa(stuart,stuart2)
{
	stuart.AddAttribute("override projectile type", 33, 0)
	stuart.AddAttribute("damage penalty", 2, 0)
	stuart.AddAttribute("Projectile speed decreased", 30, 0)
}

function StuartAr(stuart,stuart2)
{
	stuart.AddAttribute("MOOF", 3000, 0)
	stuart.AddAttribute("override projectile type", 35, 0)
	stuart.AddAttribute("damage penalty", 2.5, 0)
	stuart.AddAttribute("use large smoke explosion", 0, 0)
}

function StuartRa(stuart,stuart2)
{
	stuart2.SetAmmoCount(stuart.GetPrimaryAmmoType(), max(stuart2.GetAmmoCount(stuart.GetPrimaryAmmoType())+RandomInt(-25, 25),0))
}

function StuartRer(stuart,stuart2)
{
	local stuart2 = stuart.Clip1()
	stuart.SetClip1(1000)
	FunctionInTime(StuartRea, 10, [stuart, stuart2])
}

function StuartRea(stuart,stuart2)
{
	stuart.SetClip1(stuart2)
}

function StuartBingus(stuart,stuart2)
{
	// Welp, everything's ruined. Unlucky!
	Bingus()
}


StuartWB <- [
[25000,StuartN],
[5000,StuartSh],
[2000,StuartSt],
[1000,StuartExp],
[3000,StuartRo],
[1000,StuartRb],
[1000,StuartA],
[2500,StuartRe],
[50,StuartNu],
[1000,StuartC],
[2000,StuartG],
[500,StuartGb],
[7,StuartSi],
[5,StuartH],
[5,StuartGr],
[10,StuartJ],
[250,StuartRn],
[3,StuartL],
[2,StuartLH],
[150,StuartFM],
[2000,StuartLa],
[1000,StuartAr],
[250,StuartRa],
[5,StuartRer]]

StuartWBU <- [
[4,StuartStuart],
[3,StuartF],
[2,StuartGir],
[1,StuartBingus]]

__CollectGameEventCallbacks(StuartT)
