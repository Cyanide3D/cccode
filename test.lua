local inv = { peripheral.find("inventory") }

if #inv == 0 then
    error("Инвентари не найдены")
end

inv[1].pushItems(peripheral.getName(inv[2]), 1, 1, 1)