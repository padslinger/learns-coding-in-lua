# The Hero Card

Lesson 2 of PadSlinger learns coding in Lua: Variables. Watch the video: https://youtu.be/BMgi458r-iA

- `solution.lua` is the file to start from. Run it with `just run`.
- `padslinger.lua` is the code PadSlinger wrote in the video.
- `solution_test.lua` has the tests. Run them with `just test`.

A variable is a box with a name on it. You put something in the box, and the
computer remembers it. Later you write the name of the box, and the computer
uses what is inside.

This line makes a variable:

```a
local pet = "Rex"
```

It has four parts, always in this order:

| Part | What it is |
|------|------------|
| `local` | the word that means: here comes a new variable |
| `pet` | the name of the box. You choose the name |
| `=` | means: put what comes next in the box |
| `"Rex"` | the value. The value is what the box remembers |

A value can be a string, like `"Rex"`. It can also be a number, like `3`. A
number is written without quotes.

Two dots `..` join two pieces of text. The two pieces become one text.

## Example

```lua
local pet = "Rex"
local age = 3
print(pet)
print("My dog is " .. pet)
print(pet .. " is " .. age .. " years old.")
```

When you run it, the screen shows:

```
Rex
My dog is Rex
Rex is 3 years old.
```

Look at `print(pet)`. There are no quotes around `pet`. So the computer opens
the box called `pet` and shows what is inside: `Rex`. With quotes, `print("pet")`
would show the word `pet`.

Look at the spaces too. The two dots add no space. The space after `is` sits
inside the quotes: `"My dog is "`.

## Your task

You are making a game. Every hero in the game has a card. The card shows the
name of the hero and how many coins the hero has.

Open `solution.lua`. The first line of the program is already written. It makes
a variable called `hero` that remembers the name `"Zara"`.

Do these steps, below that line:

1. Make a variable called `coins` that remembers the number `25`.
2. Add three `print` lines, so that the screen shows exactly this:

```
Hero: Zara
Coins: 25
Zara has 25 coins.
```

Rules:

- Three lines on the screen, in this order. No more, no less.
- Every character counts: capital letters, the `:`, the spaces, the `.` at the
  end.
- There is one space after `Hero:` and one space after `Coins:`.
- No space at the start or at the end of a line.
- `"Zara"` and `25` are typed only once in the program: in the two variable
  lines. In the `print` lines, write the names `hero` and `coins` and join them
  to the rest of the text with `..`.

## Try it

Save the file: type `:w` and press Enter. Then, in the shell:

```
just run
```

Look at the screen and compare it with the three lines above.

Are two words stuck together, like `Hero:Zara`? Then a space is missing. Put it
inside the quotes.

Does the screen show the word `nil`? That is how the computer says: nothing.
It looked for a box and found none. Check that the name of the variable is
spelled the same way in every line.

Now see why a variable is useful. Change `"Zara"` in the first line to your own
name. Save and run again. Two lines on the screen changed, and you changed only
one word. Then put `"Zara"` back and save, so the check can be green.

When the screen looks right, check your work:

```
just test
```

Every line that starts with `PASS` is a test your program passed. A line that
starts with `FAIL` tells you what is still different.
