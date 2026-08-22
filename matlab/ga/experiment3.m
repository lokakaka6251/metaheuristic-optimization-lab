clc;
clear;
close all;

function y = sphere_func(x)
    y = x(1)^2 + x(2)^2;
end

nvars = 2;
LB = [-10, -10];
UB = [10, 10];

options = optimoptions('ga', ...
    'PopulationSize', 50, ...
    'MaxGenerations', 100, ...
    'PlotFcn', @gaplotbestf, ...
    'Display', 'iter');

[x, fval] = ga(@sphere_func, nvars, [], [], [], [], LB, UB, [], options);

fprintf('\n优化结果：\n');
fprintf('x1 = %.6f\n', x(1));
fprintf('x2 = %.6f\n', x(2));
fprintf('Sphere函数最小值：f = %.6f\n', fval);

figure('Name','GA迭代图 - 优化结果', 'Position', [100 100 800 600]);
subplot(1,2,1);
fcontour(@(x1,x2) x1.^2 + x2.^2, [-10 10 -10 10]);
hold on;
plot(x(1), x(2), 'ro', 'MarkerSize', 10, 'DisplayName', '最优解');
title('Sphere函数等高线图');
xlabel('x1');
ylabel('x2');
legend;
grid on;

subplot(1,2,2);
fmesh(@(x1,x2) x1.^2 + x2.^2, [-10 10 -10 10]);
hold on;
scatter3(x(1), x(2), fval, 100, 'r', 'filled', 'DisplayName', '最优解');
title('Sphere函数三维图');
xlabel('x1');
ylabel('x2');
zlabel('f(x)');
legend;
grid on;
