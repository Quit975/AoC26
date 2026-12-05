require "utils/strings"
require "utils/sets"

local input_file, error_msg = io.open("inputs\\day1input.txt", "r");
if not input_file then
    print(error_msg);
    return;
end

function SolveFirstPart()
    local start_time = os.clock();
    local solution = 0;
    
    local map = {};
    local res1 = {num = 0, count = 0};
    local res2 = {num = 0, count = 0};
    local res3 = {num = 0, count = 0};

    for line in input_file:lines() do
        if map[line] == nil then
            map[line] = 1;
        else
            map[line] = map[line] + 1;
        end

        local num = tonumber(line);
        local count = map[line];
        assert(type(num) == "number" and type(count) == "number");

        if res1.num == num then
            assert(count == res1.count + 1);
            res1.count = count;
            goto continue;
        elseif res2.num == num then
            assert(count == res2.count + 1);
            res2.count = count;
            goto continue;
        elseif res3.num == num then
            assert(count == res3.count + 1);
            res3.count = count;
            goto continue;
        end

        if res1.count < count then
            res1.num = num;
            res1.count = count;
        elseif res2.count < count then
            res2.num = num;
            res2.count = count;
        elseif res3.count < count then
            res3.num = num;
            res3.count = count;
        end
        ::continue::
    end
    input_file:seek("set", 0);

    solution = res1.num * res2.num * res3.num;

    local end_time = os.clock();
    local final_time = end_time - start_time;
   
    print("First part solution!");
    print(string.format("The solution is %d", solution));
    print(string.format("The solution took %f seconds", final_time));
end


function SolveSecondPart()
    local start_time = os.clock();
    local solution = 0;

    local map = {};

    for line in input_file:lines() do
        if map[line] == nil then
            map[line] = 1;
        else
            map[line] = map[line] + 1;
        end
    end
    input_file:seek("set", 0);
    
    local array = {}
    for k,v in pairs(map) do
        table.insert(array, {tonumber(k), v});
    end

    table.sort(array, function(a, b)
        return a[2] < b[2];
    end);

    solution = array[1][1] * array[2][1] * array[3][1];

    local end_time = os.clock();
    local final_time = end_time - start_time;

    print("Second part solution!");
    print(string.format("The solution is %d", solution));
    print(string.format("The solution took %f seconds", final_time));
end

SolveFirstPart();
SolveSecondPart();