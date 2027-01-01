-- A hero card for a game. The card shows the name and the coins.

-- Step 1 is already written. The variable hero remembers the name.
-- Look at it closely: local, the name, the = sign, the value.
local hero = "Zara"
-- Step 2: make a variable called coins. It remembers the number 25.
-- A number has no quotes.
local coins = 25
-- Step 3: print the name line. Join a string and hero with two dots.
-- The screen shows: Hero: Zara
print("Hero: " .. hero)

-- Step 4: print the coins line. Join a string and coins.
-- The screen shows: Coins: 25
print("Coins: " .. coins)

-- Step 5: print the last line. Join hero, a string, coins and a string.)
-- The screen shows: Zara has 25 coins.
print (hero .. " has " .. coins .. " coins.")
