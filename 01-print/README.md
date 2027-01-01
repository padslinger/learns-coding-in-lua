# Wake Up the Robot

Lesson 1 of PadSlinger learns coding in Lua: Print. Watch the video: https://youtu.be/2o1L6ahaCHo

- `solution.lua` is the file to start from. Run it with `just run`.
- `padslinger.lua` is the code PadSlinger wrote in the video.
- `solution_test.lua` has the tests. Run them with `just test`.

A program is a list of lines that tell the computer what to do. The computer
does them one after the other, from the top to the bottom. The line `print`
tells it to show some text on the screen.

The text goes between two quotes, like this: `"Woof!"`. Text in quotes is
called a string. The computer shows a string exactly as you typed it, letter
by letter, but without the quotes.

## Example

This program has two lines:

```lua
print("Woof!")
print("I am Rex.")
```

When you run it, the screen shows:

```
Woof!
I am Rex.
```

Two `print` lines, so two lines on the screen. The top one comes first.

Look closely at one line. It has four parts, always in this order:

| Part | What it is |
|------|------------|
| `print` | the word that means: show this |
| `(` | an opening bracket |
| `"Woof!"` | the string: a quote, the text, a quote |
| `)` | a closing bracket |

## Your task

Bolt is a small robot. It is asleep. Your program wakes it up and makes it
talk.

Open `solution.lua`. The first line of the program is already written. Add
three more `print` lines below it, so that the screen shows exactly this:

```
Beep boop!
[o_o]
I am Bolt the robot.
I am ready to play.
```

The second line is the face of Bolt. A string can hold any characters, not
only letters

In `solution.lua` you will see lines that start with `--`. Such a line is
called a comment. The computer skips it. It is a note for you, and here the
notes say what goes where.

Rules:

- Four lines on the screen, in this order. No more, no less.
- Every character counts: capital letters, spaces, the `!` and the `.` at the
  end.
- One `print` for every line on the screen.
- No space at the start or at the end of a line.

## Try it

Save the file: type `:w` and press Enter. Then, in the shell:

```
just run
```

This runs your program. To run a program means: the computer does its lines.
Look at the screen and compare it with the four lines above.

Did the computer answer with a line that has the word `error` in it? Then one
line is not complete. Look for a missing quote or a missing bracket. The number
in the message is the line where the computer got stuck.

When the screen looks right, check your work:

```
just test
```

Every line that starts with `PASS` is a test your program passed. A line that
starts with `FAIL` tells you what is still different.
