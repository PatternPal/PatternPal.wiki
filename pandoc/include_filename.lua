local function TableConcat(t1,t2)
    for i=1,#t2 do
        t1[#t1+1] = t2[i]
    end
    return t1
end

local function repeats(s,c)
    local _,n = s:gsub(c,"")
    return n
end

local name = PANDOC_STATE.input_files[1]
name = name:gsub("./", "")
name = name:gsub(".md", "")
local index = repeats(name, "_") + 1

local last_part = name
for token in string.gmatch(name, "[^_]+") do
   last_part = token
end

function Pandoc(elem)
    -- exclude Home and README
    if name == "Home" or name == "README"
    then
        return pandoc.Pandoc({})
    end

    local blocks = TableConcat({pandoc.Header(index, last_part, nil)}, elem.blocks)
    elem.blocks = blocks;
    return elem
end

function Header(elem)
    return pandoc.Header(elem.level + index, elem.content, elem.attr)
end