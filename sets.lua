function newSet()
    local set = {}
    return set
end

function contains(set, element)
    return set[element] ~= nil
end

function add(set, element)
    set[element] = true
end


function size(set)
    local count = 0
    for _ in pairs(set) do
        count = count + 1
    end
    return count
end

function intersect(set1, set2)
    local commonSet = newSet()
    for element in pairs(set1) do
        if contains(set2, element) then
            add(commonSet, element)
        end
    end
    return commonSet
end


function show(set)
    local elements = {}
    for element in pairs(set) do
        table.insert(elements, tostring(element))
    end
    if #elements > 0 then
        print(table.concat(elements, ", "))
    else
        print("{}") 
    end
end


function union(set1, set2)
    local unionSet = newSet()
    for element in pairs(set1) do
        add(unionSet, element)
    end
    for element in pairs(set2) do
        add(unionSet, element)
    end
    return unionSet
end

function difference(set1, set2)
    local differenceSet = newSet()
    for element in pairs(set1) do
        if not contains(set2, element) then
            add(differenceSet, element)
        end
    end
    return differenceSet
end


function remove(set, element)
    set[element] = nil
end