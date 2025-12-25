local Grid = Class{}

function Grid:init(rows, cols, x, y, tilesize, border, gap)
    self.rows = rows
    self.cols = cols
    self.x = x
    self.y = y
    self.tilesize = tilesize
    self.border = border
    self.gap = gap

    self.width = self.cols * self.tilesize + 2 * self.border + self.gap * (self.cols + 1)
    self.height = self.rows * self.tilesize + 2 * self.border + self.gap * (self.rows + 1)

    self.tiles = {}
    for row = 1, self.rows do
        self.tiles[row] = {}
        for col = 1, self.cols do
            self.tiles[row][col] = null
        end
    end
end

function Grid:update(dt)
end

function Grid:render()
    -- Render border if needed
    self:renderBorder()
    -- Render tiles
    self:renderTiles(1, 1, self.rows, self.cols)
end

function Grid:addTile(tile)
    local row = tile.position.y
    local col = tile.position.x
    self.tiles[row][col] = tile
end

function Grid:getX(col)
    local x = self.x + (col - 1) * self.tilesize + col * self.gap
    return x
end

function Grid:getY(row)
    local y = self.y + (row - 1) * self.tilesize + row * self.gap
    return y
end

function Grid:removeTile(tile)
    local row = tile.position.y
    local col = tile.position.x
    self.tiles[row][col] = nil
end

function Grid:renderBorder()
    if self.border > 0 then
        love.graphics.setColor(COLORS.border)
        love.graphics.setLineWidth(self.border)
        love.graphics.rectangle(
            "line", 
            self.x - self.border / 2, 
            self.y - self.border / 2, 
            self.width - self.border / 2 - 1, 
            self.height - self.border / 2 - 1
        )
        love.graphics.setLineWidth(1)
    end
end

function Grid:renderTiles(firstRow, firstCol, lastRow, lastCol)
    for row = firstRow, lastRow do
        for col = firstCol, lastCol do
            if self.tiles[row][col] ~= null then
                self.tiles[row][col]:renderTile(self)
            end 
        end
    end
end

return Grid