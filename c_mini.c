#include<stdio.h>
#include<stdlib.h>
char*r[]={"A silent, endless void.","Stairs climb forever, going nowhere.","A busy hall slows. All eyes on you.","Unfinished machines hum, unfinished machines.","Clocks tick, all slightly too fast.","A garden you forgot planting."},c[2];int main(){while(printf("Walk a direction (n, s, w, e): "),scanf(" %1[nswe]",c)>0)puts(r[rand()%6]);}
