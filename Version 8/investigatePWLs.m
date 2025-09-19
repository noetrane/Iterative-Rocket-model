% A script to plot a piecewise linear flight plan. In this script we will
% plot three different graphs, each being the landing velocity, maximum
% accleartiona and fuel remianing at landing when the target velocity varies
% between -100m/s and -300m/s ( in steps of 25m/s), i.e. the target
% velocity we split the PWLs at.
% Made by Noah Trane 12/04/2025

% 1. Define the vectors which we will be plotting
PWLs = NaN(1,8);
landing = NaN(1,8);
max_a = NaN(1,8);
fuel = NaN(1,8);

% 2.  Create a figure with three tiles

hold on




% 3. Loop over each possible split targte veloicty value
for k=0:8

    % 3.1. Define the H and Vpoints
    Hpoints = [0 1500 3000];                 % In vector form X = [x1 x2 x3]
    Vpoints = [-1 -100-25*k -300];           % and Y = [y1 y2 y3]
    
    % 3.2. Find intercepts and slopes, store as data structure lineCoeffs
    lineCoeffs = findLines(Hpoints,Vpoints);
    
    % 3.3 For full range of heights (m), find the corresponding velocities (m/s), using function getPWLval
    [landing_velocity, max_acceleration, fuel_remaining] = LanderFunc(lineCoeffs);
    
    % 3.4. Add results to the vectors for later plotting
    PWLs(k+1) = -100-25*k;
    landing(k+1) = landing_velocity;
    max_a(k+1) = max_acceleration;
    fuel(k+1) = fuel_remaining;
end

% 4. Plot 3 original points to show fixed points where lines should pass through
% 4.1. Plot the landing velocity with PWLs

figure
tiledlayout(3,1)
sgtitle('Results from mulitple PWLs with Gain 1000')

nexttile
plot(PWLs, landing, 'r--');
hold on
plot(PWLs, landing,'ro','MarkerSize',10)
hold off
ylabel('Landing veloicty (m/s)')
grid on


% 4.2. Plot the maximum acceleration with PWLs
nexttile
plot(PWLs, max_a, 'r--');
hold on
plot(PWLs, max_a,'ro','MarkerSize',10)
hold off
ylabel('Maximum absolute acceleration (m/s^2)')
grid on

% 4.3. Plot the fuel remaining with PWLs
nexttile
plot(PWLs, fuel, 'r--');
hold on
plot(PWLs, fuel,'ro','MarkerSize',10)
hold off
xlabel('Target velocity (m/s)')
ylabel('fuel remaining (kg)')
grid on






%% Optional extra code to label the lines
% Line 1
xMid1=(Hpoints(2)-Hpoints(1))/2;
yMid1=(Vpoints(2)-Vpoints(1))/2;
Line1Label=sprintf('y=%0.2fx+%0.2f',lineCoeffs.gradients(1),lineCoeffs.intercepts(1));
% Line 2 label
xMid2=Hpoints(3)-(Hpoints(3)-Hpoints(2))/2;
yMid2=Vpoints(3)-(Vpoints(3)-Vpoints(2))/2;
Line2Label=sprintf('y=%0.2fx+%0.2f',lineCoeffs.gradients(2),lineCoeffs.intercepts(2));