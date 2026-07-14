---@class TimeClock : Object
local TimeClock, super = Class(Object)

function TimeClock:init(x, y, time_til_remove, when_to_go)
    super.init(self, x, y)

    self.sprite = Sprite("objects/clock")
    self.sprite.inherit_color = true
    self.sprite:setScaleOrigin(self.sprite:getRotationOrigin())
    self:addChild(self.sprite)

    self.layer = Game.battle.layer + 1

    self:setScale(2)

    --Determines how fast animations are
    -- Lowk don't change these
    self.animation_timer = 0
    self.animation_speed = time_til_remove/9

    --Determine the length of the bar
    self.bar_length = 90

    -- This determines whether or not to wait for a input
    if when_to_go == true then
        self.when_to_go = when_to_go
    end
    self.unlock = false
end

function TimeClock:update()
    -- Checks if there is a block...
    if self.when_to_go == true then
        if Input.pressed("confirm") then
            self.unlock = true
        end
    else
    -- ...Otherwise, clock counts down naturally
        self.unlock = true
    end
    if self.unlock then
        self.animation_timer = self.animation_timer + DT
        self.bar_length = self.bar_length - DT*(75/(self.animation_speed*9))

        if self.animation_timer > self.animation_speed then
            self.animation_timer = self.animation_timer - self.animation_speed
            self.sprite:setFrame(self.sprite.frame % 9 + 1)

            if self.sprite.frame == 9 then
                Game.stage.timer:script(function(wait)
                    wait(self.animation_speed*99/100)
                    self.sprite:remove()
                    self:remove()
                end)
            end
        end
    end
    super.update(self)
end

--This function tells you if the clock is done/was removed
function TimeClock:whenDone()
    if not self.sprite:isRemoved() then
        --Kristal.Console:log("The Sprite has NOT been removed!")
        return false
    else
        --Kristal.Console:log("The Sprite has been removed!")
        return true
    end
end

--This function FORCES the clock to stop
function TimeClock:forceStop()
    self.sprite:remove()
    self:remove()
end

--This function draws the aqua bar.
function TimeClock:draw()
    love.graphics.setLineWidth(1)
    love.graphics.setColor(0, 1, 1, 1)
    love.graphics.rectangle("fill", 5, 13/2, self.bar_length, 5)
    super.draw(self)
end

return TimeClock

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
