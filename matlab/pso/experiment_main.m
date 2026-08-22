clear; clc; close all;

dim = 2;
max_iter = 100;
swarm_size = 30;
griewank_bounds = [-6, 6; -6, 6];
rastrigin_bounds = [-5.12, 5.12; -5.12, 5.12];

figure('Name', 'Griewank三维图');
[X, Y] = meshgrid(-6:0.1:6, -6:0.1:6);
Z = zeros(size(X));
for i = 1:size(X, 1)
    for j = 1:size(X, 2)
        Z(i, j) = griewank([X(i, j), Y(i, j)]);
    end
end
mesh(X, Y, Z);
xlabel('x1');
ylabel('x2');
zlabel('f(x1, x2)');
title('Griewank Function');
grid on;
saveas(gcf, '图1_Griewank三维图.tif');
disp('图1_Griewank三维图.tif 已保存');

figure('Name', 'Rastrigin三维图');
[X, Y] = meshgrid(-5.12:0.1:5.12, -5.12:0.1:5.12);
Z = zeros(size(X));
for i = 1:size(X, 1)
    for j = 1:size(X, 2)
        Z(i, j) = rastrigin([X(i, j), Y(i, j)]);
    end
end
mesh(X, Y, Z);
xlabel('x1');
ylabel('x2');
zlabel('f(x1, x2)');
title('Rastrigin Function');
grid on;
saveas(gcf, '图2_Rastrigin三维图.tif');
disp('图2_Rastrigin三维图.tif 已保存');

[~, ~, pso_griewank_history] = pso(@griewank, dim, griewank_bounds, max_iter, swarm_size);
[~, ~, lpso_griewank_history] = lpso(@griewank, dim, griewank_bounds, max_iter, swarm_size);

figure('Name', 'PSO和LPSO优化Griewank迭代图', 'Position', [100, 100, 800, 600]);
set(gca, 'FontSize', 12, 'FontName', 'Times New Roman');
semilogy(1:max_iter, pso_griewank_history, 'r-', 'LineWidth', 2.5, 'Color', [0.85, 0.33, 0.10]);
hold on;
semilogy(1:max_iter, lpso_griewank_history, 'b-', 'LineWidth', 2.5, 'Color', [0.00, 0.45, 0.74]);
xlabel('迭代次数', 'FontSize', 14, 'FontName', 'SimHei');
ylabel('最优值(log)', 'FontSize', 14, 'FontName', 'SimHei');
title('PSO和LPSO优化Griewank', 'FontSize', 16, 'FontName', 'SimHei');
legend('PSO', 'LPSO', 'FontSize', 12, 'Location', 'northeast');
grid on;
set(gca, 'GridLineStyle', '--', 'GridAlpha', 0.3);
set(gcf, 'Color', 'w');
saveas(gcf, '图3_PSO和LPSO优化Griewank迭代图.tif');
disp('图3_PSO和LPSO优化Griewank迭代图.tif 已保存');

figure('Name', 'PSO和LPSO优化Rastrigin迭代图', 'Position', [100, 100, 800, 600]);
pso_rast_all = zeros(30, max_iter);
lpso_rast_all = zeros(30, max_iter);
for run = 1:30
    [~, ~, pso_rast_history] = pso(@rastrigin, dim, rastrigin_bounds, max_iter, swarm_size);
    [~, ~, lpso_rast_history] = lpso(@rastrigin, dim, rastrigin_bounds, max_iter, swarm_size);
    
    pso_rast_all(run, :) = pso_rast_history';
    lpso_rast_all(run, :) = lpso_rast_history';
end
set(gca, 'FontSize', 12, 'FontName', 'Times New Roman');
semilogy(1:max_iter, pso_rast_all(30, :), 'r-', 'LineWidth', 2.5, 'Color', [0.85, 0.33, 0.10]);
hold on;
semilogy(1:max_iter, lpso_rast_all(30, :), 'b-', 'LineWidth', 2.5, 'Color', [0.00, 0.45, 0.74]);
xlabel('迭代次数', 'FontSize', 14, 'FontName', 'SimHei');
ylabel('最优值(log)', 'FontSize', 14, 'FontName', 'SimHei');
title('PSO和LPSO优化Rastrigin（第30次运行）', 'FontSize', 16, 'FontName', 'SimHei');
legend('PSO', 'LPSO', 'FontSize', 12, 'Location', 'northeast');
grid on;
set(gca, 'GridLineStyle', '--', 'GridAlpha', 0.3);
set(gcf, 'Color', 'w');
saveas(gcf, '图4_PSO和LPSO优化Rastrigin迭代图.tif');
disp('图4_PSO和LPSO优化Rastrigin迭代图.tif 已保存');

pso_griewank_results = zeros(30, 1);
lpso_griewank_results = zeros(30, 1);
pso_rastrigin_results = zeros(30, 1);
lpso_rastrigin_results = zeros(30, 1);

pso_griewank_all_history = zeros(30, max_iter);
lpso_griewank_all_history = zeros(30, max_iter);
pso_rastrigin_all_history = zeros(30, max_iter);
lpso_rastrigin_all_history = zeros(30, max_iter);

for run = 1:30
    [~, pso_griewank_results(run), pso_griewank_all_history(run, :)] = pso(@griewank, dim, griewank_bounds, max_iter, swarm_size);
    [~, lpso_griewank_results(run), lpso_griewank_all_history(run, :)] = lpso(@griewank, dim, griewank_bounds, max_iter, swarm_size);
    [~, pso_rastrigin_results(run), pso_rastrigin_all_history(run, :)] = pso(@rastrigin, dim, rastrigin_bounds, max_iter, swarm_size);
    [~, lpso_rastrigin_results(run), lpso_rastrigin_all_history(run, :)] = lpso(@rastrigin, dim, rastrigin_bounds, max_iter, swarm_size);
end

fprintf('统计结果表\n');
fprintf('算法\t\tGriewank均值\tGriewank方差\tRastrigin均值\tRastrigin方差\n');

pso_griewank_mean = mean(pso_griewank_results);
pso_griewank_var = var(pso_griewank_results);
pso_rastrigin_mean = mean(pso_rastrigin_results);
pso_rastrigin_var = var(pso_rastrigin_results);

lpso_griewank_mean = mean(lpso_griewank_results);
lpso_griewank_var = var(lpso_griewank_results);
lpso_rastrigin_mean = mean(lpso_rastrigin_results);
lpso_rastrigin_var = var(lpso_rastrigin_results);

fprintf('PSO\t\t%.6f\t\t%.6f\t\t%.6f\t\t%.6f\n', pso_griewank_mean, pso_griewank_var, pso_rastrigin_mean, pso_rastrigin_var);
fprintf('LPSO\t\t%.6f\t\t%.6f\t\t%.6f\t\t%.6f\n', lpso_griewank_mean, lpso_griewank_var, lpso_rastrigin_mean, lpso_rastrigin_var);

stats_file = fopen('表1_统计结果.txt', 'w');
fprintf(stats_file, '统计结果表\n');
fprintf(stats_file, '算法\t\tGriewank均值\tGriewank方差\tRastrigin均值\tRastrigin方差\n');
fprintf(stats_file, 'PSO\t\t%.6f\t\t%.6f\t\t%.6f\t\t%.6f\n', pso_griewank_mean, pso_griewank_var, pso_rastrigin_mean, pso_rastrigin_var);
fprintf(stats_file, 'LPSO\t\t%.6f\t\t%.6f\t\t%.6f\t\t%.6f\n', lpso_griewank_mean, lpso_griewank_var, lpso_rastrigin_mean, lpso_rastrigin_var);
fclose(stats_file);
disp('表1_统计结果.txt 已保存');

pso_griewank_avg_history = mean(pso_griewank_all_history, 1);
lpso_griewank_avg_history = mean(lpso_griewank_all_history, 1);

figure('Name', 'PSO和LPSO在Griewank上30次平均迭代图', 'Position', [100, 100, 800, 600]);
set(gca, 'FontSize', 12, 'FontName', 'Times New Roman');
semilogy(1:max_iter, pso_griewank_avg_history, 'r-', 'LineWidth', 2.5, 'Color', [0.85, 0.33, 0.10]);
hold on;
semilogy(1:max_iter, lpso_griewank_avg_history, 'b-', 'LineWidth', 2.5, 'Color', [0.00, 0.45, 0.74]);
xlabel('迭代次数', 'FontSize', 14, 'FontName', 'SimHei');
ylabel('平均最优值(log)', 'FontSize', 14, 'FontName', 'SimHei');
title('PSO和LPSO在Griewank上30次平均迭代图', 'FontSize', 16, 'FontName', 'SimHei');
legend('PSO', 'LPSO', 'FontSize', 12, 'Location', 'northeast');
grid on;
set(gca, 'GridLineStyle', '--', 'GridAlpha', 0.3);
set(gcf, 'Color', 'w');
saveas(gcf, '图5_PSO和LPSO在Griewank上30次平均迭代图.tif');
disp('图5_PSO和LPSO在Griewank上30次平均迭代图.tif 已保存');

pso_rastrigin_avg_history = mean(pso_rastrigin_all_history, 1);
lpso_rastrigin_avg_history = mean(lpso_rastrigin_all_history, 1);

figure('Name', 'PSO和LPSO在Rastrigin上30次平均迭代图', 'Position', [100, 100, 800, 600]);
set(gca, 'FontSize', 12, 'FontName', 'Times New Roman');
semilogy(1:max_iter, pso_rastrigin_avg_history, 'r-', 'LineWidth', 2.5, 'Color', [0.85, 0.33, 0.10]);
hold on;
semilogy(1:max_iter, lpso_rastrigin_avg_history, 'b-', 'LineWidth', 2.5, 'Color', [0.00, 0.45, 0.74]);
xlabel('迭代次数', 'FontSize', 14, 'FontName', 'SimHei');
ylabel('平均最优值(log)', 'FontSize', 14, 'FontName', 'SimHei');
title('PSO和LPSO在Rastrigin上30次平均迭代图', 'FontSize', 16, 'FontName', 'SimHei');
legend('PSO', 'LPSO', 'FontSize', 12, 'Location', 'northeast');
grid on;
set(gca, 'GridLineStyle', '--', 'GridAlpha', 0.3);
set(gcf, 'Color', 'w');
saveas(gcf, '图6_PSO和LPSO在Rastrigin上30次平均迭代图.tif');
disp('图6_PSO和LPSO在Rastrigin上30次平均迭代图.tif 已保存');

disp('所有实验完成！');