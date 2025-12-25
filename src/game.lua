local Game = Class{}

function Game:init(startingLevel)
    -- Score awarded for 1-4 lines cleared
    self.SCORE_INCREMENTS = {100, 200, 300, 1000}
    
    -- Create highscore
    
    self.highScore = 0

    -- Level parameters
    self.LEVELS = {
        {levelNumber = 1, maxLines = 10, fallingInterval = 1},
        {levelNumber = 2, maxLines = 20, fallingInterval = 1/2},
        {levelNumber = 3, maxLines = 30, fallingInterval = 1/3},
        {levelNumber = 4, maxLines = 40, fallingInterval = 1/4},
        {levelNumber = 5, maxLines = 50, fallingInterval = 1/5},
        {levelNumber = 6, maxLines = 60, fallingInterval = 1/6},
        {levelNumber = 7, maxLines = 70, fallingInterval = 1/7},
        {levelNumber = 8, maxLines = 80, fallingInterval = 1/8},
        {levelNumber = 9, maxLines = 90, fallingInterval = 1/9},
        {levelNumber = 10, maxLines = nil, fallingInterval = 1/10}
    }
    
    -- Create board
    local rows = 22
    local cols = 10
    local x = 50
    local y = 25
    local tilesize = 24
    local border = 2
    local gap = 2
    local spawnPosition = Coord(4, 1)
    local rowsToHide = 2
    
    self.board = Board(rows, cols, x, y, tilesize, border, gap, spawnPosition, rowsToHide)

    -- Create preview board
    rows = 4
    cols = 4
    x = 350
    y = 150
    tilesize = 24
    border = 2
    gap = 1
    spawnPosition = Coord(1, 1)

    self.previewBoard = Board(rows, cols, x, y, tilesize, border, gap, spawnPosition)

    -- Other initialization, also used to reset game
    self:reset(startingLevel)
end

function Game:keypressed(key)
    -- Mino controls (movements and rotations)
    if key == "up" then
        self.mino:hardDrop()
    end

    if key == "down" then
        self.mino:moveDown()
    end

    if key == "left" then
        self.mino:moveLeft()
    end

    if key == "right" then
        self.mino:moveRight()
    end

    if key == "y" then
        self.mino:rotateLeft()
    end

    if key == "x" then
        self.mino:rotateRight()
    end
end

function Game:update(dt)
    -- Update timer
    self.lastFall = self.lastFall + dt
    if self.lastFall > self.LEVELS[self.currentLevel].fallingInterval then
        self.lastFall = self.lastFall % self.LEVELS[self.currentLevel].fallingInterval

        -- Move mino down
        self.mino:moveDown()
    end

    -- If mino is locked handle it
    if self.mino:isOnStack() then
        -- Push mino into board
        self.mino:push()
        gSounds.drop:play()
        
        -- Check if there are full lines
        local lines = self.board:numberOfFullRows()
        
        if lines > 0 then
            -- Clear full lines from board
            self.board:clearRows()
            
            -- Update score
            self:increaseScore(self.SCORE_INCREMENTS[lines])
            
            -- Keep track of cleared lines
            self.linesCleared = self.linesCleared + lines

            -- Advance level if needed
            if self:levelCleared() then
                self:advanceLevel()
            end
        end
        
        -- Create new mino, and update preview also
        self.mino = self.previewMino
        self.mino:changeBoard(self.board)
        self.previewMino = Mino(self.previewBoard)
        
        -- Check for full board (Game over)
        if not self.mino:checkLegality() then
            self.gameOver = true
        end

        -- Reset timer
        self.lastFall = 0
    end

    -- Create shadow for mino
    self.mino:createShadow()
end

function Game:render()
    self.board:render()
    self.previewBoard:render()
    self.mino:render()
    self.previewMino:render()
    self.scoreParagraph:render()
end

function Game:advanceLevel()
    self.currentLevel = self.currentLevel + 1
    gSounds.levelChange:play()
end

function Game:increaseScore(increment)
    self.score = self.score + increment
    self.scoreParagraph.text = "Points:\n" .. self.score
end

function Game:updateHighScore()
    if self.score > self.highScore then
        self.highScore = self.score
    end
end

function Game:levelCleared()
    local cleared = self.LEVELS[self.currentLevel].maxLines ~= nil and self.linesCleared >= self.LEVELS[self.currentLevel].maxLines
    return cleared
end

function Game:reset(startingLevel)
    -- Initialize starting level
    self.currentLevel = startingLevel or 1
    self.linesCleared = 0
    self.lastFall = 0

    -- 
    self.gameOver = false

    self.score = 0
    self.scoreParagraph = Paragraph("Points:\n" .. self.score, Coord(350, 25), gStyles.large)
    self:updateHighScore()

    -- Clear boards
    self.board:reset()
    self.previewBoard:reset()

    -- Create active mino
    self.mino = Mino(self.board)
    
    -- Create preview mino
    self.previewMino = Mino(self.previewBoard)
end

return Game