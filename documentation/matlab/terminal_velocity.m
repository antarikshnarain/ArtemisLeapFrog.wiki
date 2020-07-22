%% Reset
clear all;
clc;

%% Define constants
C = 0.70;
A = 0.2; % m^2
rho = 1.21; %Kg//m^3

%% Plot gimbal angle with velocity 
theta_e = deg2rad([0:25]);
F_e = 252; % Newton
v = sqrt((2*F_e.*sin(theta_e))/(C*rho*A));
plot(v, rad2deg(theta_e));
xlabel("Velocity (m/s) in the direction of theta");
ylabel("Gimbal angle (degree)");

print -djpg ../img/gimbal_angle_with_velocity_forceEngine252.jpg

%% Plot gimbal angle with velocity for Force_e
theta_e = deg2rad([0:25]);
for f_e=250:300
  v = sqrt((2*f_e.*sin(theta_e))/(C*rho*A));
  plot(v, rad2deg(theta_e));
  hold on;
endfor
hold off;
xlabel("Velocity (m/s) in the direction of theta");
ylabel("Gimbal angle (degree)");
print -djpg ../img/gimbal_angle_with_velocity_forceEngine.jpg

