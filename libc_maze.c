#include <stdio.h>
#include <stdlib.h>

int main(){
	char *r[] = {"A silent void stretches endlessly around you.","A staircase climbs forever, yet the ground stays close.","A bustling hall slows, every gaze settles on you.","A cluttered workshop hums with unfinished machines.","A room full of clocks, all ticking slightly faster than you.","A small garden grows here, you don't remember planting it."};
	char c;
	while(printf("Walk a direction (n, s, w, e): "), scanf(" %c", &c), c=='n'||c=='s'||c=='w'||c=='e') puts(r[rand()%6]);
	return 0;
}
