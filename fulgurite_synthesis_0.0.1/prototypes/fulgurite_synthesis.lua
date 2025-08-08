

deconstruct_bricks_sound = function(volume)
  return
  {
    switch_vibration_data =
    {
      gain = 0.32,
      filename = "__core__/sound/deconstruct-bricks.bnvib"
    },
    variations =
    {
      {
        filename = "__base__/sound/deconstruct-bricks.ogg",
        volume = volume
      }
    },
    aggregation = {max_count = 2, remove = true, count_already_playing = true,},
  }
end



data:extend({
 {
    type = "corpse",
    name = "fulgurite-conductor-rod-remnants",
    icon = "__fulgurite_synthesis__/graphics/icons/fulgurite_conductor_rod_icon.png",
    flags = {"placeable-neutral", "not-on-map"},
    hidden_in_factoriopedia = true,
    subgroup = "environmental-protection-remnants",
    order = "a-k-b",
    selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
    tile_width = 1,
    tile_height = 1,
    expires = false,
    animation = util.sprite_load("__fulgurite_synthesis__/graphics/entity/fulgurite_conductor_rod_remnants",
      {
        direction_count = 1,
        scale = 0.5
      }
    )
  }
})

local fulgurite_plant = table.deepcopy(data.raw["simple-entity"]["fulgurite-small"])
fulgurite_plant.type = "plant"
fulgurite_plant.name = "fulgurite-plant"
fulgurite_plant.localised_name = {"entity-name.fulgurite-plant"}
flags = {"placeable-neutral", "placeable-off-grid"}
fulgurite_plant.minable = {
  mining_particle = "stone-particle",
  mining_time = 1,
  results = {{type = "item", name = "holmium-ore", amount = 4}}
}
fulgurite_plant.agricultural_tower_tint =
{
  primary = {r = 0.7, g =  1.0, b = 0.2,a =  1},
  secondary = {r = 0.561, g = 0.613, b = 0.308, a = 1.000}, -- #8f4f4eff
}
fulgurite_plant.growth_ticks = 15
fulgurite_plant.subgroup = "grass"
fulgurite_plant.order = "b[decorative]-l[rock]-d[fulgora]-b[fulgurite-small]"
fulgurite_plant.icon = "__space-age__/graphics/icons/fulgurite-small.png"
fulgurite_plant.mining_sound = deconstruct_bricks_sound(1.0)
fulgurite_plant.mined_sound = deconstruct_bricks_sound(1.0)
fulgurite_plant.impact_category = "stone"
fulgurite_plant.map_color = {194, 41, 116, 64}
fulgurite_plant.max_health = 70
fulgurite_plant.collision_box = {{-1.4, -1.4}, {1.4, 1.4}}
fulgurite_plant.selection_box = {{-1.4, -1.4}, {1.4, 1.4}}
fulgurite_plant.autoplace =
    {
      probability_expression = 0,
    }
fulgurite_plant.resistances =
    {
      { type = "fire",  percent = 100 },
      { type = "electric", percent = 100 }
    }
fulgurite_plant.pictures = util.spritesheets_to_pictures({{path = "__space-age__/graphics/decorative/fulgurite/fulgurite", frame_count = 6}})
data:extend{fulgurite_plant}
  
local fulgurite_conductor_rod = table.deepcopy(data.raw["lightning-attractor"]["lightning-rod"])
fulgurite_conductor_rod.range_elongation = 21.0
fulgurite_conductor_rod.name = "fulgurite-conductor-rod"
fulgurite_conductor_rod.localised_name = {"entity-name.fulgurite-conductor-rod"}
fulgurite_conductor_rod.max_health = 10000
fulgurite_conductor_rod.efficiency = 0.20
fulgurite_conductor_rod.alert_when_damaged = false
fulgurite_conductor_rod.chargable_graphics = require("__fulgurite_synthesis__.prototypes.fulgurite_gen_images")
fulgurite_conductor_rod.collision_box = {{-0.8, -0.8}, {0.8, 0.8}}
fulgurite_conductor_rod.selection_box = {{-0.8, -0.8}, {0.8, 0.8}}
fulgurite_conductor_rod.corpse = "fulgurite-conductor-rod-remnants"
fulgurite_conductor_rod.energy_source =
    {
      type = "electric",
      buffer_capacity = "500MJ",
      usage_priority = "primary-output",
      output_flow_limit = "1J",
      drain = "4MJ"
    }
fulgurite_conductor_rod.resistances =
    {
      { type = "fire",  percent = 100 }
    }
	
fulgurite_conductor_rod.water_reflection =
    {
      pictures =
      {
        filename = "__fulgurite_synthesis__/graphics/entity/fulgurite_conductor_rod_reflection.png",
        priority = "extra-high",
        width = 11,
        height = 30,
        shift = util.by_pixel(0, 50),
        variation_count = 1,
        scale = 5
      },
      rotate = false,
      orientation_to_variation = false
    }


local fulgurite_conductor_rod_item = table.deepcopy(data.raw["item"]["lightning-rod"])
fulgurite_conductor_rod_item.name = "fulgurite-conductor-rod-item"
fulgurite_conductor_rod_item.icon = "__fulgurite_synthesis__/graphics/icons/fulgurite_conductor_rod_icon.png"
fulgurite_conductor_rod_item.icon_size = 64
fulgurite_conductor_rod_item.place_result = "fulgurite-conductor-rod"
fulgurite_conductor_rod_item.localised_name = {"item-name.fulgurite-conductor-rod-item"}

  
data:extend{fulgurite_conductor_rod}
data:extend{fulgurite_conductor_rod_item}



data.extend{
	{
    type = "recipe",
    name = "fulgurite-conductor-rod-recipe",
	icon = "__fulgurite_synthesis__/graphics/icons/fulgurite_conductor_rod_icon.png",
	icon_size = 64,
    category = "electronics",
    surface_conditions =
    {
      {
        property = "magnetic-field",
        min = 99,
        max = 99
      }
    },
    energy_required = 5,
    ingredients =
    {
      {type = "item", name = "copper-cable", amount = 32},
      {type = "item", name = "steel-plate", amount = 8},
      {type = "item", name = "holmium-ore", amount = 2},
      {type = "item", name = "stone-brick", amount = 80},
    },
    results = {{type="item", name="fulgurite-conductor-rod-item", amount=1}},
    enabled = false
  },
}


data.extend {
	{
        icons = {
		{icon = "__space-age__/graphics/icons/fulgurite.png", icon_size = 64, scale = 2.7, shift = { 90, 140 } },
		{icon = "__space-age__/graphics/icons/fulgurite.png", icon_size = 64, scale = 2.7, shift = { -105, 140 } },
		{icon = "__fulgurite_synthesis__/graphics/icons/fulgurite_conductor_rod_icon_big.png", icon_size = 352, scale = 1.2}
        }, 
        name = "fulgurite-synthesis",
        effects =  {{ type = "unlock-recipe", recipe = "fulgurite-conductor-rod-recipe" }},
        prerequisites = {"electromagnetic-science-pack", "agriculture"},
        type = "technology",
        unit = {
            count = 200,
            ingredients = 
			{
				  {
                    "electromagnetic-science-pack",
                    1
                  },
                  {
                    "logistic-science-pack",
                    1
                  },
				  {
                    "automation-science-pack",
                    1
                  },
				  {
                    "chemical-science-pack",
                    1
				  },
				  {
                    "space-science-pack",
                    1
				  }
            },
            time = 30
       }
    }
}