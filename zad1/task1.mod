# --- ZBIORY ---
set K;    # kopalnie
set E;    # elektrownie
set S;    # stacje posrednie

# V wyliczamy po wczytaniu danych (K,S,E muszą już istnieć)
set V;

# --- PARAMETRY ---
param W{K} >= 0;
param Z{E} >= 0;

param c{V,V} default 0;
param p{V,V} default 0;

# --- ZMIENNE ---
var x{V,V} >= 0;

# --- OGRANICZENIA ---
subject to capacity{i in V, j in V}:
    x[i,j] <= p[i,j];

subject to balance{snode in S}:
    sum{i in V} x[i,snode] - sum{j in V} x[snode,j] = 0;

subject to mine_limit{k in K}:
    sum{j in V} x[k,j] <= W[k];

subject to plant_demand{e in E}:
    sum{i in V} x[i,e] = Z[e];

minimize total_cost:
    sum{i in V, j in V} c[i,j] * x[i,j];
