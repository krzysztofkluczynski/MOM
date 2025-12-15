set G;
set R;

param cost{G,R} >= 0;
param ok{G,R} binary;

var y{G,R} binary;

minimize TotalCost:
    sum{g in G, r in R} cost[g,r] * y[g,r];

s.t. OneProjPerTeam{g in G}:
    sum{r in R} y[g,r] = 1;

s.t. OneTeamPerProj{r in R}:
    sum{g in G} y[g,r] = 1;

s.t. Skill{g in G, r in R}:
    y[g,r] <= ok[g,r];
