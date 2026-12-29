local inventories = {peripheral.find("inventory")}

for i, inv in ipairs(inventories) do
    local name = peripheral.getName(inv)
    local types = peripheral.getType(inv)
    print(i, name, "[" .. table.concat(types, ", ") .. "]", "слотов:", inv.size())
end