Simulation of Rocket Landing
Author: Noah Trane, Date: 03/03/2025
Brief explanation of folders:
Version 1 = Constant Thrust, Constant Mass Model, Drag force not included, Run lander.m
Version 2 = Constant Thrust, Changing Mass Model, Drag force not included, Run lander.m
Version 3 = Constant Thrust, Changing Mass Model, Drag force included, Run lander.m
Version 4 = Controller implemented with target velocity of 0, Constant Thrust, Changing Mass Model, Drag force included, Run lander.m
Version 5 = Controller used again, with improved plotting, criteria checklist and target velocity changed to -1m/s and gain to 122 to ensure criteria is passed, Constant Thrust, Changing Mass Model, Drag force included, Run lander.m
Version 6 = Controller used again, but now target velocity is a linear function of height, Constant Thrust, Changing Mass Model, Drag force included, Run lander.m
Version 7 = Controller used again, not target velocity linear function of height but using PWLs, Constant Thrust, Changing Mass Model, Drag force included, Run lander.m
Version 8 = Controller used again, different PWLs are tested of the rocket to find the best one, Constant Thrust, Changing Mass Model, Drag force included, Run lander.m