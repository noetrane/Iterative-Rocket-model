% Script to test Lander function


Hpoints = [0 1500 3000];
Vpoints = [-1 -200 -300];

lineCoeffs = findLines(Hpoints, Vpoints);

LanderFunc(lineCoeffs)
