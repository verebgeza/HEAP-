local Coord = Class{}

function Coord:init(x, y)
    self.x = x
    self.y = y
end

-- 
function Coord:add(other)
    self.x = self.x + other.x
    self.y = self.y + other.y
end

-- Create a new Coord instance which is an exact copy if itself
function Coord:clone()
    clone = Coord(self.x, self.y)
    return clone
end

-- Returns true, if the coordinates matches the other one
function Coord:equals(other)
    isEqual = self.x == other.x and self.y == other.y
    return isEqual
end

-- Returns true, if the coordinates matches one of any in the list
function Coord:isIn(others)
    for _, other in pairs(others) do
        if self.equals(other) then
            return true
        end
    end
    return false
end

function Coord:substract(other)
    self.x = self.x - other.x
    self.y = self.y - other.y
end

return Coord