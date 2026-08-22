
%% MATLAB矩阵操作实验

clc;
clear;
close all;

fprintf('=== MATLAB矩阵操作实验开始 ===\n\n');

%% 任务1：随机生成行矩阵，使用sum、prod、mean、median操作
fprintf('--- 任务1：随机行矩阵操作 ---\n');
row_matrix = rand(1, 5);
fprintf('随机行矩阵:\n');
disp(row_matrix);

s1_sum = sum(row_matrix);
s1_prod = prod(row_matrix);
s1_mean = mean(row_matrix);
s1_median = median(row_matrix);

fprintf('sum: %f\n', s1_sum);
fprintf('prod: %f\n', s1_prod);
fprintf('mean: %f\n', s1_mean);
fprintf('median: %f\n', s1_median);
fprintf('\n');

%% 任务2：随机生成列矩阵，使用sum、prod、mean、median操作
fprintf('--- 任务2：随机列矩阵操作 ---\n');
col_matrix = rand(5, 1);
fprintf('随机列矩阵:\n');
disp(col_matrix);

s2_sum = sum(col_matrix);
s2_prod = prod(col_matrix);
s2_mean = mean(col_matrix);
s2_median = median(col_matrix);

fprintf('sum: %f\n', s2_sum);
fprintf('prod: %f\n', s2_prod);
fprintf('mean: %f\n', s2_mean);
fprintf('median: %f\n', s2_median);
fprintf('\n');

%% 任务3：随机生成3X4矩阵，使用sum、prod、mean、median操作
fprintf('--- 任务3：3X4矩阵操作 ---\n');
matrix34 = rand(3, 4);
fprintf('3X4矩阵:\n');
disp(matrix34);

s3_sum_row = sum(matrix34, 2);
s3_sum_col = sum(matrix34, 1);
s3_prod_row = prod(matrix34, 2);
s3_prod_col = prod(matrix34, 1);
s3_mean_row = mean(matrix34, 2);
s3_mean_col = mean(matrix34, 1);
s3_median_row = median(matrix34, 2);
s3_median_col = median(matrix34, 1);

fprintf('按行sum:\n');
disp(s3_sum_row);
fprintf('按列sum:\n');
disp(s3_sum_col);
fprintf('按行prod:\n');
disp(s3_prod_row);
fprintf('按列prod:\n');
disp(s3_prod_col);
fprintf('按行mean:\n');
disp(s3_mean_row);
fprintf('按列mean:\n');
disp(s3_mean_col);
fprintf('按行median:\n');
disp(s3_median_row);
fprintf('按列median:\n');
disp(s3_median_col);
fprintf('\n');

%% 任务4：随机生成4X3矩阵，使用sum、prod、mean、median操作
fprintf('--- 任务4：4X3矩阵操作 ---\n');
matrix43 = rand(4, 3);
fprintf('4X3矩阵:\n');
disp(matrix43);

s4_sum_row = sum(matrix43, 2);
s4_sum_col = sum(matrix43, 1);
s4_prod_row = prod(matrix43, 2);
s4_prod_col = prod(matrix43, 1);
s4_mean_row = mean(matrix43, 2);
s4_mean_col = mean(matrix43, 1);
s4_median_row = median(matrix43, 2);
s4_median_col = median(matrix43, 1);

fprintf('按行sum:\n');
disp(s4_sum_row);
fprintf('按列sum:\n');
disp(s4_sum_col);
fprintf('按行prod:\n');
disp(s4_prod_row);
fprintf('按列prod:\n');
disp(s4_prod_col);
fprintf('按行mean:\n');
disp(s4_mean_row);
fprintf('按列mean:\n');
disp(s4_mean_col);
fprintf('按行median:\n');
disp(s4_median_row);
fprintf('按列median:\n');
disp(s4_median_col);
fprintf('\n');

%% 任务5：元胞数组封装与可视化
fprintf('--- 任务5：元胞数组 ---\n');

cell1x4 = {row_matrix, col_matrix, matrix34, matrix43};
cell4x1 = {row_matrix; col_matrix; matrix34; matrix43};
cell2x2 = {row_matrix, col_matrix; matrix34, matrix43};

fprintf('1X4元胞数组:\n');
celldisp(cell1x4);

fprintf('\n4X1元胞数组:\n');
celldisp(cell4x1);

fprintf('\n2X2元胞数组:\n');
celldisp(cell2x2);

figure;
for i = 1:4
    subplot(1, 4, i);
    data = cell1x4{i};
    imagesc(data);
    title(['Matrix', num2str(i)]);
    colorbar;
end
annotation('textbox', [0.4, 0.95, 0.2, 0.05], 'String', '1X4 元胞数组', 'EdgeColor', 'none', 'FontSize', 12, 'FontWeight', 'bold');

figure;
for i = 1:4
    subplot(4, 1, i);
    data = cell4x1{i};
    imagesc(data);
    title(['Matrix', num2str(i)]);
    colorbar;
end
annotation('textbox', [0.4, 0.95, 0.2, 0.05], 'String', '4X1 元胞数组', 'EdgeColor', 'none', 'FontSize', 12, 'FontWeight', 'bold');

figure;
counter = 1;
for i = 1:2
    for j = 1:2
        subplot(2, 2, counter);
        data = cell2x2{i, j};
        imagesc(data);
        title(['Matrix', num2str(counter)]);
        colorbar;
        counter = counter + 1;
    end
end
annotation('textbox', [0.4, 0.95, 0.2, 0.05], 'String', '2X2 元胞数组', 'EdgeColor', 'none', 'FontSize', 12, 'FontWeight', 'bold');
fprintf('\n');

%% 任务6：展示函数功能
fprintf('--- 任务6：函数帮助 ---\n');

fprintf('\n=== reshape 函数 ===\n');
help reshape

fprintf('\n=== sub2ind 函数 ===\n');
help sub2ind

fprintf('\n=== ind2sub 函数 ===\n');
help ind2sub

fprintf('\n=== mapminmax 函数 ===\n');
help mapminmax

fprintf('\n--- reshape 示例代码 ---\n');
A = 1:12;
B = reshape(A, 3, 4);
fprintf('原始数组: ');
disp(A);
fprintf('reshape为3X4:\n');
disp(B);

fprintf('\n--- sub2ind 和 ind2sub 示例代码 ---\n');
M = magic(4);
fprintf('4X4魔方阵:\n');
disp(M);
idx = sub2ind(size(M), 2, 3);
fprintf('第2行第3列的线性索引: %d\n', idx);
[row, col] = ind2sub(size(M), 7);
fprintf('线性索引7对应的位置: 行%d, 列%d\n', row, col);

fprintf('\n--- mapminmax 示例代码 ---\n');
X = rand(1, 10);
fprintf('原始数据: ');
disp(X);
[Y, PS] = mapminmax(X);
fprintf('归一化数据: ');
disp(Y);
fprintf('\n');

%% 任务7：[-3,3]区间生成10X5矩阵，调用funsphere函数
fprintf('--- 任务7：funsphere函数计算 ---\n');
matrix105 = -3 + 6*rand(10, 5);
fprintf('10X5矩阵:\n');
disp(matrix105);

f_values = zeros(10, 1);
for i = 1:10
    f_values(i) = funsphere(matrix105(i, :));
end

fprintf('每行的目标函数值:\n');
disp(f_values);

fprintf('\n=== 实验结束 ===\n');
