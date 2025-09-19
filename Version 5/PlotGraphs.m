function PlotGraphs(H, V, A, F, T, v_target, landed)
% This is a function to plot the height, velocity, accleartion and fuel mass of the
% rocket. It creates 4 subplots one for height, one for velocity, one
% for accleration, and one for fuel mass, all against time. It also labels
% the maximum accleariton, the end velocity, the time taen to land and the
% end fuel mass. It will also show the target veloicty in a dotted red
% line.
% It takes 7 inputs hegih (H), velocity (V), accleration (A), fuelmass (F), target veloctiy (v_targetand), time
% (T) and landed (which computes whether the orcket has actually landed)
% It has a no outputs
% Made by Noah Trane on 03/03/2025

% Creating the 4 graphs
figure
tiledlayout(4,1)
sgtitle('Version 6: Controller with target veolicty of -1m/s')


% Creating the graph for changing height and finding and displaying the time taken to land if landed
nexttile
plot(T,H,'r')
grid on
hold on
if landed == true
    text(T(end)/2, (H(1)+H(end))/2, ['Time at landing is = ' num2str(T(end)) 's'])
end
ylabel('height(m)')


% Creating the graph for changing velocity and finding and displaying the final velocity if landed
nexttile

plot(T,V,'b')
grid on
grid on
hold on
if landed == true
    text(T(end)/2, (V(1)+V(end))/2, ['velocity at landing is = ' num2str(V(end)) 'm/s'])
end
plot(T,v_target,'--')
legend('lander velocity','target velocity')
legend('Location','southwest')

ylabel('velocity(m s^-1)')


% Creating the graph for changing accleration and finding and displaying the final
% accleration if landed
nexttile
plot(T,A,'g')
grid on
ylabel('accleration(m s^-2)')
hold on
[maxA, MaxA_index] = max(A);
plot(T(MaxA_index), maxA, 'x')
text(T(end), maxA, ['maximum accleration is ' num2str(maxA) 'm/s^2'])
[minA, MinA_index] = min(A);
text(T(end), (maxA+minA)/2, ['minimum accleration is ' num2str(minA) 'm/s^2'])
ylabel('accleration(m)')

% Finding the maximum absolute accerlation 
if abs(max(A)) > abs(min(A))
    absolute_max = abs(max(A));
elseif abs(min(A)) > abs(max(A))
    absolute_max = abs(min(A));
end

text(T(MinA_index), maxA, ['the absolute maximum accleration is ' num2str(absolute_max) 'm/s^2'])
ylabel('accleration(m)')

% Creating the graph for changing fuel mass
nexttile
plot(T,F,'c')
grid on
hold on
text(T(end) / 2, (F(1)+F(end))/2, ['fuelmass at landing is = ' num2str(F(end)) 'kg'])
ylabel('fueal mass(kg)')
xlabel('time(s)')


end
