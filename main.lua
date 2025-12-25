require "src/dependencies"

function love.load()
    -- Initialize window, assets and the statemachine
    init.fonts()
    init.graphics()
    init.rng()
    init.sounds()
    init.states()
    init.window()
end

function love.keypressed(key)
    if key == "escape" then
        love.event.quit()
    end
    gStateMachine:keypressed(key)
end

function love.resize(w, h)
    push:resize(w, h)
end

function love.update(dt)
    gStateMachine:update(dt)
end

function love.draw()
    push:start()
    gStateMachine:render()
    push:finish()
end