% main_experiment.m - Main experiment script
% Runs SA, PSO, GA, CLPSO on 7 benchmark functions
% Saves results, convergence curves, and statistics
% Experiment settings follow the requirements:
%   - Dimension: 30
%   - Population size: 100
%   - Max iterations: 1000
%   - Independent runs: 30
%   - 4 algorithms: SA, PSO, GA, CLPSO
%   - 7 test functions from CLPSO paper

clear; clc; close all;
rng('default');
rng('shuffle');

addpath(pwd);

% ============================================================
% Experiment Configuration
% ============================================================
dim = 30;           % Problem dimension (30-D as per CLPSO paper)
pop_size = 100;     % Population size
max_iter = 1000;    % Maximum iterations per run
num_runs = 30;      % Number of independent runs

% Function settings: 7 test functions from CLPSO paper (Groups A & B)
% f1: Sphere (Unimodal)
% f2: Rosenbrock (Simple Multimodal)
% f3: Ackley (Unrotated Multimodal)
% f4: Griewank (Unrotated Multimodal)
% f5: Weierstrass (Unrotated Multimodal)
% f6: Rastrigin (Unrotated Multimodal)
% f7: Noncontinuous Rastrigin (Unrotated Multimodal)
func_names = {'f1_sphere', 'f2_rosenbrock', 'f3_ackley', 'f4_griewank', ...
              'f5_weierstrass', 'f6_rastrigin', 'f7_noncont_rastrigin'};
func_handles = {@f1_sphere, @f2_rosenbrock, @f3_ackley, @f4_griewank, ...
                @f5_weierstrass, @f6_rastrigin, @f7_noncont_rastrigin};
func_ranges = [100, 30, 32, 600, 0.5, 5.12, 5.12];
func_display = {'Sphere', 'Rosenbrock', 'Ackley', 'Griewank', ...
                'Weierstrass', 'Rastrigin', 'Noncont. Rastrigin'};

% Algorithm names
algo_names = {'SA', 'PSO', 'GA', 'CLPSO'};
num_algos = length(algo_names);
num_funcs = length(func_names);

% Output directory
out_dir = 'output';
if ~exist(out_dir, 'dir')
    mkdir(out_dir);
end

% ============================================================
% Run Experiments
% ============================================================
fprintf('========================================\n');
fprintf('智能优化算法实验 - 实验报告数据生成\n');
fprintf('========================================\n');
fprintf('维度 (D): %d\n', dim);
fprintf('种群规模: %d\n', pop_size);
fprintf('迭代次数: %d\n', max_iter);
fprintf('独立运行次数: %d\n', num_runs);
fprintf('测试函数: %d 个\n', num_funcs);
fprintf('优化算法: %s\n', strjoin(algo_names, ', '));
fprintf('========================================\n');

% results{f, a} = [num_runs x max_iter] convergence curves
results = cell(num_funcs, num_algos);
% final_best(f, a, r) = final best fitness for function f, algorithm a, run r
final_best = zeros(num_funcs, num_algos, num_runs);

total_experiments = num_funcs * num_algos * num_runs;
experiment_count = 0;

for f = 1:num_funcs
    fprintf('\n========== 函数 %d/%d: %s ==========\n', f, num_funcs, func_display{f});
    lb = -func_ranges(f);
    ub = func_ranges(f);
    
    for a = 1:num_algos
        fprintf('  运行 %s (%d/%d)...\n', algo_names{a}, a, num_algos);
        curves = zeros(num_runs, max_iter);
        
        for r = 1:num_runs
            % Different seed for each run (reproducible but varied)
            rng_seed = f * 10000 + a * 1000 + r;
            rng(rng_seed);
            
            switch algo_names{a}
                case 'SA'
                    [~, ~, curve] = SA(func_handles{f}, dim, lb, ub, max_iter, pop_size);
                case 'PSO'
                    [~, ~, curve] = PSO(func_handles{f}, dim, lb, ub, max_iter, pop_size);
                case 'GA'
                    [~, ~, curve] = GA(func_handles{f}, dim, lb, ub, max_iter, pop_size);
                case 'CLPSO'
                    [~, ~, curve] = CLPSO(func_handles{f}, dim, lb, ub, max_iter, pop_size);
            end
            
            curves(r, :) = curve;
            final_best(f, a, r) = curve(end);
            
            experiment_count = experiment_count + 1;
            if mod(r, 5) == 0
                fprintf('    运行 %d/%d 完成\n', r, num_runs);
            end
        end
        
        results{f, a} = curves;
        fprintf('  %s 完成 (均值: %.4e, 方差: %.4e)\n', ...
            algo_names{a}, mean(curves(:, end)), var(curves(:, end)));
    end
end

% ============================================================
% Save Raw Data
% ============================================================
fprintf('\n保存实验结果数据...\n');
save(fullfile(out_dir, 'experiment_results.mat'), 'results', 'final_best', ...
     'func_names', 'algo_names', 'dim', 'pop_size', 'max_iter', 'num_runs');

% ============================================================
% Generate Convergence Plots (TIF, 300 DPI)
% ============================================================
fprintf('\n========== 生成收敛曲线图 ==========\n');

for f = 1:num_funcs
    fprintf('  绘制 %s 收敛曲线...\n', func_display{f});
    
    h = figure('Visible', 'off', 'Position', [100, 100, 1000, 700]);
    set(gcf, 'Color', 'w');
    
    colors = {[0.85, 0.33, 0.10], [0.00, 0.45, 0.74], [0.47, 0.67, 0.19], [0.49, 0.18, 0.56]};
    line_styles = {'-', '--', '-.', ':'};
    
    hold on;
    for a = 1:num_algos
        curves = results{f, a};
        mean_curve = mean(curves, 1);
        semilogy(1:max_iter, mean_curve, line_styles{a}, 'Color', colors{a}, ...
                 'LineWidth', 2.5, 'DisplayName', algo_names{a});
    end
    hold off;
    
    xlabel('Iteration', 'FontSize', 13, 'FontName', 'Times New Roman');
    ylabel('Best Fitness Value (log scale)', 'FontSize', 13, 'FontName', 'Times New Roman');
    title(sprintf('Convergence Curves - %s (D=%d)', func_display{f}, dim), ...
          'FontSize', 15, 'FontWeight', 'bold', 'FontName', 'SimHei');
    legend('Location', 'northeast', 'FontSize', 12, 'FontName', 'Times New Roman');
    grid on;
    set(gca, 'GridLineStyle', '--', 'GridAlpha', 0.3);
    box on;
    
    % Save as TIF at 300 DPI
    filename = fullfile(out_dir, sprintf('%s_convergence.tif', func_names{f}));
    print(h, filename, '-dtiff', '-r300');
    fprintf('    已保存: %s\n', filename);
    close(h);
end

% ============================================================
% Generate Result Tables (Console Output and Text File)
% ============================================================
fprintf('\n========== 实验结果统计 ==========\n');

% Print to console
for f = 1:num_funcs
    fprintf('\n--- %s ---\n', func_display{f});
    fprintf('%-12s %-20s %-20s %-20s\n', 'Algorithm', 'Mean', 'Variance', 'Std Dev');
    fprintf('%-12s %-20s %-20s %-20s\n', '----------', '--------------------', '--------------------', '--------------------');
    
    for a = 1:num_algos
        vals = squeeze(final_best(f, a, :));
        mean_val = mean(vals);
        var_val = var(vals);
        std_val = std(vals);
        
        fprintf('%-12s %-20s %-20s %-20s\n', algo_names{a}, ...
                sprintf('%.2e', mean_val), sprintf('%.2e', var_val), sprintf('%.2e', std_val));
    end
end

% Save to text file
table_file = fullfile(out_dir, 'result_tables.txt');
fid = fopen(table_file, 'w');
fprintf(fid, '智能优化算法实验 - 结果统计表\n');
fprintf(fid, '=========================================\n');
fprintf(fid, '维度 (D): %d\n', dim);
fprintf(fid, '种群规模: %d\n', pop_size);
fprintf(fid, '最大迭代次数: %d\n', max_iter);
fprintf(fid, '独立运行次数: %d\n\n', num_runs);

for f = 1:num_funcs
    fprintf(fid, '\n--- %s ---\n', func_display{f});
    fprintf(fid, '%-12s %-20s %-20s %-20s\n', 'Algorithm', 'Mean', 'Variance', 'Std Dev');
    fprintf(fid, '%-12s %-20s %-20s %-20s\n', '----------', '--------------------', '--------------------', '--------------------');
    
    for a = 1:num_algos
        vals = squeeze(final_best(f, a, :));
        mean_val = mean(vals);
        var_val = var(vals);
        std_val = std(vals);
        
        fprintf(fid, '%-12s %-20s %-20s %-20s\n', algo_names{a}, ...
                sprintf('%.2e', mean_val), sprintf('%.2e', var_val), sprintf('%.2e', std_val));
    end
end
fclose(fid);
fprintf('\n结果已保存至: %s\n', table_file);

% ============================================================
% Summary
% ============================================================
fprintf('\n========================================\n');
fprintf('全部实验完成！\n');
fprintf('共完成 %d 组实验 (%d 函数 x %d 算法 x %d 次运行)\n', ...
    total_experiments, num_funcs, num_algos, num_runs);
fprintf('收敛曲线图已保存至: %s 目录\n', fullfile(pwd, out_dir));
fprintf('========================================\n');
