// Inherit the parent event
event_inherited();
LoadEntityData(id,"Plant");

sprite_back = spr_spore_back;
sprite_body = spr_spore_front;
sprite_bulb = spr_spore_bulb;
    
anim_speed = 0.05;
bulb_anim_speed = 0.1;
    
body_frame = 0;
bulb_frame = 0;
    
bulb_attack = false;

projectile = oSporeMotherProjectile;
shootCooldown = 250;
chargeSpeed = 1.6;
shootTimer = 0;
canShoot = false;
flightTime = 64;
attackSight = 16 * 8;
canCharge = false;
maxChargeTime = 120;
idleTimer = maxIdleTime;
drawYOffset = 1;
idleBehavior = BehaviorPlantIdle;
attackBehavior = BehaviorShootArc;
tilt = true;
overrideAnimation = true;
hurtSound = snd_bee_buzz;
knockBackResist = 0;