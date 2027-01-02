function test_still_shows_the_player()
  local out = run_solution()
  local top = out:sub(1, 18)
  expect_equal(top, "player\nPadSlinger\n",
    "the first two lines stay: the word player, then PadSlinger")
end

function test_prints_the_word_score()
  local out = run_solution()
  local third = out:match("^[^\n]*\n[^\n]*\n([^\n]*)\n")
  expect_equal(third, "score",
    "line 3 is the word score: a print with quotes")
end

function test_prints_what_is_in_the_box()
  local out = run_solution()
  local fourth = out:match("^[^\n]*\n[^\n]*\n[^\n]*\n([^\n]*)\n")
  expect_equal(fourth, "900",
    "line 4 is what is in the box score: a print without quotes")
end

function test_shows_the_whole_card()
  expect_equal(run_solution(), "player\nPadSlinger\nscore\n900\n",
    "the card has four lines and nothing else")
end
