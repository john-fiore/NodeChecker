-- Node Checker - GMOD Map AI Node Checker Tool
-- Created by John Fiore / epicjohn
-- Last Updated: 08/29/2026

-- Colors
local DEFAULT = Color(156, 241, 255, 200)
local GREEN = Color(100, 220, 100, 200)
local RED = Color(255, 84, 84, 255)
local BLUE = Color(94, 160, 236, 200)
local YELLOW = Color( 255, 241, 122, 200 )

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
    -- print(ply:Nick() .. " checking map for AI nodes.")
    MsgC(BLUE, "[Node Checker] ", YELLOW, ply:Nick(), DEFAULT, " checking map for AI nodes...\n")
    
    local endmsg
    if ai.GetNodeCount() == 1 then
        endmsg = "node"
    else
        endmsg = "nodes"
    end
    
    if checkNodes() then
        MsgC(BLUE, "[Node Checker] ", GREEN, "This map has AI nodes!\n")
        MsgC(BLUE, "[Node Checker] ", DEFAULT, "It has ", YELLOW, ai.GetNodeCount(), " ", DEFAULT, endmsg, ".\n")
    else
        MsgC(BLUE, "[Node Checker] ", RED, "This map does not have AI nodes.\n")
    end
end)
