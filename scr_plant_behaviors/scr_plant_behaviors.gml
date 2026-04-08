function BehaviorShootArc()
{	
	body_frame += anim_speed;
    if (body_frame > sprite_get_number(sprite_body)) body_frame = 0;
	
	shootTimer++;
	if (shootTimer > shootCooldown && canShoot)
	{
		bulb_frame += bulb_anim_speed;
		
		
		if (bulb_frame == 5)
		{
		
			var start_x = x;
			var start_y = y;
			var player = instance_find(oPlayer, 0);
			if (player == noone) exit;
			var target_x = player.x - 4;
			var target_y = player.y;
		
			var hspd = (target_x - start_x) / flightTime;
		
			var dy = (target_y - start_y);
			var vspd = (dy - 0.5 * grav * flightTime * flightTime) / flightTime;
		
			var activeProjectile = CreateProjectile(projectile, x, y - 28, 0, 0, 10, self);
			activeProjectile.hspd = hspd / 2;
			activeProjectile.vspd = vspd / 2;
			activeProjectile.lifeTime = 500;
		}
		
		if (bulb_frame > sprite_get_number(sprite_bulb))
		{
			bulb_frame = 0;
			shootTimer = 0;
		}
	}
}

function BehaviorPlantIdle()
{
	PlayAnimation(idleAnimation);
	
	var player = instance_find(oPlayer, 0);
	if (player == noone) exit;

	var player_x = player.x;
	var player_y = player.y;
	var distance_to_player = point_distance(x, y, player_x, player_y);
	var player_detect_range = attackSight;
	
	if (distance_to_player < player_detect_range)
	{
		canShoot = true;
	}
	else
	{
		canShoot = false;
	}
}