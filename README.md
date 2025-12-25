# Choppa Trouble

## Video Demo: <URL HERE>

## Description:

HEAP! is a remake of the classic block stacker video game Tetris with the help of the Love2D framework. The gameplay features blocks (tetrominos) falling from the top of the game board, and the player must to place them at the bottom of the board so that they form complete lines without gaps. If a line is complete, it disappears, so it creates more room for the following pieces. The game ands, when there is no more room for a new block to appear. There is no win condition, but with each 10 cleared lines the falling pieces become faster, making the game progressively challenging. Also, with sticking to the true random block generation of the original version of Tetris, theoretically the game can't last forever.

### main.lua

Containes very little code, it loads external libraries and all internal code, sets up the game window, loads assets (fonts, sounds), and sets up the state machine. Then The program delegates its keypressed, update and render function to the statemachine.

### assets

Home of the used font and sound files.

### assets/fonts

My font of choice is PressStart2P from Google Fonts which is used in multiple font sizes. The Game title is a custom design and doesn't uses a font, it's created with the games grid system instead.

### assets/sounds

All sounds are created with BFXR.

### lib

Home of the external libraries.

### lib/class.lua

This allows to use lua's tables similar to classes in other programming languages including initializing and inheritance. Crated by Matthias Richter.

### lib/push.lua

This is used to allow resizing the game window. Created by Ulysse Ramage.

### lib/statemachine.lua

The state machine is used for creating unique state classes for different parts of the game, making the code cleaner. Created by Colton Ogden.

### src

Every code written by me.

### src/states

    Start
    |
    Play
    |
    Game over
    |
    Start

### src/states/basestate.lua

Containes empty function for other state classes to inherit. Created by Colton Ogden but it made more sense tu put it here than lib/.

### src/startstate.lua

The start state creates a new Game object, which it passes forward to the following states. This state is also used to greet and inform the user of the controls.

### src/playstate.lua

The actual gameplay takes place here. The keypressed, update and render function are fully delegated to the Game object. In the event of game over it advances to the game over state.

### src/gameoverstate.lua

It informs the user the current score and the high score. Pressing any key will advance to the start state again.

### src/board.lua

The board object is used for both the active game field and the preview of the upcoming block. The class extends the grids functionality so it can serve the needs of a block stacker game. The Tetris games feature a 10 x 20 visible grid, but usually there are 2 invisible rows above them, where the new blocks appear. The board object accomodates this need by overriding some of the grids methods. It also has extra functions for detecting and clearing full lines.

### src/constants.lua

These are the constanst that can be accessed in the game globally. Mostly the colors which can be modified here easily.

### src/coord.lua

The coord object represents a point in a Cartesian coordinate system. The only properties are the x and y coordinates. It can add two coord object together like vectors, clone a coord with returning a new exact copy, and comparing coord with other coord instances or coord lists. Not all functions are used in the game.

### src/dependencies.lua

Only the dependencies.lua is included in the main file. All other dependencies (external libraries too) are listed and included here.

### src/game.lua

Creates an active game board and a preview board, with an active and preview mino. It keeps tag on current score and high score. Levels (speed increases) are predefined. The keypressed method delegates everything to the mino. The game logic finds place here in the update method. And the render method also delegates to its boards and minos.

### drc/grid.lua

Represents a rectangular grid in a Cartesian coordinate system, where points can only be whole numbers. It is created empty and later tiles can be added and removed. The render function delegates the actual rendering to the tiles themselves, but the tiles will later ask the grid for their x and y positions.

### src/init.lua

The definition of fonts and font styles, the loading of sounds, the creation of game state, and the setup of the game window all take places here. It's run only once at the beginning of the program. It's separated into a different file to keep the code cleaner. This part of the code may be copied or heavily derived from Colton Ogden work of CS50's game development course.

### src/mino.lua

The minos (blocks) are made up of 4 neighbouring tiles, and are always attached to a board., but its tiles are not initially put into the board. They can be controlled by the player in the left, right and down direction, but never upward, and also rotated clockwise and counterclockwise. Movement must obey the bords physical restrictions and minos cant overlap the other block in the board. When the mino touches tha stack (other tiles in the board), its tiles are added to the active board and a new mino is spawned.

### src/paragraph.lua

The paragraph class is used to make formatting and rendering text easier. It can be used with styles defined in the init.lua.

### src/tile.lua

The Blocks of the game are made up of 4 neighbouring tiles. The tiles only have a position (coord) and color attribute. The position defines there relative position in a board object, the exact x and y coordinates where they are needed to be rendered must be calculated by the board.
