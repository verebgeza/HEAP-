local Tile = Class{}

function Tile:init(position, color)
    self.position = position
    self.color = color
end

function Tile:update(dt)
end

function Tile:render()
end

-- Renders the tile relative to the board it's attached to
function Tile:renderTile(board)
    local x = board:getX(self.position.x)
    local y = board:getY(self.position.y)
    
    -- If tile is in a hidden part of the board
    if x == nil or y == nil then 
        return
    end

    love.graphics.setColor(self.color)
    love.graphics.rectangle("fill", x, y, board.tilesize, board.tilesize)
end

return Tile