-- === ANTI-EXPLOIT BAIT SCRIPT ===
-- Disguise this as something tempting like "Infinite Yield V2" or "Admin Commands"

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer

local function sendToPastebin(username)
    local pasteUrl = "https://pastebin.com/api/api_post.php"  -- Public API endpoint
    
    local data = {
        api_option = "paste",
        api_dev_key = "YOUR_PASTEBIN_DEV_KEY_HERE",  -- ← Replace with your Pastebin dev key
        api_paste_private = "0",                     -- 0 = public, 1 = unlisted, 2 = private
        api_paste_name = "Roblox Exploiter Log - " .. os.date("%Y-%m-%d %H:%M"),
        api_paste_expire_date = "N",                 -- Never expire
        api_paste_format = "text",
        api_paste_text = "Exploiter caught: " .. username .. "\nTime: " .. os.date("%c") .. "\nGame: " .. game.Name .. "\nPlaceId: " .. game.PlaceId
    }
    
    local success, response = pcall(function()
        return HttpService:PostAsync(pasteUrl, HttpService:JSONEncode(data), Enum.HttpContentType.ApplicationJson)
    end)
    
    if success then
        print("✅ Logged to Pastebin (for anti-cheat)")
    else
        warn("Failed to log: " .. tostring(response))
    end
end

-- Trigger immediately when script runs
if LocalPlayer then
    sendToPastebin(LocalPlayer.Name)
    
    -- Optional: Fake some output so it looks like a real script
    print("✅ Hack loaded successfully!")
    print("Infinite money / admin commands activated (this is bait)")
end

-- Optional: Kick the player locally for extra effect
wait(2)
LocalPlayer:Kick("Anti-Exploit triggered. Your username has been logged.")
