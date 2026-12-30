if not mods["planetaris-arig"] then return end

-- Arig's glass conversion recipes lack auto_recycle = false, so the recycler reverses them and gives free stone
for _, glassName in pairs({"igrys-glass", "planetaris-glass-panel"}) do
    local recyclingRecipe = data.raw["recipe"][glassName.."-recycling"]
    if recyclingRecipe then
        recyclingRecipe.ingredients = {{type="item", name=glassName, amount=1, ignored_by_stats=1}}
        recyclingRecipe.results = {{type="item", name=glassName, amount=1, independent_probability=0.25, ignored_by_stats=1}}
    end
end
