%% Reset
clear all
clc
%% Constant values
H = 378.47;
L = 158.68;
X = 287.52;
a = [-50:50];

%% Angle formula
alpha = acos((H^2 + L^2 - X^2)/(2*H*L));
beta = acos((H^2 + L^2 - (X - a).^2)/(2*H*L));

%% Plot graph
phi = rad2deg(abs(alpha - beta));
plot(a, phi)
xlabel("Stroke Length");
ylabel("Angle in degree");

%% Save plot file
print -djpg ../img/linear_to_angle.jpg