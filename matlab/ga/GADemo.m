%% SBX交叉 + 多项式变异 遗传算法 优化Sphere函数
clear; clc; close all;

%% ===================== 1. 参数设置 =====================
pop_size = 50;           % 种群大小
dim = 10;                % 变量维度
gen_max = 100;           % 最大迭代次数
x_min = -5.12;           % 变量下界
x_max = 5.12;            % 变量上界

pc = 0.9;                % 交叉概率
pm = 1/dim;              % 变异概率 (标准取值)
eta_c = 20;              % SBX交叉分布指数
eta_m = 20;              % 多项式变异分布指数

%% ===================== 2. 初始化种群 =====================
pop = x_min + (x_max - x_min) * rand(pop_size, dim);
best_fitness = zeros(30, gen_max);
best_f=inf;

%% ===================== 3. 主循环 =====================
for j=1:30
for gen = 1:gen_max
    % 计算适应度
    fitness = sphere_func(pop);
  
    % 记录最优
      if(best_f>min(fitness))
        best_f=min(fitness);
    end
        best_fitness(j,gen)=best_f;
    
       

%     fprintf('第 %d 代，最优适应度：%.8f\n', gen, best_fitness(gen));
    
    % 选择（轮盘赌）
    pop = selection(pop, fitness);
    
    % 模拟二进制交叉 SBX
    pop = sbx_crossover(pop, pc, eta_c, x_min, x_max);
    
    % 多项式变异
    pop = polynomial_mutation(pop, pm, eta_m, x_min, x_max);
end
end

%% ===================== 4. 结果绘图 =====================
% for i=1:gen_max
%     avearagefit(i)=mean(best_fitness(:,i));
% end
avearagefit=mean(best_fitness,1);
figure;
plot(1:gen_max, avearagefit, 'b-', 'LineWidth', 2);
xlabel('迭代次数'); ylabel('函数值');
title('SBX+多项式变异 遗传算法收敛曲线');
grid on;
%30次最优值的均值和方差
mean(best_fitness(:,end))
 var(best_fitness(:,end))
%输出最终结果
% fit_final = sphere_func(pop);
% [best_val, idx] = min(fit_final);
% fprintf('\n========== 优化结果 ==========\n');
% fprintf('最优函数值：%.10f\n', best_val);
% fprintf('最优解接近全0，算法有效\n');
