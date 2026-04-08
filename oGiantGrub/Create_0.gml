// Inherit the parent event
event_inherited();
LoadEntityData(id,"GiantGrub");
jumpSound = snd_bounce_2;
behaviorTree = noone;
digCooldown = 500;
quakeCooldown = 200;
digTimer = 0;
digLocationX = 0;
digLocationY = 0;
flightTime = 32;
jumpSpeed = 0;
slideFriction = 0.3;
runTimer = 0;
runDuration = 150;
runSpeed = 1.2;
runRange = 400;
walkSprite = spr_giant_grub;
digSprite = spr_giant_grub_attack;
ps = part_system_create();
part_system_depth(ps,depth-1);

behavior = behaviorDigAttack;
drawYOffset = 1;