local inv = {peripheral.find("inventory")}

for index, i in ipairs(inv[0].list()) do
    print (i)
end