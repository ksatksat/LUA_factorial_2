
-- factorial
-- factorial of 4 is equals to  4 * 3 * 2 * 1 === 24
function factorial(n)
  if n == 0 or n == 1 then
    --[[When factorial(1) is called, it meets the condition
        if n == 0 or n == 1 then return 1. This returns 1 as the base value.
The purpose of returning 1 here is that 1 is the multiplicative
identity (multiplying by 1 does not change the value),
and it stops further recursive calls.]]
    return 1
  else
    --recursion

    --[[-- The Factorial of a whole number 'n' is defined
        ---as the product of that number with every whole
        ---number less than or equal to 'n' till 1. For
        ---example, the factorial of 4 is 4 × 3 × 2 × 1,
        ---which is equal to 24.]]
    return n * factorial(n - 1)
  end
end

print("This app is finds out the factorial of given number. Please enter number: ")
--[[This format tells the interpreter to scan the input for a number.
It skips any white space until it finds text that can be interpreted
as a number (which could be an integer or a decimal) and
then returns that value as a Lua number.
If no valid number is found, it returns nil.]]
local input = io.read("*n") -- "*n" reads the number from user
if input < 0 then
  print("Factorial is not definded for negative number ")
else
  local result = factorial(input)
  print("Factorial of " .. input .. " is: " .. result)
end
