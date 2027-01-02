# The High Score Card

Lesson 5 of PadSlinger learns coding in Lua: Variables (part 2). Watch the video: https://youtu.be/sKkEkZdIRmY

- `solution.lua` is the file to start from. Run it with `just run`.
- `padslinger.lua` is the code PadSlinger wrote in the video.
- `solution_test.lua` has the tests. Run them with `just test`.

PadSlinger found an old arcade machine, Comet Rodeo, in the back of a saloon. Its high score card still shows the champion, but the score is gone. Put it back.

## The new thing

A variable is a box with a name. You put something in it, and the computer remembers it. `local` makes a new box, and `=` puts something in.

```lua
local lives = 3
print("lives")
print(lives)
```

```
lives
3
```

With quotes, `print("lives")` shows the word itself. Without quotes, `print(lives)` looks in the box named `lives` and shows what is in it.

## Your mission

The box `player` is already there, and the card shows it. Add the score below it.

1. Make a box named `score` and put `900` in it. Nothing new shows yet: the box is full, but nobody looked inside.
2. Print the word `score`.
3. Print what is in the box `score`.

The screen shows exactly:

```
player
PadSlinger
score
900
```

## Try it

Run `just run` in the shell after every line you add. You see `score` two times and no `900`? Then both prints have quotes. Take the quotes off the last one, and the computer looks in the box.

When the screen looks right, type `just test`. Every line that starts with `PASS` is a test your program passed. A line that starts with `FAIL` tells you what is still different.
