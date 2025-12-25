GameOverState = Class{__includes = BaseState}

function GameOverState:enter(game)
    self.game = game

    self.scoreParagraph = Paragraph(
        "Points:\n" .. self.game.score, 
        Coord(350, 25), 
        gStyles.large
    )

    self.highScoreParagraph = Paragraph(
        "Points:\n" .. self.game.score, 
        Coord(350, 100), 
        gStyles.large
    )

    self.game:reset()
end

function GameOverState:keypressed(key)
    gSounds.select:play()
    gStateMachine:change('start', self.game)
end

function GameOverState:update(dt)
    self.game:update(dt)
end

function GameOverState:render()
    -- Display score
    self.scoreParagraph:render()

    -- Display high score
    self.highScoreParagraph:render()
end