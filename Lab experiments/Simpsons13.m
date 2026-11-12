%ishmam
clear all;
close all;
clc;

f = @(x) 1./(1+x.^2);
a = 0;
b = 10;
h = 1;

x = a:h:b;
y = f(x);

% Exact integration
I = integral(f,a,b);
fprintf("The exact integral value = %.4f\n",I);

% Simpson's 1/3 Rule
It = (h/3)*(y(1) + y(end) + 4*sum(y(2:2:end-1)) + 2*sum(y(3:2:end-2)));
fprintf("The Simpson's 1/3 Rule value = %.4f\n",It);

% Error calculation
Error = I - It;
fprintf("Error = %.4f\n",Error);

xp = linspace(0,10);
yp = f(xp);

% Plotting
figure;
hold on;
grid on;
plot(xp,yp,'b','LineWidth',1.6);
plot(x,y,'ob','MarkerSize',7,'MarkerFaceColor','g');
area(x,y, 'edgecolor','r','facealpha',.2);
xlabel('X-axis')
ylabel('Y-label')
title('Integration using Simpson 1/3 Rule')