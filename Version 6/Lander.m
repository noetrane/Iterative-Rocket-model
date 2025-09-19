% A design for a simulated rocket landing. In this sixth iteration thurst
% is still constant and the fuel mass is not, with it decreasing with time,  
% drag force is still present which opposes the motion of the rocket
% Again we use a controller but this time we will have a changing target
% velocity based on the current height of the rocket. The change will be
% linear. We also ensure the rocket passed 3 criteria and plot it
% Simulation uses Euler's Method to predict next steps. 
% Lander starts at 3000 metres high, and hopes to land gently by use of a
% controller. But we also preform robustness test to see if it works at
% small distubrances.
% Made by Noe Trane on the 12/04/2025

% **** Main Script *****

%% 0. Clear workspace etc for new run
clc
close all
clear variables


%% 1. Initialise the values.

% Set the Model Parameters

%    1.1 Set the Model Parameters.
state.fixedmass = 500; % kg Rocket Mass with no fuel
state.fuelmass = 1500; % kg fuel mass
state.total_mass = state.fixedmass + state.fuelmass;
state.g = 9.81; % Acceleration due to gravity m s^-2
state.a = -state.g; % Acceleration m s^-2
state.v = -300; % Velocity m /s
state.h = 3000; % Height m
state.t = 0; % Time s
state.dt = 0.1; % Step size s
state.burnrate = 0.001; % burn rate in kg s^-1
state.drag = 1/3; % burn rate in kg s^-1
k = 0; % a constant which will be used to count iterations in the while loop
state.k = 1000; % The gain for the thrust
N = 6000; % The number of iteartions we will be performing
landed = false; % A bool experssion to see if the rocket has landed before the end of the iterations


%    1.2 Initialise vectors to store the data to plot.
H = NaN(1,N); % vector of the heights of rocket (m)
V = NaN(1,N); % vector of the velocities of rocket (m s^-1)
A = NaN(1,N); % vector of the acclerations of rocket (m s^-2)
F = NaN(1,N); % vector of the fuel of rocket (kg)
T = NaN(1,N); % vector of the time (s)
v_target = NaN(1,N); % A vector of the changing target velocity
 

%% 2. Repeat for each time step while the lander is above the ground.
while (state.h > 0 && k < N)
    %    2.1 Store the data to plot later.
    k = k + 1;
    H(k) = state.h;
    V(k) = state.v;
    A(k) = state.a;
    F(k) = state.fuelmass;
    T(k) = state.t;
   
    % 2.2 Define the target velocity as -0.1 multiplied by the current slope plus the intercept
    state.v_target = -0.1*state.h-1;

    % 2.2.1. Add this to the vector of v_targets
    v_target(k) = state.v_target;
    
    %    2.3 Get the thrust from the controller.
    Thrust = ThrustControl(state);
    
    %    2.4 Run the simulator to predict what will happen over the next time step.
    newstate = simulator(Thrust,state);
    state = newstate;
end


%% 3. Plot the data and check is the rocket landed to label the end values
H = H(1:k);
V = V(1:k);
A = A(1:k);
F = F(1:k);
T = T(1:k);
v_target = v_target(1:k);

if k < N
    landed = true;
end

% 3. Plot graph
PlotGraphs(H, V, A, F, T, v_target, landed);

% 4. Check Criteria
CheckCriteria(V,F,A)


%% Functions for the main scirpt


function Thrust = ThrustControl(state)
% A function which computes the thurst of the rocket
% In this first iteration it takes no input
% It has one output, the thurst.

    % 2.3.1. Define the thurst as some gain multiplied by the difference of target veloicty and actual current veolcity plus the weight of the rocket
    Thrust = state.k * (state.v_target - state.v) + state.total_mass * state.g; 
end


function newstate = simulator(Thrust,state)
% A function which simulates change in the variable by using current
% vairables and applying a small time step dt to find new variables
% It takes two inputs, the thurst and the state which itself is a data
% structure
% It has 1 output a datasturcture called newstate


%       2.4.1 Calculate the acceleration and redfine state
newstate = state;

%       2.4.1.1. Override thurst from controller if fuel mass is less then zero
if state.fuelmass <= 0
    Thrust = 0;
end

%       2.4.1.2 Calculate the total mass.
newstate.fuelmass = max(0, state.fuelmass - state.dt * state.burnrate * abs(Thrust));
newstate.total_mass = newstate.fixedmass + newstate.fuelmass;

%       2.4.1.3 Calculate the drag force
newstate.drag_force = state.drag * state.v * abs(state.v);

%       2.4.1.4 Calculate the force.
newstate.force = newstate.total_mass * (-state.g) + Thrust - newstate.drag_force;

%       2.4.1.5 Use Newton's second law to calculate the acceleration.
newstate.a = newstate.force / newstate.total_mass;

%       2.4.2 Use Euler's method to find the position at the next step.
newstate.h = state.h + state.dt * state.v;

%       2.4.3 Use Euler's method to find the velocity at the next step.
newstate.v = state.v + state.dt * newstate.a;

%       2.4.4 Increase the time by dt.
newstate.t = state.t + state.dt; 

end

