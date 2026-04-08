// Inherit the parent event
event_inherited();

// Main body
draw_sprite(sprite_body, floor(body_frame), x, y);

// Back layer
draw_sprite(sprite_back, floor(body_frame), x, y);
    
// Bulb (uses attack animation if active)
if (bulb_attack)
    draw_sprite(sprite_bulb, floor(bulb_frame), x, y - 8);
else
    draw_sprite(sprite_bulb, floor(bulb_frame), x, y - 8);

