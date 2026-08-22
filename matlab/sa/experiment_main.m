clear; clc; close all;

dim = 2;
max_iter = 500;
sphere_bounds = [-5.12, 5.12; -5.12, 5.12];
rosenbrock_bounds = [-2, 2; -2, 2];
ackley_bounds = [-32.768, 32.768; -32.768, 32.768];

disp('========================================');
disp(' 模拟退火算法实验 - Sphere / Rosenbrock / Ackley');
disp('========================================');

disp(' ');
disp('=== 第一部分：函数三维图 ===');

[Xs, Ys] = meshgrid(-5.12:0.1:5.12, -5.12:0.1:5.12);
Zs = Xs.^2 + Ys.^2;

[Xr, Yr] = meshgrid(-2:0.05:2, -2:0.05:2);
Zr = zeros(size(Xr));
for i = 1:size(Xr, 1)
    for j = 1:size(Xr, 2)
        Zr(i, j) = rosenbrock([Xr(i, j), Yr(i, j)]);
    end
end

[Xa, Ya] = meshgrid(-32.768:0.5:32.768, -32.768:0.5:32.768);
Za = zeros(size(Xa));
for i = 1:size(Xa, 1)
    for j = 1:size(Xa, 2)
        Za(i, j) = ackley([Xa(i, j), Ya(i, j)]);
    end
end

figure('Name', '函数三维图', 'Position', [100, 100, 1500, 500]);
set(gcf, 'Color', 'w');

subplot(1, 3, 1);
mesh(Xs, Ys, Zs);
xlabel('x1', 'FontSize', 11, 'FontName', 'Times New Roman');
ylabel('x2', 'FontSize', 11, 'FontName', 'Times New Roman');
zlabel('f(x1,x2)', 'FontSize', 11, 'FontName', 'Times New Roman');
title('(a) Sphere', 'FontSize', 12, 'FontName', 'SimHei');
grid on;

subplot(1, 3, 2);
mesh(Xr, Yr, Zr);
xlabel('x1', 'FontSize', 11, 'FontName', 'Times New Roman');
ylabel('x2', 'FontSize', 11, 'FontName', 'Times New Roman');
zlabel('f(x1,x2)', 'FontSize', 11, 'FontName', 'Times New Roman');
title('(b) Rosenbrock', 'FontSize', 12, 'FontName', 'SimHei');
grid on;

subplot(1, 3, 3);
mesh(Xa, Ya, Za);
xlabel('x1', 'FontSize', 11, 'FontName', 'Times New Roman');
ylabel('x2', 'FontSize', 11, 'FontName', 'Times New Roman');
zlabel('f(x1,x2)', 'FontSize', 11, 'FontName', 'Times New Roman');
title('(c) Ackley', 'FontSize', 12, 'FontName', 'SimHei');
grid on;

saveas(gcf, '图1_函数三维图.tif');
disp('图1_函数三维图.tif 已保存');

disp(' ');
disp('=== 第二部分：单次运行迭代图 ===');

[~, ~, sa_sphere_history] = sa(@sphere, dim, sphere_bounds, max_iter);
[~, ~, fast_sa_sphere_history] = fast_sa(@sphere, dim, sphere_bounds, max_iter);
[~, ~, sa_rosen_history] = sa(@rosenbrock, dim, rosenbrock_bounds, max_iter);
[~, ~, fast_sa_rosen_history] = fast_sa(@rosenbrock, dim, rosenbrock_bounds, max_iter);
[~, ~, sa_ackley_history] = sa(@ackley, dim, ackley_bounds, max_iter);
[~, ~, fast_sa_ackley_history] = fast_sa(@ackley, dim, ackley_bounds, max_iter);

figure('Name', '单次迭代图', 'Position', [100, 100, 1500, 500]);
set(gcf, 'Color', 'w');

subplot(1, 3, 1);
set(gca, 'FontSize', 11, 'FontName', 'Times New Roman');
semilogy(1:max_iter, sa_sphere_history, 'r-', 'LineWidth', 2.5, 'Color', [0.85, 0.33, 0.10]);
hold on;
semilogy(1:max_iter, fast_sa_sphere_history, 'b-', 'LineWidth', 2.5, 'Color', [0.00, 0.45, 0.74]);
xlabel('迭代次数', 'FontSize', 11, 'FontName', 'SimHei');
ylabel('最优值(log)', 'FontSize', 11, 'FontName', 'SimHei');
title('(a) Sphere', 'FontSize', 12, 'FontName', 'SimHei');
legend('SA', 'Fast-SA', 'FontSize', 10, 'Location', 'northeast');
grid on;
set(gca, 'GridLineStyle', '--', 'GridAlpha', 0.3);

subplot(1, 3, 2);
set(gca, 'FontSize', 11, 'FontName', 'Times New Roman');
semilogy(1:max_iter, sa_rosen_history, 'r-', 'LineWidth', 2.5, 'Color', [0.85, 0.33, 0.10]);
hold on;
semilogy(1:max_iter, fast_sa_rosen_history, 'b-', 'LineWidth', 2.5, 'Color', [0.00, 0.45, 0.74]);
xlabel('迭代次数', 'FontSize', 11, 'FontName', 'SimHei');
ylabel('最优值(log)', 'FontSize', 11, 'FontName', 'SimHei');
title('(b) Rosenbrock', 'FontSize', 12, 'FontName', 'SimHei');
legend('SA', 'Fast-SA', 'FontSize', 10, 'Location', 'northeast');
grid on;
set(gca, 'GridLineStyle', '--', 'GridAlpha', 0.3);

subplot(1, 3, 3);
set(gca, 'FontSize', 11, 'FontName', 'Times New Roman');
semilogy(1:max_iter, sa_ackley_history, 'r-', 'LineWidth', 2.5, 'Color', [0.85, 0.33, 0.10]);
hold on;
semilogy(1:max_iter, fast_sa_ackley_history, 'b-', 'LineWidth', 2.5, 'Color', [0.00, 0.45, 0.74]);
xlabel('迭代次数', 'FontSize', 11, 'FontName', 'SimHei');
ylabel('最优值(log)', 'FontSize', 11, 'FontName', 'SimHei');
title('(c) Ackley', 'FontSize', 12, 'FontName', 'SimHei');
legend('SA', 'Fast-SA', 'FontSize', 10, 'Location', 'northeast');
grid on;
set(gca, 'GridLineStyle', '--', 'GridAlpha', 0.3);

saveas(gcf, '图2_SA和Fast-SA优化三函数单次迭代图.tif');
disp('图2_SA和Fast-SA优化三函数单次迭代图.tif 已保存');

disp(' ');
disp('=== 第三部分：30次运行统计分析 ===');

sa_sphere_results = zeros(30, 1);
fast_sa_sphere_results = zeros(30, 1);
sa_rosen_results = zeros(30, 1);
fast_sa_rosen_results = zeros(30, 1);
sa_ackley_results = zeros(30, 1);
fast_sa_ackley_results = zeros(30, 1);

sa_sphere_all_history = zeros(30, max_iter);
fast_sa_sphere_all_history = zeros(30, max_iter);
sa_rosen_all_history = zeros(30, max_iter);
fast_sa_rosen_all_history = zeros(30, max_iter);
sa_ackley_all_history = zeros(30, max_iter);
fast_sa_ackley_all_history = zeros(30, max_iter);

for run = 1:30
    [~, sa_sphere_results(run), sa_sphere_all_history(run, :)] = sa(@sphere, dim, sphere_bounds, max_iter);
    [~, fast_sa_sphere_results(run), fast_sa_sphere_all_history(run, :)] = fast_sa(@sphere, dim, sphere_bounds, max_iter);
    [~, sa_rosen_results(run), sa_rosen_all_history(run, :)] = sa(@rosenbrock, dim, rosenbrock_bounds, max_iter);
    [~, fast_sa_rosen_results(run), fast_sa_rosen_all_history(run, :)] = fast_sa(@rosenbrock, dim, rosenbrock_bounds, max_iter);
    [~, sa_ackley_results(run), sa_ackley_all_history(run, :)] = sa(@ackley, dim, ackley_bounds, max_iter);
    [~, fast_sa_ackley_results(run), fast_sa_ackley_all_history(run, :)] = fast_sa(@ackley, dim, ackley_bounds, max_iter);
    fprintf('第 %d/30 次运行完成\n', run);
end

sa_sphere_mean = mean(sa_sphere_results);
sa_sphere_var_val = var(sa_sphere_results);
fast_sa_sphere_mean = mean(fast_sa_sphere_results);
fast_sa_sphere_var_val = var(fast_sa_sphere_results);

sa_rosen_mean = mean(sa_rosen_results);
sa_rosen_var_val = var(sa_rosen_results);
fast_sa_rosen_mean = mean(fast_sa_rosen_results);
fast_sa_rosen_var_val = var(fast_sa_rosen_results);

sa_ackley_mean = mean(sa_ackley_results);
sa_ackley_var_val = var(sa_ackley_results);
fast_sa_ackley_mean = mean(fast_sa_ackley_results);
fast_sa_ackley_var_val = var(fast_sa_ackley_results);

fprintf('\n统计结果表\n');
fprintf('算法\t\tSphere均值\tSphere方差\tRosenbrock均值\tRosenbrock方差\tAckley均值\tAckley方差\n');
fprintf('SA\t\t%.6f\t\t%.6f\t\t%.6f\t\t%.6f\t\t%.6f\t\t%.6f\n', sa_sphere_mean, sa_sphere_var_val, sa_rosen_mean, sa_rosen_var_val, sa_ackley_mean, sa_ackley_var_val);
fprintf('Fast-SA\t\t%.6f\t\t%.6f\t\t%.6f\t\t%.6f\t\t%.6f\t\t%.6f\n', fast_sa_sphere_mean, fast_sa_sphere_var_val, fast_sa_rosen_mean, fast_sa_rosen_var_val, fast_sa_ackley_mean, fast_sa_ackley_var_val);

try
    word = actxserver('Word.Application');
    doc = word.Documents.Add;
    selection = word.Selection;

    selection.Font.Name = 'SimHei';
    selection.Font.Size = 14;
    selection.Font.Bold = 1;
    selection.TypeText('统计结果表（30次独立运行）');
    selection.TypeParagraph;
    selection.Font.Bold = 0;
    selection.Font.Size = 10.5;
    selection.Font.Name = 'Times New Roman';
    selection.TypeParagraph;

    table_data = {
        '算法', 'Sphere均值', 'Sphere方差', 'Rosenbrock均值', 'Rosenbrock方差', 'Ackley均值', 'Ackley方差';
        'SA', sprintf('%.6f', sa_sphere_mean), sprintf('%.6f', sa_sphere_var_val), sprintf('%.6f', sa_rosen_mean), sprintf('%.6f', sa_rosen_var_val), sprintf('%.6f', sa_ackley_mean), sprintf('%.6f', sa_ackley_var_val);
        'Fast-SA', sprintf('%.6f', fast_sa_sphere_mean), sprintf('%.6f', fast_sa_sphere_var_val), sprintf('%.6f', fast_sa_rosen_mean), sprintf('%.6f', fast_sa_rosen_var_val), sprintf('%.6f', fast_sa_ackley_mean), sprintf('%.6f', fast_sa_ackley_var_val);
    };

    n_rows = size(table_data, 1);
    n_cols = size(table_data, 2);
    word_table = doc.Tables.Add(selection.Range, n_rows, n_cols);
    word_table.Borders.Enable = 1;

    for i = 1:n_rows
        for j = 1:n_cols
            cell_range = word_table.Cell(i, j).Range;
            cell_range.Text = table_data{i, j};
            cell_range.Font.Size = 10.5;
            if i == 1
                cell_range.Font.Bold = 1;
                cell_range.ParagraphFormat.Alignment = 1;
            else
                cell_range.Font.Bold = 0;
                cell_range.ParagraphFormat.Alignment = 1;
            end
            if j == 1
                cell_range.Font.Name = 'SimHei';
            else
                cell_range.Font.Name = 'Times New Roman';
            end
        end
    end

    doc.SaveAs2(fullfile(pwd, '表1_统计结果.docx'), 16);
    doc.Close(false);
    word.Quit;
    delete(word);
    clear word doc selection word_table;
    disp('表1_统计结果.docx 已保存');
catch ME
    warning('Word导出失败：%s。使用RTF替代方案。', ME.message);
    write_stats_rtf(sa_sphere_mean, sa_sphere_var_val, ...
        sa_rosen_mean, sa_rosen_var_val, ...
        sa_ackley_mean, sa_ackley_var_val, ...
        fast_sa_sphere_mean, fast_sa_sphere_var_val, ...
        fast_sa_rosen_mean, fast_sa_rosen_var_val, ...
        fast_sa_ackley_mean, fast_sa_ackley_var_val);
end

sa_sphere_avg_history = mean(sa_sphere_all_history, 1);
fast_sa_sphere_avg_history = mean(fast_sa_sphere_all_history, 1);
sa_rosen_avg_history = mean(sa_rosen_all_history, 1);
fast_sa_rosen_avg_history = mean(fast_sa_rosen_all_history, 1);
sa_ackley_avg_history = mean(sa_ackley_all_history, 1);
fast_sa_ackley_avg_history = mean(fast_sa_ackley_all_history, 1);

figure('Name', '30次平均迭代图', 'Position', [100, 100, 1500, 500]);
set(gcf, 'Color', 'w');

subplot(1, 3, 1);
set(gca, 'FontSize', 11, 'FontName', 'Times New Roman');
semilogy(1:max_iter, sa_sphere_avg_history, 'r-', 'LineWidth', 2.5, 'Color', [0.85, 0.33, 0.10]);
hold on;
semilogy(1:max_iter, fast_sa_sphere_avg_history, 'b-', 'LineWidth', 2.5, 'Color', [0.00, 0.45, 0.74]);
xlabel('迭代次数', 'FontSize', 11, 'FontName', 'SimHei');
ylabel('平均最优值(log)', 'FontSize', 11, 'FontName', 'SimHei');
title('(a) Sphere', 'FontSize', 12, 'FontName', 'SimHei');
legend('SA', 'Fast-SA', 'FontSize', 10, 'Location', 'northeast');
grid on;
set(gca, 'GridLineStyle', '--', 'GridAlpha', 0.3);

subplot(1, 3, 2);
set(gca, 'FontSize', 11, 'FontName', 'Times New Roman');
semilogy(1:max_iter, sa_rosen_avg_history, 'r-', 'LineWidth', 2.5, 'Color', [0.85, 0.33, 0.10]);
hold on;
semilogy(1:max_iter, fast_sa_rosen_avg_history, 'b-', 'LineWidth', 2.5, 'Color', [0.00, 0.45, 0.74]);
xlabel('迭代次数', 'FontSize', 11, 'FontName', 'SimHei');
ylabel('平均最优值(log)', 'FontSize', 11, 'FontName', 'SimHei');
title('(b) Rosenbrock', 'FontSize', 12, 'FontName', 'SimHei');
legend('SA', 'Fast-SA', 'FontSize', 10, 'Location', 'northeast');
grid on;
set(gca, 'GridLineStyle', '--', 'GridAlpha', 0.3);

subplot(1, 3, 3);
set(gca, 'FontSize', 11, 'FontName', 'Times New Roman');
semilogy(1:max_iter, sa_ackley_avg_history, 'r-', 'LineWidth', 2.5, 'Color', [0.85, 0.33, 0.10]);
hold on;
semilogy(1:max_iter, fast_sa_ackley_avg_history, 'b-', 'LineWidth', 2.5, 'Color', [0.00, 0.45, 0.74]);
xlabel('迭代次数', 'FontSize', 11, 'FontName', 'SimHei');
ylabel('平均最优值(log)', 'FontSize', 11, 'FontName', 'SimHei');
title('(c) Ackley', 'FontSize', 12, 'FontName', 'SimHei');
legend('SA', 'Fast-SA', 'FontSize', 10, 'Location', 'northeast');
grid on;
set(gca, 'GridLineStyle', '--', 'GridAlpha', 0.3);

saveas(gcf, '图3_SA和Fast-SA优化三函数30次平均迭代图.tif');
disp('图3_SA和Fast-SA优化三函数30次平均迭代图.tif 已保存');

disp(' ');
disp('========================================');
disp(' 所有实验完成！');
disp('========================================');
