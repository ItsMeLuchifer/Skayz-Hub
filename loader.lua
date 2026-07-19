local HttpService = game:GetService("HttpService")

local SECRET = "SKAYZGANTENG" -- HARUS SAMA DENGAN SERVER
local KEY = "SKAYZNIH"

local HWID = game:GetService("RbxAnalyticsService"):GetClientId()

-- =========================
-- SIGN FUNCTION (HMAC SHA256)
-- =========================
local function sign(data)
    return syn.crypt.hash("sha256", data .. SECRET)
end

-- =========================
-- BUILD PAYLOAD
-- =========================
local payloadTable = {
    key = KEY,
    hwid = HWID,
    timestamp = DateTime.now().UnixTimestampMillis
}

local payload = HttpService:JSONEncode(payloadTable)
local signature = sign(payload)

-- =========================
-- REQUEST
-- =========================
local response = request({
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

local data = HttpService:JSONDecode(response.Body)

-- =========================
-- RESULT
-- =========================
if data.status == "valid" then
    loadstring(game:HttpGet(data.script))()
else
    game.Players.LocalPlayer:Kick("Access denied: " .. data.status)
end
