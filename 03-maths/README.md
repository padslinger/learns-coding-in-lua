# The Treasure Hunt

Lesson 3 of PadSlinger learns coding in Lua: Maths. Watch the video: https://youtu.be/zn3pmV7TlbM

- `solution.lua` is the file to start from. Run it with `just run`.
- `padslinger.lua` is the code PadSlinger wrote in the video.
- `solution_test.lua` has the tests. Run them with `just test`.

The computer is very good at maths. You write the sum, and the computer works
out the answer. It can also open a box, change the number inside, and put the
new number back in the same box.

There are four signs for maths:

| Sign | It means | You write | The computer gets |
|------|----------|-----------|-------------------|
| `+` | plus | `7 + 2` | `9` |
| `-` | minus | `7 - 2` | `5` |
| `*` | times | `7 * 2` | `14` |
| `/` | divided by | `8 / 2` | `4` |

This line changes a variable:

```lua
score = score + 5
```

Read it from the right side. The computer opens the box `score`, adds 5 to
what is inside, and puts the answer back in the box `score`. There is no
`local` in front, because the box is already there. `local` is only for a new
box.

## Example

```lua
local score = 10
print("Score: " .. score)
score = score + 5
print("Score: " .. score)
print(2 + 3 * 4)
print((2 + 3) * 4)
```

When you run it, the screen shows:

```
Score: 10
Score: 15
14
20
```

The two `Score` lines are the same `print`, but the number changed in between.

Now look at the last two lines. The computer does `*` and `/` first, and `+`
and `-` after that. So `2 + 3 * 4` is `2 + 12`, which is `14`.

Brackets change the order. What is inside the brackets is done first. So
`(2 + 3) * 4` is `5 * 4`, which is `20`.

## Your task

Zara the hero goes on a treasure hunt. She starts with 25 coins. Your program
counts her coins after every step of the hunt.

Open `solution.lua`. The start and the first step are already written. Read
them, then write the three steps that are missing.

| Step | What happens | Zara has |
|------|--------------|----------|
| Start | Zara has 25 coins. | 25 |
| Chest | She finds a chest with 15 coins. Already written. | 40 |
| Shop | She buys a sword. It costs 12 coins. | 28 |
| Fountain | A magic fountain makes her coins 2 times as many. | 56 |
| Share | She meets her friend Milo. Milo has 10 coins. They put all the coins together. Then they divide them by 2, so each one gets the same. | 33 |

Every step is two lines in the program: one line that changes `coins`, and
one `print` line that shows the new number.

When the program is ready, the screen shows exactly this:

```
Start: 25
Chest: 40
Shop: 28
Fountain: 56
Share: 33
```

Rules:

- Five lines on the screen, in this order. No more, no less.
- Every character counts: the capital letter, the `:`, and one space after it.
- No space at the start or at the end of a line.
- The computer does the maths, not you. Never type `28`, `56` or `33` in the
  program. Type the numbers from the story: `12`, `2` and `10`.
- Every step changes the same variable, `coins`. Do not make a new variable.
- In the Share step the coins are put together first and divided after that.
  You need brackets for this.

## Try it

Save the file: type `:w` and press Enter. Then, in the shell:

```
just run
```

Look at the screen and compare it with the five lines above.

Does the same number show two times, like `Chest: 40` and then `Shop: 40`?
Then the box did not change. The line that changes it has to start with
`coins =`.

Does the last line say `Share: 61`? Then the brackets are missing. Without
brackets the computer divides first: `10 / 2` is `5`, and `56 + 5` is `61`.
Only the coins of Milo got divided.

Now play with it. Change the price of the sword from `12` to `20`. Save and run
again. Every line after the shop changed, and you changed only one number.
Then put `12` back and save, so the check can be green.

When the screen looks right, check your work:

```
just test
```

Every line that starts with `PASS` is a test your program passed. A line that
starts with `FAIL` tells you what is still different.
