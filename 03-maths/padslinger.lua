-- Zara goes on a treasure hunt. The program counts her coins.

-- The start is already written. Zara has 25 coins.
local coins = 25
print("Start: " .. coins)

-- The chest is already written too. Look at it closely.
-- Line 1 changes the box: open coins, add 15, put the answer back.
-- Line 2 shows what is in the box now.
coins = coins + 15
print("Chest: " .. coins)

-- Shop: the sword costs 12 coins. Take 12 away from coins.
-- Then print the line. The screen shows: Shop: 28
coins = coins - 12
print("Shop: " .. coins)
-- Fountain: the coins become 2 times as many.
-- Then print the line. The screen shows: Fountain: 56
coins = coins * 2
print("Fountain: " .. coins)
-- Share: add the 10 coins of Milo to coins, then divide by 2.
-- The adding comes first, so it goes inside brackets.
-- Then print the line. The screen shows: Share: 33
coins = coins + 10
coins = coins / 2
print("Share: " .. coins)
