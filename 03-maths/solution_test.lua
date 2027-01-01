function test_prints_the_whole_hunt_exactly()
  expect_equal(
    run_solution(),
    "Start: 25\nChest: 40\nShop: 28\nFountain: 56\nShare: 33\n",
    "everything the program prints"
  )
end

function test_start_and_chest_lines_are_still_there()
  local first = "Start: 25\nChest: 40\n"
  expect_equal(run_solution():sub(1, #first), first, "the first two lines")
end

function test_shop_takes_12_coins_away()
  local found = run_solution():find("\nShop: 28\n", 1, true)
  expect_true(found ~= nil, "the third line is exactly: Shop: 28 (40 minus 12)")
end

function test_fountain_makes_2_times_as_many_coins()
  local found = run_solution():find("\nFountain: 56\n", 1, true)
  expect_true(found ~= nil, "the fourth line is exactly: Fountain: 56 (28 times 2)")
end

function test_share_adds_the_coins_of_milo_first_then_divides()
  local output = run_solution()
  expect_true(
    output:find("Share: 61", 1, true) == nil,
    "Share: 61 means the brackets are missing, the adding has to come first"
  )
  local last = "\nShare: 33\n"
  expect_equal(output:sub(-#last), last, "the last line (56 plus 10, then divided by 2)")
end

function test_prints_five_lines_and_no_more()
  local _, count = run_solution():gsub("\n", "")
  expect_equal(count, 5, "how many lines the program prints")
end
