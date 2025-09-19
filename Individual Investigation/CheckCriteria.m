function CheckCriteria(V,F,A, i)
% This is a function to check if the rocket passes 3 criteria test. It
% takes in three inputs, the landing veolcity, the fuel at landing and the
% maximum accleraiton. When called, it will displayed whether or not the
% criteria is passed
% Made by Noah Trane on 12/04/2025

if i == 1
    disp("Test for standard conditions");
elseif i == 2
    disp("Test height = 2900, velocity = -300")
elseif i == 3
    disp("Test height = 2900, velocity = -310")
elseif i == 4
    disp("Test height = 3100, velocity = -300")
elseif i == 5
    disp("Test height = 3100, velocity = -290")
end

% Check if the final veloicty is between 0 and -2 and display results
if V(end) < -2 || V(end) > 0
    msg = join(["Landing velocity = ", V(end),"m/s. Criteria #1 failed"] );
    disp(msg)

else
    msg = join(["Landing velocity = ", V(end),"m/s. Criteria #1 passed"] );
    disp(msg)
end

% Check if there is fuel at landing and display results
if F(end) <= 0
    msg = join(["Fuel at landing = ", F(end),"kg. Criteria #2 failed"] );
    disp(msg)
else 
    msg = join(["Fuel at landing = ", F(end),"kg. Criteria #2 passed"] );
    disp(msg)
end

% Find the absolute greatest accleration (can be positive or negative)
 if abs(max(A)) > abs(min(A))
        abs_max = abs(max(A));
    elseif abs(min(A)) > abs(max(A))
        abs_max = abs(min(A));
 end

 % Check if maximum accleration is withing acceptable range and display results
if max(A) > 6*9.81 || min(A) < -6*9.81
   
    msg = join(["Maximum accleration = ", abs_max,"m/s^2. Criteria #3 failed"] );
    disp(msg)
else 
    msg = join(["Maximum accleration = ", abs_max,"m/s^2. Criteria #3 passed"] );
    disp(msg)
end

disp(" ")

end