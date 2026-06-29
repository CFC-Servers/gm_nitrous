local meta = FindMetaTable( "Player" )
local entMeta = FindMetaTable( "Entity" )
local getTable = entMeta.GetTable

meta.GMN_SteamID = GMN.StoreOriginal( "Player:SteamID", meta.SteamID )

function meta:SteamID()
    local tbl = getTable( self )
    if tbl == nil then return self:GMN_SteamID() end

    local cached = tbl.GMN_SteamIDVar
    if cached then return cached end

    local id = self:GMN_SteamID()
    tbl.GMN_SteamIDVar = id

    return id
end

meta.GMN_SteamID64 = GMN.StoreOriginal( "Player:SteamID64", meta.SteamID64 )

function meta:SteamID64()
    local tbl = getTable( self )
    if tbl == nil then return self:GMN_SteamID64() end

    local cached = tbl.GMN_SteamID64Var
    if cached then return cached end

    local id = self:GMN_SteamID64()
    tbl.GMN_SteamID64Var = id

    return id
end
