// Inherit the parent event
event_inherited();
idleAnimation = noone;
attackAnimation = noone;
walkAnimation = noone;
fleeAnimation = noone;
tripAnimation = noone;
LoadEntityData(id,"Cappy");

walkSpeed = 1;
aggroRange = 64;
throwTimer = 0;
throwDuration = 64;
fireAt = 32;
facing_right = 0;
runTimer = 0;
runDir = 0;
runSpeed = 1.8;
runDuration = 100;
reloadTimer = 0;
reloadDuration = 64;
projectile = oFireball;
drawYOffset = 1;

idleSpeed = 4;
attackSpeed = 8;
fleeSpeed = 4;
tripSpeed = 4;
imageFrame = 0;
flipImage = -1;
animTimer = 0;

started = 0;

behavior = BehaviorCapToss;