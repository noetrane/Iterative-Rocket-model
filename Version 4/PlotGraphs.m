function PlotGraphs(H, V, A, F, T, landed)
% This is a function to plot the height, velocity, accleartion and fuel mass of the
% rocket. It creates 4 subplots one for height, one for velocity, one
% for accleration, and one for fuel mass, all against time. It also labels
% the maximum accleariton, the end valocity, the time taen to land and the
% end fuel mass
% It takes 6 inputs, height (H), velocity (V), accleration (A), fuelmass (F), and time
% (T) and landed (which computes whether the orcket has actually landed)
% It has a no outputs
% Made by Noah Trane on 03/03/2025

% Creating the 4 graphs
figure
tiledlayout(4,1)
sgtitle('Version 4: Using a Controller with target veloicty = 0m/s')


% Creating the graph for changing height and finding and displaying the time taken to land if landed
nexttile
plot(T,H,'r')
grid on
hold on
if landed == true
text(T(end), H(end), ['Time at landing is = ' num2str(T(end)) 's'])
end
ylabel('height(m)')


% Creating the graph for changing velocity and finding and displaying the final velocity if landed
nexttile
plot(T,V,'b')
grid on
grid on
hold on
if landed == true
text(T(end), V(end), ['velocity at landing is = ' num2str(V(end)) 'm/s'])
end
ylabel('velocity(m s^-1)')


% Creating the graph for changing accleration and finding and displaying the final
% accleration if landed
nexttile
plot(T,A,'g')
grid on
ylabel('accleration(m s^-2)')
hold on
[maxA, MaxA_index] = max(A);
text(T(MaxA_index), maxA+0.25, ['maximum accleration is ' num2str(maxA) 'm/s^2'])
[minA, MinA_index] = min(A);
text(T(MinA_index), minA-0.25, ['minimum accleration is ' num2str(minA) 'm/s^2'])
ylabel('accleration(m)')


% Creating the graph for changing fuel mass
nexttile
plot(T,F,'c')
grid on
hold on
text(T(end), F(end), ['fuelmass at landing is = ' num2str(F(end)) 'kg'])
ylabel('fueal mass(kg)')
xlabel('time(s)')


end
