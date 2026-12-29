local USER = "Cyanide3D"
local REPO = "cccode"
local BRANCH = "main"

-- Список файлов относительно корня репозитория
local FILES = {
    "test.lua",
}

-- Если репозиторий приватный, раскомментируй и вставь GitHub Personal Access Token:
-- local TOKEN = "github_pat_..."

local baseUrl = ("https://raw.githubusercontent.com/%s/%s/%s/"):format(USER, REPO, BRANCH)
local headers = TOKEN and { Authorization = "Bearer " .. TOKEN } or nil

for _, path in ipairs(FILES) do
    -- ?t=... заставляет GitHub CDN отдать свежий файл, а не кэш
    local url = baseUrl .. path .. "?t=" .. os.epoch("utc")
    local res, err = http.get(url, headers)

    if not res then
        printError("Ошибка " .. path .. ": " .. tostring(err))
    else
        local dir = fs.getDir(path)
        if dir ~= "" then fs.makeDir(dir) end

        local f = fs.open(path, "w")
        f.write(res.readAll())
        f.close()
        res.close()
        print("OK: " .. path)
    end
end