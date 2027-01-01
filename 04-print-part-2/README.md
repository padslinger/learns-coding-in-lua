# Press Start

Lesson 4 of PadSlinger learns coding in Lua: Print (part 2). Watch the video: https://youtu.be/p7L9M-_53lA

- `solution.lua` is the file to start from. Run it with `just run`.
- `padslinger.lua` is the code PadSlinger wrote in the video.
- `solution_test.lua` has the tests. Run them with `just test`.

PadSlinger found an old arcade machine, a big game box that runs on coins. Its start screen is almost empty, and you will fill it.

## The new thing

A program is a list of lines, and the computer does them from top to bottom. `print` shows a text on the screen. The text goes between two quotes and is called a string. Here is a program, and below it what the screen shows:

```lua
print("SPACE DUEL")
print("GET READY")
```

```
SPACE DUEL
GET READY
```

## Your mission

Open `solution.lua`. The first `print` is already written. The lines that start with `--` are comments: notes for you, the computer skips them.

1. Print `1 PLAYER`.
2. Print `HIGH SCORE 900`. The high score is the best score so far.
3. Print `PRESS START`.

At the end, the screen shows exactly this:

```
NEON CANYON
1 PLAYER
HIGH SCORE 900
PRESS START
```

## Try it

Save with `:w`, then type `just run` in the shell. Do it after every line you add. If you see `unfinished string`, a quote is missing at the end of a text: add the `"`.

When the screen looks right, type `just test`. Every line that starts with `PASS` is a test your program passed. A line that starts with `FAIL` tells you what is still different.
