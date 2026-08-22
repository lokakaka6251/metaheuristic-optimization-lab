% run_all.m - Master script to run all experiments and generate outputs
% Executes in sequence:
%   1. generate_3d_plots()  - 3D surface plots of all 7 test functions
%   2. main_experiment()    - Run SA, PSO, GA, CLPSO on all 7 functions
%   3. generate_report()    - Generate comprehensive Word report

try
    t_start = tic;
    
    % Step 1: Generate 3D surface plots
    fprintf('\n========================================\n');
    fprintf('步骤 1/3: 生成函数三维图\n');
    fprintf('========================================\n');
    generate_3d_plots();
    fprintf('\n步骤 1 完成！\n');
    
    % Step 2: Run main experiments
    fprintf('\n========================================\n');
    fprintf('步骤 2/3: 运行主实验\n');
    fprintf('========================================\n');
    main_experiment();
    fprintf('\n步骤 2 完成！\n');
    
    % Step 3: Generate Word report
    fprintf('\n========================================\n');
    fprintf('步骤 3/3: 生成Word实验报告\n');
    fprintf('========================================\n');
    generate_report();
    fprintf('\n步骤 3 完成！\n');
    
    elapsed = toc(t_start);
    fprintf('\n========================================\n');
    fprintf('所有任务完成！\n');
    fprintf('总耗时: %.2f 秒 (%.2f 分钟)\n', elapsed, elapsed/60);
    fprintf('========================================\n');
    
catch ME
    fprintf('\n!!!!! 错误 !!!!!\n');
    fprintf('错误信息: %s\n', ME.message);
    fprintf('出错位置:\n');
    for i = 1:length(ME.stack)
        fprintf('  File: %s, Line: %d\n', ME.stack(i).file, ME.stack(i).line);
    end
    rethrow(ME);
end
