%% 实验4：SBX交叉 + 多项式变异 遗传算法 优化Sphere函数
clear; clc; close all;

%% 1. 参数设置
pop_size = 50;           % 种群大小
dim = 2;                 % 变量维度
gen_max = 100;           % 最大迭代次数
x_min = -5.12;           % 变量下界
x_max = 5.12;            % 变量上界

pc = 0.9;                % 交叉概率
pm = 1/dim;              % 变异概率
eta_c = 20;              % SBX交叉分布指数
eta_m = 20;              % 多项式变异分布指数
num_runs = 30;           % 独立运行次数

%% 2. 初始化
best_fitness_history = zeros(num_runs, gen_max);
final_fitness = zeros(num_runs, 1);
final_results = zeros(num_runs, dim);

%% 3. 独立运行主循环
for run = 1:num_runs
    fprintf('正在运行第 %d/%d 次...\n', run, num_runs);
    
    pop = x_min + (x_max - x_min) * rand(pop_size, dim);
    best_f = inf;
    
    for gen = 1:gen_max
        fitness = sphere_func(pop);
        
        [current_best, ~] = min(fitness);
        if current_best < best_f
            best_f = current_best;
        end
        best_fitness_history(run, gen) = best_f;
        
        pop = selection(pop, fitness);
        pop = sbx_crossover(pop, pc, eta_c, x_min, x_max);
        pop = polynomial_mutation(pop, pm, eta_m, x_min, x_max);
    end
    
    final_fitness(run) = best_f;
    fit_final = sphere_func(pop);
    [~, idx] = min(fit_final);
    final_results(run, :) = pop(idx, :);
end

%% 4. 统计结果
mean_fitness = mean(final_fitness);
var_fitness = var(final_fitness);
std_fitness = std(final_fitness);

fprintf('\n独立运行%d次统计结果\n', num_runs);
fprintf('均值：%.8f\n', mean_fitness);
fprintf('方差：%.8f\n', var_fitness);
fprintf('标准差：%.8f\n', std_fitness);

%% 5. 结果绘图
figure('Name','遗传算法迭代图', 'Position', [100 100 800 600]);

hold on;
for run = 1:num_runs
    plot(1:gen_max, best_fitness_history(run, :), 'Color', [0.7 0.7 0.7], 'LineWidth', 0.5);
end

average_fit = mean(best_fitness_history, 1);
plot(1:gen_max, average_fit, 'b-', 'LineWidth', 2.5, 'DisplayName', '平均收敛曲线');

xlabel('迭代次数', 'FontSize', 12);
ylabel('函数值', 'FontSize', 12);
title(['遗传算法优化Sphere函数 - ', num2str(num_runs), '次独立运行'], 'FontSize', 14);
legend('Location', 'best');
grid on;
hold off;

function f = sphere_func(x)
    f = sum(x.^2, 2);
end

function new_pop = selection(pop, fitness)
    pop_size = size(pop,1);
    fit = max(fitness) - fitness + 1e-6;
    prob = fit / sum(fit);
    new_pop = zeros(size(pop));
    for i = 1:pop_size
        idx = find(rand <= cumsum(prob), 1);
        new_pop(i,:) = pop(idx,:);
    end
end

function offspring = sbx_crossover(pop, pc, eta_c, x_min, x_max)
    pop_size = size(pop,1);
    dim = size(pop,2);
    offspring = pop;
    
    for i = 1:2:pop_size-1
        if rand < pc
            parent1 = pop(i,:);
            parent2 = pop(i+1,:);
            
            beta = zeros(1,dim);
            for j = 1:dim
                u = rand;
                if u <= 0.5
                    beta(j) = (2*u)^(1/(eta_c+1));
                else
                    beta(j) = (1/(2*(1-u)))^(1/(eta_c+1));
                end
            end
            
            child1 = 0.5*((1+beta).*parent1 + (1-beta).*parent2);
            child2 = 0.5*((1-beta).*parent1 + (1+beta).*parent2);
            
            child1 = max(x_min, min(x_max, child1));
            child2 = max(x_min, min(x_max, child2));
            
            offspring(i,:) = child1;
            offspring(i+1,:) = child2;
        end
    end
end

function pop = polynomial_mutation(pop, pm, eta_m, x_min, x_max)
    [pop_size, dim] = size(pop);
    for i = 1:pop_size
        for j = 1:dim
            if rand < pm
                x = pop(i,j);
                u = rand;
                delta_l = (x - x_min)/(x_max - x_min);
                delta_u = (x_max - x)/(x_max - x_min);
                
                if u <= 0.5
                    delta = (2*u + (1-2*u)*(1-delta_l)^(eta_m+1))^(1/(eta_m+1)) - 1;
                else
                    delta = 1 - (2*(1-u) + 2*(u-0.5)*(1-delta_u)^(eta_m+1))^(1/(eta_m+1));
                end
                
                x = x + delta*(x_max - x_min);
                pop(i,j) = max(x_min, min(x_max, x));
            end
        end
    end
end
