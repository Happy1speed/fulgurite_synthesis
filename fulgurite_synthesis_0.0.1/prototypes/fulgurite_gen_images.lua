require ("util")


local function fulgurite_rod_picture(repeat_count)
  return
  {
    layers =
    {
      util.sprite_load("__fulgurite_synthesis__/graphics/entity/fulgurite_conductor_rod",
      {
        priority = "high",
        scale = 0.5,
        repeat_count = repeat_count,
      }),
      util.sprite_load("__fulgurite_synthesis__/graphics/entity/fulgurite_conductor_rod_shadow",
      {
        priority = "high",
        draw_as_shadow = true,
        scale = 0.5,
        repeat_count = repeat_count
      })
    }
  }
end

local function fulgurite_rod_charge()
  return
  {
    layers =
    {
      util.sprite_load("__fulgurite_synthesis__/graphics/entity/fulgurite_conductor_rod_charge",
      {
        priority = "high",
        blend_mode = "additive",
        scale = 0.5,
        frame_count = 24,
        draw_as_glow = true,
      })
    }
  }
end

local function fulgurite_rod_discharge()
  return
  {
    layers =
    {
      util.sprite_load("__fulgurite_synthesis__/graphics/entity/fulgurite_conductor_rod_discharge",
      {
        priority = "high",
        blend_mode = "additive",
        scale = 0.5,
        frame_count = 24,
        draw_as_glow = true,
      })
    }
  }
end

return
{
  picture = fulgurite_rod_picture(),
  charge_animation = fulgurite_rod_charge(),
  charge_animation_is_looped = false,
  charge_cooldown = 30,
  discharge_animation = fulgurite_rod_discharge(),
  discharge_cooldown = 60
}