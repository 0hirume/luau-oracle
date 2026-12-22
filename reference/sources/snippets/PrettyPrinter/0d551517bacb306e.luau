
try
    local data = load()
    result = process(data)
catch err then
    print(err)
end
