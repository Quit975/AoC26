require "utils/strings"
require "utils/sets"

local input_file, error_msg = io.open("inputs\\day2input.txt", "r");
if not input_file then
    print(error_msg);
    return;
end

function SolveFirstPart()
    local start_time = os.clock();
    local solution = 0;

    local waypoint_tracker = {path = "roygbv", idx = 1};
    local tracker_function = function (waypoint, tracker)
        local steps = 1;
        tracker.idx = tracker.idx + 1;
        if tracker.idx == 7 then tracker.idx = 1 end;
        while string.sub(tracker.path, tracker.idx, tracker.idx) ~= waypoint do
            steps = steps + 1;
            tracker.idx = tracker.idx + 1;
            if tracker.idx == 7 then tracker.idx = 1 end;
        end

        return steps;
    end
    
    for line in input_file:lines() do
        for c = 1, #line do
            local char = string.sub(line, c, c);
            solution = solution + tracker_function(char, waypoint_tracker);
        end
    end
    input_file:seek("set", 0);

    local end_time = os.clock();
    local final_time = end_time - start_time;
   
    print("First part solution!");
    print(string.format("The solution is %d", solution));
    print(string.format("The solution took %f seconds", final_time));
end


function SolveSecondPart()
    local start_time = os.clock();
    local solution = 0;

    --roygbv
    local map = { r = 0, o = 0, y = 0, g = 0, b = 0, v = 0};
    for line in input_file:lines() do
        for c = 1, #line do
            local char = string.sub(line, c, c);
            map[char] = map[char] + 1;
        end
    end
    input_file:seek("set", 0);

    local skip_amount = 0;
    if map["r"] > 0 then solution = solution + (map["r"] * 6); skip_amount = 0 else skip_amount = skip_amount + 1 end;
    if map["v"] > 0 then solution = solution + (map["v"] * 6) - 1 - skip_amount; skip_amount = 0 else skip_amount = skip_amount + 1 end;
    if map["b"] > 0 then solution = solution + (map["b"] * 6) - 1 - skip_amount; skip_amount = 0 else skip_amount = skip_amount + 1 end;
    if map["g"] > 0 then solution = solution + (map["g"] * 6) - 1 - skip_amount; skip_amount = 0 else skip_amount = skip_amount + 1 end;
    if map["y"] > 0 then solution = solution + (map["y"] * 6) - 1 - skip_amount; skip_amount = 0 else skip_amount = skip_amount + 1 end;
    if map["o"] > 0 then solution = solution + (map["o"] * 6) - 1 - skip_amount; skip_amount = 0 else skip_amount = skip_amount + 1 end;

    local end_time = os.clock();
    local final_time = end_time - start_time;

    print("Second part solution!");
    print(string.format("The solution is %d", solution));
    print(string.format("The solution took %f seconds", final_time));
end

SolveFirstPart();
SolveSecondPart();