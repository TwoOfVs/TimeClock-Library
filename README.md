-- HOW TO USE TIMECLOCK
-- WARNING: I kinda suck at explaining things.
--
-- 1. In a battle cutscene (like for an ACT), call on TimeClock with a handle
--      Example: local clock_handle = TimeClock(x, y, ...)

-- 2. Add the handle to the Game.battle object via this code:
--      Game.battle:addChild(clock_handle) 

-- 3. To propely run the clock, run the following code:
--      Game.battle.timer:doWhile(function() return (not clock:whenDone()) end, function()
--          ...
--      end)

-- 4. If you only want the cutscene to continue AFTER the clock is done, run this code:
--      cutscene:wait(function() return clock:whenDone()end)

-- 5. Check at image.png in the library's folder to see an example of all this gobbledegook.
