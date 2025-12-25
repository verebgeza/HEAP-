StartState = Class{__includes = BaseState}

function StartState:enter(game)
    -- Create new object or reset
    self.game = game or Game()

    -- Create title
    self.titleGrid = self:createTitle()

    -- Create greetings and informative texts
    self.paragraphs = {
        Paragraph(
            "Heap is the new stack!", 
            Coord(100, 300), gStyles.regular),
        Paragraph(
            "Controls:\n" ..
            "Left arrow: Move left\n"..
            "Right arrow: Move right\n" ..
            "Down arrow: Move down\n" ..
            "Up arrow: Hard drop\n" ..
            "Y: Rotate left\n" ..
            "X: Rotate right\n", 
            Coord(100, 400), gStyles.regular, COLORS.text
        ),
        Paragraph(
            "Press space to play!", 
            Coord(100, 500), gStyles.large, COLORS.text)
    }
end

function StartState:keypressed(key)
    if key == "space" then
        gSounds.select:play()
        gStateMachine:change('play', self.game)
    end
end

function StartState:update(dt)
end

function StartState:render()
    -- Render title
    self.titleGrid:render()

    -- Greet and inform user
    for _, paragraph in pairs(self.paragraphs) do
        paragraph:render()
    end
end

-- Helper function for creating the game title with the help of the grid class
function StartState:createTitle()
    
    -- The coordinates of "HEAP!""
    local titleCoords = {
        Coord(1, 1), Coord (1, 2), Coord(1, 3), Coord(1, 4),
        Coord(2, 1), Coord (2, 2), Coord(2, 3), Coord(2, 4),
                                   Coord(3, 3),
        Coord(4, 1), Coord (4, 2), Coord(4, 3), Coord(4, 4),

        Coord(6, 1), Coord (6, 2), Coord(6, 3), Coord(6, 4),
        Coord(7, 1), Coord (7, 2), Coord(7, 3), Coord(7, 4),
        Coord(8, 1), Coord (8, 2),              Coord(8, 4),
        Coord(9, 1),                            Coord(9, 4),

        Coord(11, 1), Coord (11, 2), Coord(11, 3), Coord(11, 4),
        Coord(12, 1), Coord (12, 2), Coord(12, 3), Coord(12, 4),
        Coord(13, 1),                Coord(13, 3),
        Coord(14, 1), Coord (14, 2), Coord(14, 3), Coord(14, 4),

        Coord(16, 1), Coord (16, 2), Coord(16, 3), Coord(16, 4),
        Coord(17, 1), Coord (17, 2), Coord(17, 3), Coord(17, 4),
        Coord(18, 1),                Coord(18, 3),
        Coord(19, 1), Coord (19, 2), Coord(19, 3),
        
        Coord(21, 1), Coord (21, 2),               Coord(21, 4)
    }

    -- Colors of the title
    local captionColor = COLORS.yellow
    local shadowColor = COLORS.blue

    -- Parameters of the title grid
    local rows = 9
    local cols = 43
    local x = 50
    local y = 50
    local tilesize = 16
    local border = 0
    local gap = 0
    
    local titleGrid = Grid(rows, cols, x, y, tilesize, border, gap)
    
    -- Populate tiles
    for _, coord in pairs(titleCoords) do
        -- Shadow (in the back)
        titleGrid:addTile(Tile(Coord(coord.x * 2, coord.y * 2), shadowColor))
        titleGrid:addTile(Tile(Coord(coord.x * 2 + 1, coord.y * 2), shadowColor))
        titleGrid:addTile(Tile(Coord(coord.x * 2, coord.y * 2 + 1), shadowColor))
        titleGrid:addTile(Tile(Coord(coord.x * 2 + 1, coord.y * 2 + 1), shadowColor))
        
        -- Caption (in the front)
        titleGrid:addTile(Tile(Coord(coord.x * 2 - 1, coord.y * 2 - 1), captionColor))
        titleGrid:addTile(Tile(Coord(coord.x * 2, coord.y * 2 - 1), captionColor))
        titleGrid:addTile(Tile(Coord(coord.x * 2 - 1, coord.y * 2), captionColor))
        titleGrid:addTile(Tile(Coord(coord.x * 2, coord.y * 2), captionColor))
    end

    return titleGrid
end