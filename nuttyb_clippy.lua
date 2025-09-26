function widget:GetInfo()
    return {
      name    = "NuttyB Clippy",
      desc    = [[
      Impart knowledge of the game by writing tips in the chat every 5 minutes.
      ]],
      author  = "PenguinDLL",
      date    = "2025-09-26",
      license = "MIT",
      layer   = 0,
      enabled = false
    }
  end
  
  ------------------------------------------------------------------------------------------
  ------------------------------USER PREFERENCES / DEFAULT VALUES---------------------------
  ------------------------------------------------------------------------------------------
  -- duration between each tip, in seconds
  local WAIT_TIME_S = 5.0 * 60
  
  -- list of tips to say in the game
  -- ! does not support https links
  local TIPS = {
    "Rcore's configurator with useful Links: rcorex.github.io/nuttyb-config/",
    "NuttyB discussion Thread on BAR Discord: discord.com/channels/549281623154229250/1168959237641216131",
    "NuttyB Guide for newcomers: docs.google.com/document/d/11FfEiKAjp0NSKTwvmywqUNefrOqVapnW5e3o5azSmXY/",
  }
  ------------------------------------------------------------------------------------------
  ------------------------------------------------------------------------------------------
  ------------------------------------------------------------------------------------------
  
  function say(tip)
    local spring_command = "say (NuttyB-Clippy) " .. tip
    Spring.Echo(spring_command)
    Spring.SendCommands({spring_command})
  end
  
  local start_time = Spring.GetGameSeconds()
  local tip_counter = 1
  function widget:Initialize()
    Spring.Echo("[NuttyB Clippy] Started")
    start_time = Spring.GetGameSeconds() -- 0.0 seconds
  end
  
  function widget:Update()
    local current_time = Spring.GetGameSeconds()
    -- Spring.Echo(current_time .. " >=? " .. (WAIT_TIME_S + start_time))
    if current_time > (WAIT_TIME_S + start_time) then
      say(TIPS[tip_counter])
      tip_counter = tip_counter + 1
      
      if tip_counter > #TIPS then
        tip_counter = 1
      end
  
      start_time = Spring.GetGameSeconds()
    end
  end
  
  function widget:Shutdown()
      Spring.Echo("[NuttyB Clippy] Ended")
  end