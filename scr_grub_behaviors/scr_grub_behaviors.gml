function BehaviorVibrateInch()
{
	image_angle = 0; // Prevent visual rotation

	switch (aiTimer[2])
	{
		case 0: // VIBRATION phase (wind-up)
			aiTimer[1]++;
			
			image_speed = 3;

			// Vibrate every few frames for visual clarity
			if (aiTimer[1] mod 4 == 0)
			{
				x += random_range(-0.5, 0.5);
			}

			// Wait for half a second (30 frames)
			if (aiTimer[1] >= 90)
			{
				aiTimer[1] = 0;
				aiTimer[2] = 1;
			}
			break;

		case 1: // PUSH phase (inching forward)
			if (onGround)
			{
				// Small horizontal dash in moveDir
				facePlayer();
				moveDir *= -1;
				var inchSpeed = 0.8 * moveDir * -1;
				hspd = lengthdir_x(inchSpeed, moveDir * -1);
				vspd = 0; // Stay grounded
			}

			// Short duration
			aiTimer[1]++;
			if (aiTimer[1] >= 24)
			{
				aiTimer[1] = 0;
				aiTimer[2] = 0; // Back to vibration
				hspd = 0; // Stop horizontal movement
			}
			break;
	}

	if (playerDistance() > attackSight)
	{
		state = STATE.idle;
	}
}

function behaviorDigAttack()
{
	switch (aiTimer[2])
	{
		case 0:
			var player = instance_find(oPlayer, 0);
			
			var tile_layer_ids = get_tile_layer_ids();
			var layer_id = tile_layer_ids[2];
			var tilemap_id = layer_tilemap_get_id(layer_id);
			var tileset = tilemap_get_tileset(tilemap_id);
			
			if (player.onGround && !colliding(player.x - 16, player.y) && !colliding(player.x, player.y) && !colliding(player.x + 16, player.y))
			{
				aiTimer[2] = 1;	
				digLocationX = player.x + 8;
				digLocationY = player.y;
				image_speed = 6;
				sprite_index = digSprite;
				image_index = 0;
			}
			break;
			
		case 1:
			digTimer++;
			if (image_index >= 8)
			{
				image_speed = 0;	
			}
			if (digTimer >= quakeCooldown && digTimer % 4 == 0)
			{
				part_particles_burst(ps,digLocationX,digLocationY,ps_dirt_explosion);
			}
			if (digTimer >= digCooldown)
			{
				aiTimer[2] = 2;
			}
			break;
			
		case 2:
			sprite_index = walkSprite;
			image_index = 4;
			
			x = digLocationX;
			y = digLocationY;
			
			facePlayer();
			moveDir *= -1;
			
			digTimer = 0;
		
			var start_x = x;
			var start_y = y;
			var playerTarget = instance_find(oPlayer, 0);
			if (playerTarget == noone) exit;
			var target_x = playerTarget.x + 8;
			var target_y = playerTarget.y;
		
			var hspd = (target_x - start_x) / flightTime;
		
			var dy = target_y - start_y;
			var vspd = (dy - 0.5 * grav * flightTime * flightTime) / flightTime;
			
			jumpSpeed = hspd * 0.6;
			self.hspd = jumpSpeed;
			self.vspd = vspd;
			
			
			aiTimer[2] = 3;
			break;
			
		case 3:
			self.hspd = jumpSpeed;
			if (self.onGround)
			{
				aiTimer[2] = 4;
			}
			break;
			
		case 4:
			image_index = 5;
			
			self.hspd = jumpSpeed;
			if (abs(self.hspd) > slideFriction)
			{
				self.hspd -= sign(self.hspd) * slideFriction;
				jumpSpeed = self.hspd;
			}
			else
			{
				self.hspd = 0;
				
				var playerRun = instance_find(oPlayer, 0);
				if (playerRun != noone)
				{
					var dist = point_distance(x, y, playerRun.x, playerRun.y);
					var runRange = 128;
					
					if (dist <= runRange)
					{
						// start run
						runDir = sign(playerRun.x - x);
						facePlayer();
						moveDir *= -1;
						
						aiTimer[2] = 5;
						break;
					}
				}
				
				// if not in range, return to idle
				aiTimer[2] = 0;
			}
			break;
			
		case 5:
			image_speed = 6;
			runTimer++;
			self.hspd = runDir * runSpeed;
			
			if (runTimer >= runDuration)
			{
				self.hspd = 0;
				aiTimer[2] = 0; // back to start
			}
			break;
	}
}
