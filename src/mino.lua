local Mino = Class{}

local SHAPES = {
    ["T"] = {
        positions = {Coord(2, 1), Coord(1, 2), Coord(2, 2), Coord(3, 2)},
        color = COLORS.magenta,
        center = Coord(2, 2)
    },
    
    ["S"] = {
        positions = {Coord(2, 1), Coord(3, 1), Coord(1, 2), Coord(2, 2)},
        color = COLORS.red,
        center = Coord(2, 2)
    },
    
    ["Z"] = {
        positions = {Coord(1, 1), Coord(2, 1), Coord(2, 2), Coord(3, 2)},
        color = COLORS.green,
        center = Coord(2, 2)
    },
    
    ["L"] = {
        positions = {Coord(3, 1), Coord(1, 2), Coord(2, 2), Coord(3, 2)},
        color = COLORS.orange,
        center = Coord(2, 2)
    },
    
    ["J"] = {
        positions = {Coord(1, 1), Coord(1, 2), Coord(2, 2), Coord(3, 2)},
        color = COLORS.blue,
        center = Coord(2, 2)
    },
    
    ["I"] = {
        positions = {Coord(1, 2), Coord(2, 2), Coord(3, 2), Coord(4, 2)},
        color = COLORS.cyan,
        center = Coord(2.5, 2.5)
    },
    
    ["O"] = {
        positions = {Coord(2, 1), Coord(3, 1), Coord(2, 2), Coord(3, 2)},
        color = COLORS.yellow,
        center = Coord(2.5, 1.5)
    }
}

local SHAPES_KEYS = {"T", "S", "Z", "L", "J", "I", "O"}

function Mino:init(board)
    self.board = board
    self.tiles = {}
    self.shadow = {}
    self.showShadow = true
    
    -- Randomize mino shape
    self.type = SHAPES_KEYS[math.random(#SHAPES_KEYS)]
    self:resetTiles()
end

function Mino:update(dt)
end

function Mino:render()
    if self.showShadow then
        for _, tile in pairs(self.shadow) do
            tile:renderTile(self.board)
        end
    end
    for _, tile in pairs(self.tiles) do
        tile:renderTile(self.board)
    end
end

-- Assigns a new board for the mino
-- (For moving the preview piece to the board)
function Mino:changeBoard(board)
    self.board = board
    self:resetTiles()
end

-- Checks if ninos position is legal in board
-- (Can detect game over on spawning)
function Mino:checkLegality(tiles)
    local tiles = tiles or self.tiles
    for _, tile in pairs(tiles) do
        if not self.board:isLegal(tile.position) then
            return false
        end
    end
    return true
end

-- Creates a shadow, which indicates where the mino will without further player input
function Mino:createShadow()
    if not self.showShadow then
        return
    end
    
    -- Clear previous shadow
    self.shadow = {}
    -- Copy mino tiles with dimmed colors
    for _, tile in pairs(self.tiles) do
        table.insert(
            self.shadow, 
            Tile(
                tile.position:clone(), 
                {tile.color[1], tile.color[2], tile.color[3], tile.color[4]/2}
            )
        )
    end

    -- Move szadow to the bottom
    while not self:isOnStack(self.shadow) do
        self:transform(
            function(position) position:add(Coord(0, 1)) end,
            self.shadow
        )
    end
end

-- Moves mino to the bottom of the board
function Mino:hardDrop()
    while not self:isOnStack() do
        self:moveDown()
    end
end

-- Checks if current mino is on top of the stack
-- (if it can't move down anymore, it is on top)
function Mino:isOnStack(tiles)
    local tiles = tiles or self.tiles
    for _, tile in pairs(tiles) do
        local newPosition = tile.position:clone()
        newPosition:add(Coord(0, 1))
        if not self.board:isLegal(newPosition) then
            return true
        end
    end
    return false
end

-- Helper function for moving mino 
function Mino:move(offset)
    local legal = self:transform(
        function(position)
            position:add(offset)
        end
    )
    if legal then
        self.center:add(offset)
    end 
end

-- Moves mino one row down
function Mino:moveDown()
    self:move(Coord(0, 1))
end

-- Moves mino one col left
function Mino:moveLeft()
    self:move(Coord(-1, 0))
end

-- Moves mino one col right
function Mino:moveRight()
    self:move(Coord(1, 0))
end

-- Pushes the minos tiles into the board
-- (To be used when mino is hardlocked)
function Mino:push()
    for _, tile in pairs(self.tiles) do
        self.board:addTile(tile)
    end
end

-- Sets mino to initial position and rotation
function Mino:resetTiles()
    local mino = SHAPES[self.type]
    for _, position in pairs(mino.positions) do
        table.insert(self.tiles, Tile(position:clone(), mino.color))
    end
    self.center = mino.center:clone()

    local offset = self.board.spawnPosition:clone()
    offset:add(Coord(-1, -1))

    for _, tile in pairs(self.tiles) do
        tile.position:add(offset)
    end
    self.center:add(offset)
end

-- Rotates mino counterclockwise
function Mino:rotateLeft()
    self:transform(
        function(position)
            position:substract(self.center)
            local column = position.y
            local row = -position.x
            position.x = column
            position.y = row
            position:add(self.center)
        end
    )
end

-- Rotates mino clockwise
function Mino:rotateRight()
    self:transform(
        function(position)
            position:substract(self.center)
            local column = -position.y
            local row = position.x
            position.x = column
            position.y = row
            position:add(self.center)
        end
    )
end

-- Helper function for all movement
-- (Checks legality)
function Mino:transform(func, tiles)
    local tiles = tiles or self.tiles
    -- Keep track of current coordinates
    for _, tile in pairs(tiles) do
        tile.oldPosition = tile.position:clone()
    end
    
    -- Apply transformation
    for _, tile in pairs(tiles) do
        func(tile.position)
    end
    
    -- Check legality
    legal = self:checkLegality(tiles)

    -- If not legal, reset positions
    if not legal then
        for _, tile in pairs(tiles) do
            tile.position = tile.oldPosition
        end
    end
    
    return legal
end

return Mino