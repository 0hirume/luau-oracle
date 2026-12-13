
local function collatz(x : number)
    return if ((x % 2) == 1) then 3 * x + 1 else x // 2
end
