local inv = { peripheral.find("inventory") }

if #inv == 0 then
    error("Инвентари не найдены")
end

for slot, item in pairs(inv[1].list()) do
    print(slot, item.name, item.count)
end