set I;

param q{I} > 0;
param c1 >= 0, <= 1;
param c2 >= 0, <= 1;

var y{I} integer >= 0;
var r{I} >= 0;
var R >= 0;

minimize Obj:
    c1 * R + c2 * sum{i in I} r[i];

s.t. WeightSum:
    c1 + c2 = 1;

s.t. TotalFixed:
    sum{i in I} y[i] = sum{i in I} q[i];

s.t. DevPos{i in I}:
    r[i] >= (y[i] - q[i]) / q[i];

s.t. DevNeg{i in I}:
    r[i] >= (q[i] - y[i]) / q[i];

s.t. MaxDev{i in I}:
    r[i] <= R;

s.t. ExpertA:
    y[1] + y[3] + y[8] >= 1.12 * (q[1] + q[3] + q[8]);

s.t. ExpertB:
    y[3] + y[5] <= 0.93 * (q[3] + q[5]);

s.t. ExpertC:
    y[3] >= 0.8 * y[7];
