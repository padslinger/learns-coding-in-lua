function test_prints_the_players()
  local found = run_solution():find("NEON CANYON\n1 PLAYER\n", 1, true)
  expect_true(found ~= nil, "the line 1 PLAYER comes right after NEON CANYON")
end

function test_prints_the_high_score()
  local found = run_solution():find("\n1 PLAYER\nHIGH SCORE 900\n", 1, true)
  expect_true(found ~= nil, "the line HIGH SCORE 900 comes right after 1 PLAYER")
end

function test_ends_with_press_start()
  local found = run_solution():find("\nPRESS START\n$")
  expect_true(found ~= nil, "the last line on the screen is PRESS START")
end

function test_prints_the_whole_start_screen()
  expect_equal(
    run_solution(),
    "NEON CANYON\n1 PLAYER\nHIGH SCORE 900\nPRESS START\n",
    "the whole start screen, four lines"
  )
end
