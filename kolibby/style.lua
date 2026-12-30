-- Copyright (C) 2026 KOLibby contributors
-- SPDX-License-Identifier: AGPL-3.0-only
-- Colours for the screens KOLibby draws itself, following SimpleUI's monochrome look: text is black,
-- and gray is kept for rules, frames and placeholders. When SimpleUI is loaded its own tokens are read
-- through package.loaded, so the two stay in step; otherwise the same values are used here.
-- Colours are looked up on every call, never cached at load time.
local BB=require('ffi/blitbuffer')
local M={}
local BUILDERS={
    text_primary=function() return BB.COLOR_BLACK end,
    text_dim=function() return BB.gray(0.45) end,
    surface=function() return BB.COLOR_WHITE end,
    gray=function() return BB.gray(0.72) end,
    gray_strong=function() return BB.gray(0.85) end,
}
local function simpleui()
    local sui=package.loaded['features/sui_style']
    if type(sui)=='table' and type(sui.COLOR)=='table' then return sui end
end
-- Test with `not`, never `== nil`: a colour is a cdata, and comparing one with nil calls its __eq
-- metamethod, which fails on nil and crashed KOReader in the zlibrary plugin.
function M.color(name)
    local sui=simpleui()
    local c=sui and sui.COLOR[name]
    if not c and BUILDERS[name] then c=BUILDERS[name]() end
    return c
end
return M
