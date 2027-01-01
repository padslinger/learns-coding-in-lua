function test_prints_the_four_lines_exactly()
  expect_equal(
    run_solution(),
    "Beep boop!\n[o_o]\nI am Bolt the robot.\nI am ready to play.\n",
    "everything the program prints"
  )
end

function test_starts_with_beep_boop()
  local first = "Beep boop!\n"
  expect_equal(run_solution():sub(1, #first), first, "the first line")
end

function test_shows_the_face_on_its_own_line()
  local found = run_solution():find("\n[o_o]\n", 1, true)
  expect_true(found ~= nil, "one line is exactly [o_o]")
end

function test_says_its_name_on_its_own_line()
  local found = run_solution():find("\nI am Bolt the robot.\n", 1, true)
  expect_true(found ~= nil, "one line is exactly: I am Bolt the robot.")
end

function test_ends_with_ready_to_play()
  local last = "\nI am ready to play.\n"
  expect_equal(run_solution():sub(-#last), last, "the last line")
end

function test_prints_four_lines_and_no_more()
  local _, count = run_solution():gsub("\n", "")
  expect_equal(count, 4, "how many lines the program prints")
end
