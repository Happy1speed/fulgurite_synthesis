-- control.lua

script.on_init(function()
  math.randomseed(game.tick)
end)



local DAMAGE_PER_STRIKE = 1000


script.on_init(function()
  previous_energy = {}
end)


local function try_spawn_plant(surface, force, center, radius)
  local angle = math.random() * 2 * math.pi
  local pos = {
    x = center.x + math.cos(angle) * radius,
    y = center.y + math.sin(angle) * radius
  }
  if surface.can_place_entity{name = "fulgurite-plant", position = pos} then
    surface.create_entity{
      name = "fulgurite-plant",
      position = pos,
      force = force
    }
  end
end


local function spawn_fulgurite_plants(tower, count, min_radius, max_radius)
  local surface, force, center = tower.surface, tower.force, tower.position
  for i = 1, count do
    local r = math.random(min_radius, max_radius)
    try_spawn_plant(surface, force, center, r)
  end
end



script.on_event(defines.events.on_tick, function(event)
  if event.tick % 10 ~= 0 then return end

  for _, surface in pairs(game.surfaces) do
    local attractors = surface.find_entities_filtered{ name = "fulgurite-conductor-rod" }
    for _, attr in pairs(attractors) do
      local id   = attr.unit_number
      local prev = previous_energy[id] or attr.energy
      local now  = attr.energy


      if now > prev then
		spawn_fulgurite_plants(attr, math.random(2, 4), 3, 20)
		attr.damage(DAMAGE_PER_STRIKE, "neutral", "electric")
      end
      previous_energy[id] = now
    end
  end
end)


script.on_event(defines.events.on_entity_died, function(event)
  if event.entity.type == "fulgurite-conductor-rod" then
    previous_energy[event.entity.unit_number] = nil
  end
end)
script.on_event(defines.events.on_player_mined_entity, function(event)
  if event.entity.type == "fulgurite-conductor-rod" then
    previous_energy[event.entity.unit_number] = nil
  end
end)
script.on_event(defines.events.on_robot_mined_entity, function(event)
  if event.entity.type == "fulgurite-conductor-rod" then
    previous_energy[event.entity.unit_number] = nil
  end
end)