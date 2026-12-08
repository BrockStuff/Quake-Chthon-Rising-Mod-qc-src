// Flags, goes power of prior number because ID Tech 2
float ANIM_SITTING = 1;
float ANIM_FLAT = 2;
float ANIM_FRONTFLAT = 4;

// Basically a gag to do that insta reel with the 3:1 Scale Nixon's noise
// https://www.instagram.com/reel/DemYaMqxeVS <---

void() sheeple_overlap = 
{
    local float r;
    r = random();
    if (!other)
        return;
    if (!other.health)
        return;
    if (self.pain_finished > time)
        return;

    if (other.classname == "player")
    {
        self.touch = SUB_Null;
        if (r < 0.1)
        {
            centerprint(other, "*Richard Nixon Noises*\n");
            sound(self, CHAN_VOICE, "sheeple/nixon.wav", 0.5, ATTN_NONE);
        }
        else if (r < 0.4)
        {
            centerprint(other, "*Illness Noises*\n");
            sound(self, CHAN_VOICE, "sheeple/r_cough1.wav", 0.5, ATTN_NONE);
        }
        else if (r < 0.8)
            centerprint(other, "The Sheeple makes a noise you do not understand...\n");
//        else if (r < 0.95)
  //          centerprint(other, "ID TECH!!!\n");
        else
            centerprint(other, "It blankly stares forward...\n");

        self.pain_finished = time + 3;
    }
};

// Advances frame, if it matches the final frame in the anim chain, send it back to the first, repeat
void() sheeple_thinking =
{
    self.touch = sheeple_overlap;
    self.frame = self.frame + 1;

    if (self.frame > self.count)
        self.frame = self.cnt;

    self.nextthink = time + 0.1; 
};

// Make sheep, setup sheep, do anim based on flag, then go back to the frame stuff
void() ent_sheeple =
{
    // Pre cache stuff!!
    precache_model ("progs/sheeple.mdl"); // SHEEEEP
    setmodel(self, "progs/sheeple.mdl"); // SHEEEEP!!!!!

    precache_sound ("sheeple/nixon.wav");
    precache_sound ("sheeple/r_cough1.wav");

    // Logic

    self.solid = SOLID_BBOX;
    self.movetype = MOVETYPE_NONE;

    if (self.spawnflags & ANIM_SITTING) // they sits
    {
       self.cnt = 0;
       self.count = 9;
    }

    else if (self.spawnflags & ANIM_FLAT) // they pizza
    {
        self.cnt = 10;
        self.count = 19;
    }

    else if (self.spawnflags & ANIM_FRONTFLAT) // they half focus
    {
       self.cnt = 20;
       self.count = 29;
    }

    self.frame = self.cnt;
    self.think = sheeple_thinking;
    self.nextthink = time + 0.1;
};

/* 

Sat Day TODO:
- Keep at it with the texture fix

*/

