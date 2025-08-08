local tower = data.raw["agricultural-tower"]["agricultural-tower"]

tower.surface_conditions =
    {
      {
        property = "pressure",
        min = 800,
        max = 2000
      }
    }
	
local fulgora = data.raw["planet"]["fulgora"]
local lp = fulgora.lightning_properties


lp.priority_rules = lp.priority_rules or {}


table.insert(lp.priority_rules, {
  type = "id",
  string = "fulgurite-conductor-rod",
  priority_bonus = 11000
})
	