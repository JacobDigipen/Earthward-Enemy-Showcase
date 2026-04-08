// Inherit the parent event
event_inherited();
LoadEntityData(id,"MossGrub");

sprite_index = spr_small_grub;
image_speed = 3;
jumpSound = snd_bounce_2;
behaviorTree = noone;
idleBehavior = BehaviorIdleNoMove;
attackBehavior = BehaviorVibrateInch;
drawYOffset = 1;
vibeState = 0;
vibeTimer = 0;

// TODO: Not very strong or aggressive, but if you kill enough you will
// Spawn a giant moss grub, which will fall from the ceiling and be more aggressive.