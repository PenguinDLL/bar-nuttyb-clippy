local WAIT_TIME_S = 5
local TIPS = {
	"Rcore’s configurator with useful Links: https://rcorex.github.io/nuttyb-config/"
	"NuttyB discussion Thread on BAR Discord: https://discord.com/channels/549281623154229250/1168959237641216131"
	"NuttyB Guide for newcomers: https://docs.google.com/document/d/11FfEiKAjp0NSKTwvmywqUNefrOqVapnW5e3o5azSmXY/"
}

function say(tip)
    spring_command = "say (NuttyB-Clippy) " .. tip
    Spring.SendCommands({spring_command})
end

for i, tip in ipairs(TIPS) do
    local mytimer = tmr.create()
    mytimer:register(WAIT_TIME_S * 1000 * (1+i), tmr.ALARM_SINGLE, function () say(tip); t:unregister() end)
    mytimer:start()
end
