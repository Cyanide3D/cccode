local inv = { peripheral.find("inventory") }

if #inv < 2 then
    error("Нужно минимум 2 инвентаря, найдено: " .. #inv)
end

local fromName = peripheral.getName(inv[1])
local toName = peripheral.getName(inv[2])

-- Переложить до 1 шт. из 1-го слота в 1-й слот (убери последнюю 1, чтобы класть в любой свободный)
local moved = inv[1].pushItems(toName, 1, 1, 1)
print(("%s -> %s: перенесено %d шт."):format(fromName, toName, moved))