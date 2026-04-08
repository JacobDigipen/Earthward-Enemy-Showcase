function BehaviorCapToss()
{
	
	switch (aiTimer[2])
    {
        // --------------------------------------------------
        // 0 - Wander
        // --------------------------------------------------
        case 0:
			flipImage = -1;
			if (started == 0)
			{
				imageFrame = idleAnimation.first;
				started = 1;
			}
			
			animTimer++;
			if (animTimer > idleSpeed)
			{
				imageFrame++;
				animTimer = 0;
			}
			if (imageFrame > idleAnimation.last)
			{
				imageFrame = idleAnimation.first;
			}
			//PlayAnimation(idleAnimation);
            self.hspd = moveDir * walkSpeed;

            if (Wall() || Ledge())
            {
                moveDir *= -1;
            }
			

            var player = instance_find(oPlayer, 0);
            if (player != noone)
            {
                var dist = point_distance(x, y, player.x, player.y);
                if (dist <= aggroRange)
                {
                    // face the player (optional—keep for animation)
                    facePlayer();

                    // start charging
                    throwTimer = 0;
					animTimer = 0;
                    aiTimer[2] = 1;
                }
            }
            break;

        // --------------------------------------------------
        // 1 - Charge to throw (projectile spawns at end of this)
        // --------------------------------------------------
		case 1:
        // stop moving while charging
        self.hspd = 0;
		if (started == 1)
		{
			imageFrame = attackAnimation.first;
			started = 2;
		}
		
		animTimer++;
		if (animTimer > attackSpeed)
		{
			imageFrame++;
			animTimer = 0;
		}
		if (imageFrame > attackAnimation.last)
		{
			imageFrame = attackAnimation.last;
		}
		//PlayAnimation(attackAnimation);
		
        throwTimer++;

        // Fire if we've reached the chosen fire frame and we haven't fired yet
        if (throwTimer == fireAt)
        {
            var playerTarget = instance_find(oPlayer, 0);

            // determine the aim target location (player position at the moment of firing)
            var aim_x, aim_y;
            if (playerTarget != noone)
            {
                aim_x = playerTarget.x;
                aim_y = playerTarget.y - 14;
            }
            else
            {
                // fallback: fire straight forward if player vanished
                aim_x = x + (facing_right ? 1 : -1) * 64;
                aim_y = y;
            }

            // projectile spawn position
            var spawn_x = x;
            var spawn_y = y - 28;

            
            var projSpeed = 3; // tune this

            // compute normalized velocity toward the player
            var dx = aim_x - spawn_x;
            var dy = aim_y - spawn_y;
            var dist = point_distance(spawn_x, spawn_y, aim_x, aim_y);
            var vx = 0;
            var vy = 0;
            if (dist != 0)
            {
                vx = dx / dist * projSpeed;
                vy = dy / dist * projSpeed;
            }
            else
            {
                // fallback if at same point
                vx = projSpeed;
                vy = 0;
            }


            var projInst = CreateProjectile(projectile, spawn_x, spawn_y, 0, 0, 10, self);

            if (projInst != noone)
            {
                with (projInst)
                {
                    // common velocity vars used in many projects:
                    if (variable_instance_exists(id, "hspd")) hspd = vx;
                    if (variable_instance_exists(id, "vspd")) vspd = vy;

                    // some projects use speed + direction
                    if (variable_instance_exists(id, "speed") && variable_instance_exists(id, "direction"))
                    {
                        speed = point_distance(0,0,vx,vy);
                        direction = degtorad(0);
                        // direction in degrees:
                        direction = point_direction(0,0,vx,vy);
                    }
                }
            }
        }

        // End of charge => go to run state
        if (throwTimer >= throwDuration)
        {

            throwTimer = 0;

            runTimer = 0;
            var playerTarget2 = instance_find(oPlayer, 0);
            if (playerTarget2 != noone)
            {
                runDir = sign(x - playerTarget2.x); // run away from player
                if (runDir == 0) runDir = (random(1) < 0.5) ? -1 : 1;
            }
            else
            {
                runDir = sign(moveDir);
                if (runDir == 0) runDir = 1;
            }

            runSpeed = walkSpeed * 1.8;
			animTimer = 0;
            aiTimer[2] = 2; // move to run-away state
        }
        break;


        // --------------------------------------------------
        // 2 - Run away (locked direction, doesn't flip if passes player)
        // --------------------------------------------------
        case 2:
			flipImage = 1;
            runTimer++;
            self.hspd = runDir * runSpeed;

			if (started == 2)
			{
				imageFrame = fleeAnimation.first;
				started = 3;
			}
			
			animTimer++;
			if (animTimer > fleeSpeed)
			{
				imageFrame++;
				animTimer = 0;
			}
			if (imageFrame > fleeAnimation.last)
			{
				imageFrame = fleeAnimation.first;
			}
			//PlayAnimation(fleeAnimation);


            if (runTimer >= runDuration)
            {
                self.hspd = 0;
                reloadTimer = 0;
				animTimer = 0;
                aiTimer[2] = 3;
            }
            break;

        // --------------------------------------------------
        // 3 - Reload / stand for a while, then return to wander
        // --------------------------------------------------
        case 3:
			
            reloadTimer++;
            self.hspd = 0;
			
			if (started == 3)
			{
				imageFrame = tripAnimation.first;
				started = 0;
			}
			
			animTimer++;
			if (animTimer > tripSpeed)
			{
				imageFrame++;
				animTimer = 0;
			}
			if (imageFrame > tripAnimation.last)
			{
				imageFrame = tripAnimation.last;
			}
			//PlayAnimation(tripAnimation);

            if (reloadTimer >= reloadDuration)
            {
                // reset timers & return to wandering
                throwTimer = 0;
                runTimer = 0;
                reloadTimer = 0;
				animTimer = 0;
                aiTimer[2] = 0;
            }
            break;
    }
	image_index = imageFrame;
}

