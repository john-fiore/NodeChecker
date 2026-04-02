-- NodeChecker - GMOD Map AI Node Checker Tool
-- Created by John Fiore / epicjohn
-- Last Updated: 04/02/2026

-- Colors
local DEFAULT = Color(156, 241, 255, 200)
local GREEN = Color(100, 220, 100, 200)
local RED = Color(255, 84, 84, 255)
local BLUE = Color(25, 132, 255, 200)

-- Everything else lmao
hook.Add("Initialize", "MapInit", function() 
    MsgC(BLUE, "[Node Checker]",  DEFAULT, " Initialized.\n")
end)

local function checkNodes()
    if ai.GetNodeCount() > 0 then
        return true
    else
        return false
    end
end

concommand.Add("check_nodes", function(ply)
    print(ply:Nick() .. " checking map for AI nodes.")

    if checkNodes() then
        MsgC(GREEN, "This map has AI nodes!\n")
    else
        MsgC(RED, "This map does not have AI nodes.\n")
    end
end)