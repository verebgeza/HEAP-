local init = {x = 0}

function init.fonts()
    -- Load fonts
    local fontFile = "assets/fonts/PressStart2P-Regular.ttf"
    gFonts = {
        small = love.graphics.newFont(fontFile, 8),
        regular = love.graphics.newFont(fontFile, 12),
        large = love.graphics.newFont(fontFile, 20)
    }

    -- Create font styles
    gStyles = {
        small = {font = gFonts.small, color = COLORS.text, align = "left"},
        regular = {font = gFonts.regular, color = COLORS.text, align = "left"},
        centered = {font = gFonts.regular, color = COLORS.text, align = "center"},
        large = {font = gFonts.large, color = COLORS.text, align = "left"},
        score = {font = gFonts.large, color = COLORS.text, align = "right"},
    }
end

function init.graphics()
end

function init.sounds()
    gSounds = {
        drop = love.audio.newSource("assets/sounds/drop.wav", "static"),
        gameOver = love.audio.newSource("assets/sounds/gameover.wav", "static"),
        levelChange = love.audio.newSource("assets/sounds/levelchange.wav", "static"),
        select = love.audio.newSource("assets/sounds/select.wav", "static")
    }
end

function init.rng()
    -- Seed the RNG
    math.randomseed(os.time())
end

function init.states()
    -- Initialize state machine with all state-returning functions
    gStateMachine = StateMachine {
        ["start"] = function() return StartState() end,
        ["play"] = function() return PlayState() end,
        ["gameOver"] = function() return GameOverState() end
    }
    
    gStateMachine:change('start')
end

-- Window and screen properties
function init.window()
    -- Physical screen dimensions
    WINDOW_WIDTH = 1280
    WINDOW_HEIGHT = 720

    -- Virtual resolution dimensions
    VIRTUAL_WIDTH = 1280
    VIRTUAL_HEIGHT = 720

    -- Initialize our nearest-neighbor filter
    love.graphics.setDefaultFilter('nearest', 'nearest')

    -- App window title
    love.window.setTitle('HEAP')

    -- Initialize our virtual resolution
    push:setupScreen(VIRTUAL_WIDTH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT, {
        vsync = true,
        fullscreen = false,
        resizable = true
    })
end

return init