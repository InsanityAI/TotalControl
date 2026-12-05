if Debug then Debug.beginFile "TotalControl/Warcraft3/Override/Location" end
OnInit.module("TotalControl/Warcraft3/Override/Location", function(require)
    ---@diagnostic disable-next-line: duplicate-doc-alias
    ---@alias location {x: number, y: number}

    ---@param x number
    ---@param y number
    ---@return location
    function Location(x, y)
        return { x = x, y = y }
    end

    ---@param whichLocation location
    function RemoveLocation(whichLocation)
        whichLocation.x = nil
        whichLocation.y = nil
    end

    ---@param whichLocation location
    ---@param newX number
    ---@param newY number
    function MoveLocation(whichLocation, newX, newY)
        whichLocation.x = newX
        whichLocation.y = newY
    end

    ---@param whichLocation location
    ---@return number
    function GetLocationX(whichLocation)
        return whichLocation.x
    end

    ---@param whichLocation location
    ---@return number
    function GetLocationY(whichLocation)
        return whichLocation.y
    end

    -- TODO: Terrain API
    --  This function is asynchronous. The values it returns are not guaranteed synchronous between each player.
    --   If you attempt to use it in a synchronous manner, it may cause a desync.
    ---@param whichLocation location
    ---@return number
    function GetLocationZ(whichLocation) end -- (native)
end)
if Debug then Debug.endFile() end
