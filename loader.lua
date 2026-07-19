local HttpService = game:GetService("HttpService")

local SECRET = "SKAYZGANTENG"
local KEY = "SKAYZNIH"

local HWID = game:GetService("RbxAnalyticsService"):GetClientId()

local request = request or http_request or syn.request

local function sign(data)
    return syn.crypt.hash("sha256", data .. SECRET)
end

local payload = HttpService:JSONEncode({
    key = KEY,
    hwid = HWID,
    timestamp = DateTime.now().UnixTimestampMillis
})

local signature = sign(payload)

local res = request({
    Url = "https://YOURDOMAIN.com/validate",
    Method = "POST",
    Headers = {
        ["Content-Type"] = "application/json"
    },
    Body = HttpService:JSONEncode({
        payload = payload,
        signature = signature
    })
})

local data = HttpService:JSONDecode(res.Body)

if data.status == "valid" then
    loadstring(game:HttpGet(data.script))()
else
    game.Players.LocalPlayer:Kick("❌ "..data.status)
end
