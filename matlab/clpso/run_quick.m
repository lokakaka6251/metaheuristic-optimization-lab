% 快速运行脚本 - 用于测试
% 与 run_all.m 功能相同，但使用较少的运行次数以便快速验证
% 完整实验请使用 run_all.m (30次独立运行)

clear; clc; close all;
rng('default');
rng('shuffle');

addpath(pwd);

fprintf('快速验证模式 - 3次运行\n\n');

% Step 1: Generate 3D plots
fprintf('步骤 1/3: 生成三维图\n');
generate_3d_plots();

% Step 2: Quick experiment
fprintf('\n步骤 2/3: 快速实验 (3次运行)\n');

dim = 30;
pop_size = 100;
max_iter = 1000;
num_runs = 3;

func_names = {'f1_sphere', 'f2_rosenbrock', 'f3_ackley', 'f4_griewank', ...
              'f5_weierstrass', 'f6_rastrigin', 'f7_noncont_rastrigin'};
func_handles = {@f1_sphere, @f2_rosenbrock, @f3_ackley, @f4_griewank, ...
                @f5_weierstrass, @f6_rastrigin, @f7_noncont_rastrigin};
func_ranges = [100, 30, 32, 600, 0.5, 5.12, 5.12];
func_display = {'Sphere', 'Rosenbrock', 'Ackley', 'Griewank', ...
                'Weierstrass', 'Rastrigin', 'Noncont. Rastrigin'};
algo_names = {'SA', 'PSO', 'GA', 'CLPSO'};
num_algos = length(algo_names);
num_funcs = length(func_names);

results = cell(num_funcs, num_algos);
final_best = zeros(num_funcs, num_algos, num_runs);

for f = 1:num_funcs
    fprintf('  函数 %d/%d: %s\n', f, num_funcs, func_display{f});
    lb = -func_ranges(f);
    ub = func_ranges(f);
    
    for a = 1:num_algos
        fprintf('    %s...\n', algo_names{a});
        curves = zeros(num_runs, max_iter);
        
        for r = 1:num_runs
            rng(f*10000 + a*1000 + r);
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
        end
        results{f, a} = curves;
        fprintf('      均值: %.4e, 方差: %.4e\n', mean(curves(:, end)), var(curves(:, end)));
    end
end

% Save
out_dir = 'output';
if ~exist(out_dir, 'dir'); mkdir(out_dir); end
save(fullfile(out_dir, 'experiment_results.mat'), 'results', 'final_best', ...
     'func_names', 'algo_names', 'dim', 'pop_size', 'max_iter', 'num_runs');

% Generate convergence plots
for f = 1:num_funcs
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
    xlabel('Iteration', 'FontSize', 13);
    ylabel('Best Fitness Value (log)', 'FontSize', 13);
    title(sprintf('Convergence Curves - %s (D=%d)', func_display{f}, dim), 'FontSize', 14);
    legend('Location', 'northeast', 'FontSize', 12);
    grid on; box on;
    filename = fullfile(out_dir, sprintf('%s_convergence.tif', func_names{f}));
    print(h, filename, '-dtiff', '-r300');
    close(h);
end

% Step 3: Generate report
fprintf('\n步骤 3/3: 生成报告\n');
generate_report();

fprintf('\n快速验证完成！\n');
