local inv = {peripheral.find("inventory")}

for i, s in ipairs(inv) do
    print(table.concat(peripheral.getMethods(peripheral.getName(s), ", "), ", "))
end