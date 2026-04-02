nether.register_portal("upper_nether_portal", {
   shape               = nether.PortalShape_Traditional,
   frame_node_name     = "upper_nether:blood_stem_empty", -- Change this to any block that you'd like
   wormhole_node_color = 7, -- 1 black, 2 dark blue, 3 green, 4 light blue, 5 red, 6 yellow, 7 white.
   particle_texture    = {
      name      = "nether_particle_anim1.png", -- 1 small snowflakes, 2 popping bubbles, 3 electrical, 4 big snowflakes, 5 squares
      animation = {
         type = "vertical_frames",
         aspect_w = 7,
         aspect_h = 7,
         length = 1,
      },
      scale = 1.5
   },
   title = ("Upper Nether Portal"),
   book_of_portals_pagetext = ([[A standard 4x5 portal built out of Empty(extracted) Blood Stems.]]),

   is_within_realm = function(pos) -- return true if the position is inside of the realm
      return pos.y < -4650 and pos.y > -5030
   end,

   find_realm_anchorPos = function(surface_anchorPos, player_name)
      -- TODO: Once paramat finishes adjusting the floatlands, implement a surface algorithm that finds land
      local destination_pos = {x = surface_anchorPos.x ,y = -5021, z = surface_anchorPos.z}

      -- a y_factor of 0 makes the search ignore the altitude of the portals (as long as they're in the Floatlands)
      local existing_portal_location, existing_portal_orientation = nether.find_nearest_working_portal("upper_nether_portal", destination_pos, 10, 0)
      if existing_portal_location ~= nil then
         return existing_portal_location, existing_portal_orientation
      else
         return destination_pos
      end
   end
})

nether.register_portal("cloudlands_portal", {
   shape               = nether.PortalShape_Traditional,
   frame_node_name     = "upper_nether:netherrack_blue", -- Change this to any block that you'd like
   wormhole_node_color = 2, -- 1 black, 2 dark blue, 3 green, 4 light blue, 5 red, 6 yellow, 7 white.
   particle_texture    = {
      name      = "nether_particle_anim2.png", -- 1 small snowflakes, 2 popping bubbles, 3 electrical, 4 big snowflakes, 5 squares
      animation = {
         type = "vertical_frames",
         aspect_w = 7,
         aspect_h = 7,
         length = 1,
      },
      scale = 1.5
   },
   title = ("Cloudlands Portal"),
   book_of_portals_pagetext = ([[A standard 4x5 portal built out of blue netherack. It's best to build this in the Floatlands. If you build it on the ground, The destination portal might be floating in the air.]]),

   is_within_realm = function(pos) -- return true if the position is inside of the realm
      return pos.y < 200 and pos.y > 240
   end,

   find_realm_anchorPos = function(surface_anchorPos, player_name)
      -- TODO: Once paramat finishes adjusting the floatlands, implement a surface algorithm that finds land
      local destination_pos = {x = surface_anchorPos.x ,y = 230, z = surface_anchorPos.z}

      -- a y_factor of 0 makes the search ignore the altitude of the portals (as long as they're in the Floatlands)
      local existing_portal_location, existing_portal_orientation = nether.find_nearest_working_portal("cloudlands_portal", destination_pos, 10, 0)
      if existing_portal_location ~= nil then
         return existing_portal_location, existing_portal_orientation
      else
         return destination_pos
      end
   end
})

nether.register_portal("my_floatlands_portal", {  -- NOTE: the game already has a floatlands portal. so once I'm familiar with it this one should probably be deleted.
   shape               = nether.PortalShape_Traditional,
   frame_node_name     = "upper_nether:blood_stem", -- Change this to any block that you'd like
   wormhole_node_color = 5, -- 1 black, 2 dark blue, 3 green, 4 light blue, 5 red, 6 yellow, 7 white.
   particle_texture    = {
      name      = "nether_particle_anim3.png", -- 1 small snowflakes, 2 popping bubbles, 3 electrical, 4 big snowflakes, 5 squares
      animation = {
         type = "vertical_frames",
         aspect_w = 7,
         aspect_h = 7,
         length = 1,
      },
      scale = 1.5
   },
   title = ("Floatlands Portal"),
   book_of_portals_pagetext = ([[A standard 4x5 portal built out of blood stem. It's best to build this in the cloudlands. If you build it on the ground, The destination portal might be floating in the air.]]),

   is_within_realm = function(pos) -- return true if the position is inside of the realm
      return pos.y < 1200 and pos.y > 4000
   end,

   find_realm_anchorPos = function(surface_anchorPos, player_name)
      -- TODO: Once paramat finishes adjusting the floatlands, implement a surface algorithm that finds land
      local destination_pos = {x = surface_anchorPos.x ,y = 3000, z = surface_anchorPos.z}

      -- a y_factor of 0 makes the search ignore the altitude of the portals (as long as they're in the Floatlands)
      local existing_portal_location, existing_portal_orientation = nether.find_nearest_working_portal("floatlands_portal", destination_pos, 10, 0)
      if existing_portal_location ~= nil then
         return existing_portal_location, existing_portal_orientation
      else
         return destination_pos
      end
   end
})

nether.register_portal("gray_astroids_portal", {  
   shape               = nether.PortalShape_Traditional,
   frame_node_name     = "upper_nether:forest_wood", -- Change this to any block that you'd like
   wormhole_node_color = 4, -- 1 black, 2 dark blue, 3 green, 4 light blue, 5 red, 6 yellow, 7 white.
   particle_texture    = {
      name      = "nether_particle_anim4.png", -- 1 small snowflakes, 2 popping bubbles, 3 electrical, 4 big snowflakes, 5 squares
      animation = {
         type = "vertical_frames",
         aspect_w = 7,
         aspect_h = 7,
         length = 1,
      },
      scale = 1.5
   },
   title = ("Gray Astroids Portal"),
   book_of_portals_pagetext = ([[A standard 4x5 portal built out of Upper Nether forest wood. It's best to build this in the astroids. If you build it on the ground, The destination portal might be floating in the air.]]),

   is_within_realm = function(pos) -- return true if the position is inside of the realm
      return pos.y < 5000 and pos.y > 5999
   end,

   find_realm_anchorPos = function(surface_anchorPos, player_name)
      -- TODO: Once paramat finishes adjusting the floatlands, implement a surface algorithm that finds land
      local destination_pos = {x = surface_anchorPos.x ,y = 5800, z = surface_anchorPos.z}

      -- a y_factor of 0 makes the search ignore the altitude of the portals (as long as they're in the Floatlands)
      local existing_portal_location, existing_portal_orientation = nether.find_nearest_working_portal("gray_astroids_portal", destination_pos, 10, 0)
      if existing_portal_location ~= nil then
         return existing_portal_location, existing_portal_orientation
      else
         return destination_pos
      end
   end
})

nether.register_portal("red_sky_portal", {  
   shape               = nether.PortalShape_Traditional,
   frame_node_name     = "upper_nether:netherrack_soil", -- Change this to any block that you'd like
   wormhole_node_color = 5, -- 1 black, 2 dark blue, 3 green, 4 light blue, 5 red, 6 yellow, 7 white.
   particle_texture    = {
      name      = "nether_particle_anim1.png", -- 1 small snowflakes, 2 popping bubbles, 3 electrical, 4 big snowflakes, 5 squares
      animation = {
         type = "vertical_frames",
         aspect_w = 7,
         aspect_h = 7,
         length = 1,
      },
      scale = 1.5
   },
   title = ("Gray Astroids Portal"),
   book_of_portals_pagetext = ([[A standard 4x5 portal built out of Upper Netherrack dirt. It's best to build this in the astroids. If you build it on the ground, The destination portal might be floating in the air.]]),

   is_within_realm = function(pos) -- return true if the position is inside of the realm
      return pos.y < 6000 and pos.y > 6999
   end,

   find_realm_anchorPos = function(surface_anchorPos, player_name)
      -- TODO: Once paramat finishes adjusting the floatlands, implement a surface algorithm that finds land
      local destination_pos = {x = surface_anchorPos.x ,y = 6800, z = surface_anchorPos.z}

      -- a y_factor of 0 makes the search ignore the altitude of the portals (as long as they're in the Floatlands)
      local existing_portal_location, existing_portal_orientation = nether.find_nearest_working_portal("red_sky_portal", destination_pos, 10, 0)
      if existing_portal_location ~= nil then
         return existing_portal_location, existing_portal_orientation
      else
         return destination_pos
      end
   end
})

nether.register_portal("caverealms_portal", {  
   shape               = nether.PortalShape_Traditional,
   frame_node_name     = "upper_nether:wood_cooked", -- Change this to any block that you'd like
   wormhole_node_color = 1, -- 1 black, 2 dark blue, 3 green, 4 light blue, 5 red, 6 yellow, 7 white.
   particle_texture    = {
      name      = "nether_particle_anim2.png", -- 1 small snowflakes, 2 popping bubbles, 3 electrical, 4 big snowflakes, 5 squares
      animation = {
         type = "vertical_frames",
         aspect_w = 7,
         aspect_h = 7,
         length = 1,
      },
      scale = 1.5
   },
   title = ("Caverealms Fortress Portal"),
   book_of_portals_pagetext = ([[A standard 4x5 portal built out of Upper Netherrack trunk. It's best to build this in the astroids. If you build it on the ground, The destination portal might be floating in the air.]]),

   is_within_realm = function(pos) -- return true if the position is inside of the realm
      return pos.y < -4000 and pos.y > -5000
   end,

   find_realm_anchorPos = function(surface_anchorPos, player_name)
      -- TODO: Once paramat finishes adjusting the floatlands, implement a surface algorithm that finds land
      local destination_pos = {x = surface_anchorPos.x ,y = -4500, z = surface_anchorPos.z}

      -- a y_factor of 0 makes the search ignore the altitude of the portals (as long as they're in the Floatlands)
      local existing_portal_location, existing_portal_orientation = nether.find_nearest_working_portal("caverealms_portal", destination_pos, 10, 0)
      if existing_portal_location ~= nil then
         return existing_portal_location, existing_portal_orientation
      else
         return destination_pos
      end
   end
})

nether.register_portal("dc_first_layer_portal", {  
   shape               = nether.PortalShape_Traditional,
   frame_node_name     = "upper_nether:tree", -- Change this to any block that you'd like
   wormhole_node_color = 3, -- 1 black, 2 dark blue, 3 green, 4 light blue, 5 red, 6 yellow, 7 white.
   particle_texture    = {
      name      = "nether_particle_anim3.png", -- 1 small snowflakes, 2 popping bubbles, 3 electrical, 4 big snowflakes, 5 squares
      animation = {
         type = "vertical_frames",
         aspect_w = 7,
         aspect_h = 7,
         length = 1,
      },
      scale = 1.5
   },
   title = ("Dwarven Caverns first layer Portal"),
   book_of_portals_pagetext = ([[A standard 4x5 portal built out of Upper Netherrack trunk.]]),

   is_within_realm = function(pos) -- return true if the position is inside of the realm
      return pos.y < -200 and pos.y > -800
   end,

   find_realm_anchorPos = function(surface_anchorPos, player_name)
      -- TODO: Once paramat finishes adjusting the floatlands, implement a surface algorithm that finds land
      local destination_pos = {x = surface_anchorPos.x ,y = -400, z = surface_anchorPos.z}

      -- a y_factor of 0 makes the search ignore the altitude of the portals (as long as they're in the Floatlands)
      local existing_portal_location, existing_portal_orientation = nether.find_nearest_working_portal("dc_first_layer_portal", destination_pos, 10, 0)
      if existing_portal_location ~= nil then
         return existing_portal_location, existing_portal_orientation
      else
         return destination_pos
      end
   end
})

nether.register_portal("dc_second_layer_portal", {  
   shape               = nether.PortalShape_Traditional,
   frame_node_name     = "glow:stone", -- Change this to any block that you'd like
   wormhole_node_color = 6, -- 1 black, 2 dark blue, 3 green, 4 light blue, 5 red, 6 yellow, 7 white.
   particle_texture    = {
      name      = "nether_particle_anim2.png", -- 1 small snowflakes, 2 popping bubbles, 3 electrical, 4 big snowflakes, 5 squares
      animation = {
         type = "vertical_frames",
         aspect_w = 7,
         aspect_h = 7,
         length = 1,
      },
      scale = 1.5
   },
   title = ("Dwarven Caverns second layer Portal"),
   book_of_portals_pagetext = ([[A standard 4x5 portal built out of glow stones from the Upper Nether.]]),

   is_within_realm = function(pos) -- return true if the position is inside of the realm
      return pos.y < -800 and pos.y > -1400
   end,

   find_realm_anchorPos = function(surface_anchorPos, player_name)
      -- TODO: Once paramat finishes adjusting the floatlands, implement a surface algorithm that finds land
      local destination_pos = {x = surface_anchorPos.x ,y = -1000, z = surface_anchorPos.z}

      -- a y_factor of 0 makes the search ignore the altitude of the portals (as long as they're in the Floatlands)
      local existing_portal_location, existing_portal_orientation = nether.find_nearest_working_portal("dc_second_layer_portal", destination_pos, 10, 0)
      if existing_portal_location ~= nil then
         return existing_portal_location, existing_portal_orientation
      else
         return destination_pos
      end
   end
})

nether.register_portal("dc_third_layer_portal", {  
   shape               = nether.PortalShape_Traditional,
   frame_node_name     = "upper_nether:wood", -- Change this to any block that you'd like
   wormhole_node_color = 7, -- 1 black, 2 dark blue, 3 green, 4 light blue, 5 red, 6 yellow, 7 white.
   particle_texture    = {
      name      = "nether_particle_anim3.png", -- 1 small snowflakes, 2 popping bubbles, 3 electrical, 4 big snowflakes, 5 squares
      animation = {
         type = "vertical_frames",
         aspect_w = 7,
         aspect_h = 7,
         length = 1,
      },
      scale = 1.5
   },
   title = ("Dwarven Caverns third layer Portal"),
   book_of_portals_pagetext = ([[A standard 4x5 portal built out of Nether Blood Wood.]]),

   is_within_realm = function(pos) -- return true if the position is inside of the realm
      return pos.y < -1400 and pos.y > -2000
   end,

   find_realm_anchorPos = function(surface_anchorPos, player_name)
      -- TODO: Once paramat finishes adjusting the floatlands, implement a surface algorithm that finds land
      local destination_pos = {x = surface_anchorPos.x ,y = -1600, z = surface_anchorPos.z}

      -- a y_factor of 0 makes the search ignore the altitude of the portals (as long as they're in the Floatlands)
      local existing_portal_location, existing_portal_orientation = nether.find_nearest_working_portal("dc_third_layer_portal", destination_pos, 10, 0)
      if existing_portal_location ~= nil then
         return existing_portal_location, existing_portal_orientation
      else
         return destination_pos
      end
   end
})

nether.register_portal("dc_fourth_layer_portal", {  
   shape               = nether.PortalShape_Traditional,
   frame_node_name     = "upper_nether:white", -- Change this to any block that you'd like
   wormhole_node_color = 7, -- 1 black, 2 dark blue, 3 green, 4 light blue, 5 red, 6 yellow, 7 white.
   particle_texture    = {
      name      = "nether_particle_anim4.png", -- 1 small snowflakes, 2 popping bubbles, 3 electrical, 4 big snowflakes, 5 squares
      animation = {
         type = "vertical_frames",
         aspect_w = 7,
         aspect_h = 7,
         length = 1,
      },
      scale = 1.5
   },
   title = ("Dwarven Caverns fourth layer Portal - the sunless sea"),
   book_of_portals_pagetext = ([[A standard 4x5 portal built out of Siwtonic.]]),

   is_within_realm = function(pos) -- return true if the position is inside of the realm
      return pos.y < -2000 and pos.y > -2400
   end,

   find_realm_anchorPos = function(surface_anchorPos, player_name)
      -- TODO: Once paramat finishes adjusting the floatlands, implement a surface algorithm that finds land
      local destination_pos = {x = surface_anchorPos.x ,y = -2200, z = surface_anchorPos.z}

      -- a y_factor of 0 makes the search ignore the altitude of the portals (as long as they're in the Floatlands)
      local existing_portal_location, existing_portal_orientation = nether.find_nearest_working_portal("dc_fourth_layer_portal", destination_pos, 10, 0)
      if existing_portal_location ~= nil then
         return existing_portal_location, existing_portal_orientation
      else
         return destination_pos
      end
   end
})

nether.register_portal("dc_fifth_layer_portal", {  
   shape               = nether.PortalShape_Traditional,
   frame_node_name     = "nether:geode", -- Change this to any block that you'd like
   wormhole_node_color = 5, -- 1 black, 2 dark blue, 3 green, 4 light blue, 5 red, 6 yellow, 7 white.
   particle_texture    = {
      name      = "nether_particle_anim2.png", -- 1 small snowflakes, 2 popping bubbles, 3 electrical, 4 big snowflakes, 5 squares
      animation = {
         type = "vertical_frames",
         aspect_w = 7,
         aspect_h = 7,
         length = 1,
      },
      scale = 1.5
   },
   title = ("Dwarven Caverns fifth layer Portal - the lakes of oil"),
   book_of_portals_pagetext = ([[A standard 4x5 portal built out of nether beryl.]]),

   is_within_realm = function(pos) -- return true if the position is inside of the realm
      return pos.y < -2400 and pos.y > -2800
   end,

   find_realm_anchorPos = function(surface_anchorPos, player_name)
      -- TODO: Once paramat finishes adjusting the floatlands, implement a surface algorithm that finds land
      local destination_pos = {x = surface_anchorPos.x ,y = -2600, z = surface_anchorPos.z}

      -- a y_factor of 0 makes the search ignore the altitude of the portals (as long as they're in the Floatlands)
      local existing_portal_location, existing_portal_orientation = nether.find_nearest_working_portal("dc_fifth_layer_portal", destination_pos, 10, 0)
      if existing_portal_location ~= nil then
         return existing_portal_location, existing_portal_orientation
      else
         return destination_pos
      end
   end
})

nether.register_portal("dc_sixth_layer_portal", {  
   shape               = nether.PortalShape_Traditional,
   frame_node_name     = "xpanes:nether_crystal_pane_flat", -- Change this to any block that you'd like
   wormhole_node_color = 5, -- 1 black, 2 dark blue, 3 green, 4 light blue, 5 red, 6 yellow, 7 white.
   particle_texture    = {
      name      = "nether_particle_anim4.png", -- 1 small snowflakes, 2 popping bubbles, 3 electrical, 4 big snowflakes, 5 squares
      animation = {
         type = "vertical_frames",
         aspect_w = 7,
         aspect_h = 7,
         length = 1,
      },
      scale = 1.5
   },
   title = ("Dwarven Caverns sixth layer Portal - the magma sea"),
   book_of_portals_pagetext = ([[A standard 4x5 portal built out of nether crystal panes.]]),

   is_within_realm = function(pos) -- return true if the position is inside of the realm
      return pos.y < -2800 and pos.y > -3100
   end,

   find_realm_anchorPos = function(surface_anchorPos, player_name)
      -- TODO: Once paramat finishes adjusting the floatlands, implement a surface algorithm that finds land
      local destination_pos = {x = surface_anchorPos.x ,y = -2900, z = surface_anchorPos.z}

      -- a y_factor of 0 makes the search ignore the altitude of the portals (as long as they're in the Floatlands)
      local existing_portal_location, existing_portal_orientation = nether.find_nearest_working_portal("dc_sixth_layer_portal", destination_pos, 10, 0)
      if existing_portal_location ~= nil then
         return existing_portal_location, existing_portal_orientation
      else
         return destination_pos
      end
   end
})

nether.register_portal("dc_seventh_layer_portal", {  
   shape               = nether.PortalShape_Traditional,
   frame_node_name     = "nether:glowstone", -- Change this to any block that you'd like
   wormhole_node_color = 6, -- 1 black, 2 dark blue, 3 green, 4 light blue, 5 red, 6 yellow, 7 white.
   particle_texture    = {
      name      = "nether_particle_anim3.png", -- 1 small snowflakes, 2 popping bubbles, 3 electrical, 4 big snowflakes, 5 squares
      animation = {
         type = "vertical_frames",
         aspect_w = 7,
         aspect_h = 7,
         length = 1,
      },
      scale = 1.5
   },
   title = ("Dwarven Caverns seventh layer Portal - the underworld"),
   book_of_portals_pagetext = ([[A standard 4x5 portal built out of nether glowstone from the lower nether.]]),

   is_within_realm = function(pos) -- return true if the position is inside of the realm
      return pos.y < -3100 and pos.y > -3600  -- I'm guessing at where this realm ends.
   end,

   find_realm_anchorPos = function(surface_anchorPos, player_name)
      -- TODO: Once paramat finishes adjusting the floatlands, implement a surface algorithm that finds land
      local destination_pos = {x = surface_anchorPos.x ,y = -3200, z = surface_anchorPos.z}

      -- a y_factor of 0 makes the search ignore the altitude of the portals (as long as they're in the Floatlands)
      local existing_portal_location, existing_portal_orientation = nether.find_nearest_working_portal("dc_seventh_layer_portal", destination_pos, 10, 0)
      if existing_portal_location ~= nil then
         return existing_portal_location, existing_portal_orientation
      else
         return destination_pos
      end
   end
})

nether.register_portal("dc_eighth_layer_portal", {  
   shape               = nether.PortalShape_Traditional,
   frame_node_name     = "nether:glowstone_deep", -- Change this to any block that you'd like
   wormhole_node_color = 7, -- 1 black, 2 dark blue, 3 green, 4 light blue, 5 red, 6 yellow, 7 white.
   particle_texture    = {
      name      = "nether_particle_anim3.png", -- 1 small snowflakes, 2 popping bubbles, 3 electrical, 4 big snowflakes, 5 squares
      animation = {
         type = "vertical_frames",
         aspect_w = 7,
         aspect_h = 7,
         length = 1,
      },
      scale = 1.5
   },
   title = ("Dwarven Caverns eigth layer Portal - primordial deeps"),
   book_of_portals_pagetext = ([[A standard 4x5 portal built out of nether glowstone from the lower nether.]]),

   is_within_realm = function(pos) -- return true if the position is inside of the realm
      return pos.y < -3600 and pos.y > -4650  -- I'm guessing at where this realm starts.
   end,

   find_realm_anchorPos = function(surface_anchorPos, player_name)
      -- TODO: Once paramat finishes adjusting the floatlands, implement a surface algorithm that finds land
      local destination_pos = {x = surface_anchorPos.x ,y = -3700, z = surface_anchorPos.z}

      -- a y_factor of 0 makes the search ignore the altitude of the portals (as long as they're in the Floatlands)
      local existing_portal_location, existing_portal_orientation = nether.find_nearest_working_portal("dc_eighth_layer_portal", destination_pos, 10, 0)
      if existing_portal_location ~= nil then
         return existing_portal_location, existing_portal_orientation
      else
         return destination_pos
      end
   end
})

