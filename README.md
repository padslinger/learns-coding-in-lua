# PadSlinger learns coding in Lua

The lessons of the YouTube series [PadSlinger learns coding in Lua](https://www.youtube.com/playlist?list=PLQWhD89gSmV4) on the [PadSlinger channel](https://www.youtube.com/@padslinger).

Every folder is one video. It has the task, the file to start from, the tests and the code PadSlinger wrote.

| # | Lesson | Task | Video |
|---|---|---|---|
| 1 | [Print](01-print/) | Wake Up the Robot | https://youtu.be/2o1L6ahaCHo |
| 2 | [Variables](02-variables/) | The Hero Card | https://youtu.be/BMgi458r-iA |
| 3 | [Maths](03-maths/) | The Treasure Hunt | https://youtu.be/zn3pmV7TlbM |
| 4 | [Print (part 2)](04-print-part-2/) | Press Start | https://youtu.be/p7L9M-_53lA |
| 5 | [Variables (part 2)](05-variables-part-2/) | The High Score Card | https://youtu.be/sKkEkZdIRmY |

## Try a lesson yourself

1. Install Lua from https://www.lua.org.
2. Open the folder of a lesson and read its `README.md`.
3. Write your code in `solution.lua`. Any editor works. PadSlinger uses [Neovim](https://neovim.io).
4. Run it with `just run` and compare the screen with the task.
5. Check it with `just test`. Every line that starts with `PASS` is a test your program passed.
6. Stuck? Look at `padslinger.lua`, or watch the video.

`just` is a small tool that runs the commands of a project, from https://just.systems. Without it, type `lua solution.lua` to run and `lua runner.lua` to test.
