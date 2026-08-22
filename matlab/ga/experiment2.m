clc;
clear;
close all;

x1 = -4:0.1:4;
x2 = x1;
[X1, X2] = meshgrid(x1, x2);

z1 = X1.^2 + X2.^2;

figure('Name','三维图：Sphere函数');
subplot(1,2,1);
mesh(X1, X2, z1);
title('Sphere函数 - mesh图');
xlabel('x1');
ylabel('x2');
zlabel('z');

subplot(1,2,2);
surf(X1, X2, z1);
title('Sphere函数 - surf图');
xlabel('x1');
ylabel('x2');
zlabel('z');
colormap(hot);
sgtitle('f1 = x1^2 + x2^2');

z2 = 100 * (X2 - X1.^2).^2 + (X1 - 1).^2;

figure('Name','三维图：Rosenbrock函数');
subplot(1,2,1);
mesh(X1, X2, z2);
title('Rosenbrock函数 - mesh图');
xlabel('x1');
ylabel('x2');
zlabel('z');

subplot(1,2,2);
surf(X1, X2, z2);
title('Rosenbrock函数 - surf图');
xlabel('x1');
ylabel('x2');
zlabel('z');
colormap(hot);
sgtitle('f2 = 100*(x2-x1^2)^2 + (x1-1)^2');
