-- Exercise collection, planning, legal moves and a second click with native UI API fixtures.
local function rows(values)
    return function()
        local index = 0
        return function()
            index = index + 1
            return values[index]
        end
    end
end

local target = {Index=4, Hash=410, BuildingType="TEST_TARGET"}
local source = {Index=8, Hash=820, BuildingType="TEST_SOURCE"}
local portrait, writing, music = "GREATWORKOBJECT_PORTRAIT", "WRITING", "MUSIC"
local slots, contents, workTypes, locked, targetEligible
GameInfo = {
    Buildings=rows({target, source}),
    GreatWorkSlotTypes={art={GreatWorkSlotType="art"}, book={GreatWorkSlotType="book"}, music={GreatWorkSlotType="music"}},
    GreatWork_ValidSubTypes=rows({
        {GreatWorkSlotType="art", GreatWorkObjectType=portrait},
        {GreatWorkSlotType="book", GreatWorkObjectType=writing},
        {GreatWorkSlotType="music", GreatWorkObjectType=music}
    }),
    GreatWorks={}
}
for _, object in ipairs({portrait, writing, music}) do
    GameInfo.GreatWorks[object] = {GreatWorkType=object, GreatWorkObjectType=object, GreatPersonIndividualType="SameAuthor"}
end
local buildings = {
    HasBuilding=function() return true end, IsPillaged=function() return false end,
    GetNumGreatWorkSlots=function(_, id) return #slots[id] end,
    GetGreatWorkSlotType=function(_, id, index) return slots[id][index+1] end,
    GetGreatWorkInSlot=function(_, id, index) return contents[id][index+1] end,
    GetGreatWorkTypeFromIndex=function(_, id) return workTypes[id] end,
    GetTurnFromIndex=function(_, id) return locked[id] and 100 or 0 end,
    IsBuildingThemedCorrectly=function(_, id)
        if id ~= target.Index or not targetEligible then return false end
        for _, work in ipairs(contents[id]) do if work == -1 then return false end end
        return true
    end
}
local city = {GetBuildings=function() return buildings end, GetID=function() return 3 end}
local culture
local player = {GetCities=function() return {Members=function() return ipairs({city}) end} end,
                GetCulture=function() return culture end}
Players = {[7]=player}
Game = {GetLocalPlayer=function() return 0 end, GetCurrentGameTurn=function() return 100 end,
        GetGreatWorkPlayer=function() return 7 end}
GlobalParameters = {GREATWORK_ART_LOCK_TIME=10}
function include(name) dofile("mod/"..name..".lua") end
include("AutoTheme_Planner")

local function setup(targetSlots, sourceSlot, works, museum)
    slots = {[4]=targetSlots, [8]={sourceSlot}}
    contents, workTypes, locked = {[4]={}, [8]={#works}}, works, {}
    for i=1,#targetSlots do contents[4][i] = i < #targetSlots and i or -1 end
    GameInfo.Building_GreatWorks = rows(museum and {{BuildingType=target.BuildingType,
        GreatWorkSlotType="art", ThemingSameObjectType=true, ThemingUniquePerson=true}} or {})
    targetEligible = true
    culture = {IsAutoThemedEligible=function(_, hash) return hash == target.Hash end}
end

local function checkPlan(label, moves)
    local snapshot = AutoTheme.Collect(7)
    local plan = AutoTheme.Plan(snapshot)
    assert(#plan.steps == moves and #plan.targets == moves, label)
    if moves == 0 then return end
    local step = plan.steps[1]
    local from, to = snapshot.slots[step.source], snapshot.slots[step.destination]
    assert(step.other == -1 and from.building == source.Index and to.building == target.Index, label)
    assert(AutoTheme.CanSwap(from, to, snapshot), label)
    contents[from.building][from.slot+1], contents[to.building][to.slot+1] = -1, step.work
    local after = AutoTheme.Collect(7)
    assert(after.themed == 1 and #AutoTheme.Plan(after).steps == 0, label.." after fill")
end

setup({"art","art","art"}, "art", {portrait,portrait,portrait}, true)
locked[1], locked[2] = true, true
local eligibleCulture = culture
targetEligible, culture = false, {}
checkPlan("ordinary museum rejects repeated artist without expansion API", 0)
targetEligible, culture = true, eligibleCulture
locked[3] = true
checkPlan("cannot import art on cooldown", 0)
locked[3] = false
checkPlan("eligible museum fills around two immovable works by the same artist", 1)

setup({"book","book"}, "book", {writing,writing})
checkPlan("eligible two-slot wonder", 1)
setup({"book","book","art","art","music","music"}, "music", {writing,writing,portrait,portrait,music,music})
checkPlan("six mixed slots", 1)
setup({"book","music"}, "book", {writing,writing})
checkPlan("writing cannot fill a music slot", 0)
setup({"book","book"}, "book", {writing,writing})
culture = {GetAutoThemedBuilding=function() return target.Index end}
checkPlan("base game building-index ability", 1)
setup({"book","book"}, "book", {writing,writing})
targetEligible = false
culture = {GetAutoThemedBuilding=function() return -1 end, IsAutoThemedEligible=function() return false end}
checkPlan("ordinary two-slot building", 0)
print("Native auto-theme collection and planning regressions passed")
