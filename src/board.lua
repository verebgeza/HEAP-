local Board = Class{__includes = Grid}

function Board:init(rows, cols, x, y, tilesize, border, gap, spawnPosition, rowsToHide)
    Grid.init(self, rows, cols, x, y, tilesize, border, gap)
    self.spawnPosition = spawnPosition
    self.rowsToClear = {}
    self.rowsToHide = rowsToHide or 0

    self.height = (self.rows - self.rowsToHide) * self.tilesize + 2 * self.border + self.gap * (self.rows - self.rowsToHide + 1)
end

function Board:update(dt)
end

-- Overrides parents method
function Board:render()
    -- Render border if needed
    self:renderBorder()
    -- Render tiles
    self:renderTiles(1 + self.rowsToHide, 1, self.rows, self.cols)
end

-- Checks if position is empty and inside the bounds of the board
function Board:isLegal(position)
    if position.x <= 0 or position.x > self.cols then
        return false
    end
    if position.y <= 0 or position.y > self.rows then
        return false
    end
    return self.tiles[position.y][position.x] == nil
end

-- Clears marked rows, and shifts down all rows above
function Board:clearRows()
    for _, rowToClear in pairs(self.rowsToClear) do
        for row = rowToClear, 2, -1 do
            self.tiles[row] = self.tiles[row - 1]
            for col = 1, self.cols do
                if self.tiles[row][col] ~= nil then
                    self.tiles[row][col].position:add(Coord(0, 1))
                end
            end
        end
        self.tiles[1] = {}
        for i = 1, self.cols do
            table.insert(self.tiles[1], nil)
        end
    end
    self.rowsToClear = {}
end

-- Overrides parents method
function Board:getY(row)
    -- Handle hidden rows
    if row <= self.rowsToHide then
        return nil
    end
    
    -- Calculate y value with hidden rows in mind
    y = self.y + (row - self.rowsToHide - 1) * self.tilesize + (row - self.rowsToHide) * self.gap
    
    return y
end

-- Checks for full rows and return the number of them
function Board:numberOfFullRows()
    self:markRowsToClear()
    return #self.rowsToClear
end

-- Helper function, checks for full rows, and marks them
function Board:markRowsToClear()
    for row = 1, self.rows do
        local toClear = true
        for col = 1, self.cols do
            if self.tiles[row][col] == nil then
                toClear = false
                break
            end
        end
        if toClear == true then
            table.insert(self.rowsToClear, row)
        end
    end
end

-- Reset board, clear all tiles
function Board:reset()
    for row = 1, self.rows do
        self.tiles[row] = {}
        for col = 1, self.cols do
            self.tiles[row][col] = null
        end
    end
end

return Board