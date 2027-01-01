function test_prints_the_whole_card_exactly()
  expect_equal(
    run_solution(),
    "Hero: Zara\nCoins: 25\nZara has 25 coins.\n",
    "everything the program prints"
  )
end

function test_first_line_shows_the_name_of_the_hero()
  local first = "Hero: Zara\n"
  expect_equal(run_solution():sub(1, #first), first, "the first line")
end

function test_second_line_shows_the_coins()
  local found = run_solution():find("\nCoins: 25\n", 1, true)
  expect_true(found ~= nil, "the second line is exactly: Coins: 25")
end

function test_last_line_says_how_many_coins_zara_has()
  local last = "\nZara has 25 coins.\n"
  expect_equal(run_solution():sub(-#last), last, "the last line")
end

function test_prints_three_lines_and_no_more()
  local _, count = run_solution():gsub("\n", "")
  expect_equal(count, 3, "how many lines the program prints")
end

function test_no_two_words_are_stuck_together()
  local output = run_solution()
  expect_true(output:find("Hero: ", 1, true) ~= nil, "a space after Hero:")
  expect_true(output:find("Coins: ", 1, true) ~= nil, "a space after Coins:")
  expect_true(output:find(" has ", 1, true) ~= nil, "a space before and after has")
  expect_true(output:find(" coins.", 1, true) ~= nil, "a space before coins.")
end
