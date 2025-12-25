PlayState = Class{__includes = BaseState}

function PlayState:enter(game)
    self.game = game
end

function PlayState:keypressed(key)
    self.game:keypressed(key)
end

function PlayState:update(dt)
    self.game:update(dt)
    
    -- If game ended, advance to game over state
    if self.game.gameOver then
        gSounds.gameOver:play()
        gStateMachine:change('gameOver', self.game)
    end
end

function PlayState:render()
    self.game:render()
end