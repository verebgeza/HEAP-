local Paragraph = Class{}

function Paragraph:init(text, position, style)
    self.text = text
    self.position = position
    self.style = style
end

function Paragraph:render()
    love.graphics.setFont(self.style.font)
    love.graphics.setColor(self.style.color)
    love.graphics.printf(
        self.text, 
        self.position.x, 
        self.position.y, 
        self.style.limit or 600, 
        self.style.align
    )
end

return Paragraph