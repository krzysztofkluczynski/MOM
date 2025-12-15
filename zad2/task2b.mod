set Z;
set P;

param t{Z,P} >= 0;
param allowed{Z,P} binary;

var p{Z,P} binary;
var T >= 0;

minimize Makespan: T;

s.t. OneTeamPerProject{j in P}:
    sum{i in Z} p[i,j] = 1;

s.t. OneProjectPerTeam{i in Z}:
    sum{j in P} p[i,j] = 1;

s.t. Skills{i in Z, j in P}:
    p[i,j] <= allowed[i,j];

s.t. MakespanDef{j in P}:
    sum{i in Z} t[i,j] * p[i,j] <= T;
