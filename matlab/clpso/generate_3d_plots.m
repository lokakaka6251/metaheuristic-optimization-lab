% generate_3d_plots.m - Generate 3D surface plots for the 7 test functions
% Output: TIF files at 300 DPI with proper labels and colorbars

function generate_3d_plots()
    addpath(pwd);
    
    % Function handles and display names
    func_names = {'f1_sphere', 'f2_rosenbrock', 'f3_ackley', 'f4_griewank', ...
                  'f5_weierstrass', 'f6_rastrigin', 'f7_noncont_rastrigin'};
    func_display = {'Sphere Function', 'Rosenbrock Function', 'Ackley Function', ...
                    'Griewank Function', 'Weierstrass Function', 'Rastrigin Function', ...
                    'Noncontinuous Rastrigin Function'};
    func_short = {'sphere', 'rosenbrock', 'ackley', 'griewank', ...
                  'weierstrass', 'rastrigin', 'noncont_rastrigin'};
    func_handles = {@f1_sphere, @f2_rosenbrock, @f3_ackley, @f4_griewank, ...
                    @f5_weierstrass, @f6_rastrigin, @f7_noncont_rastrigin};
    
    % Ranges from CLPSO paper (Table II)
    ranges = [100, 30, 32, 600, 0.5, 5.12, 5.12];
    
    % Output directory
    out_dir = 'output';
    if ~exist(out_dir, 'dir')
        mkdir(out_dir);
    end
    
    % Grid resolution for 3D plots
    n = 100;
    
    fprintf('========== 生成函数三维图 ==========\n');
    
    for f = 1:7
        fprintf('  绘制 %s...\n', func_display{f});
        
        range = ranges(f);
        x = linspace(-range, range, n);
        y = linspace(-range, range, n);
        [X, Y] = meshgrid(x, y);
        
        % Evaluate function on grid
        Z = zeros(size(X));
        for i = 1:n
            for j = 1:n
                pt = [X(i,j); Y(i,j)];
                Z(i,j) = feval(func_handles{f}, pt);
            end
        end
        
        % Cap extreme values for better visualization
        Z_plot = Z;
        switch f
            case 2  % Rosenbrock - cap at 500
                Z_plot = min(Z, 500);
            case 5  % Weierstrass - cap at 50
                Z_plot = min(Z, 50);
        end
        
        % Create figure
        h = figure('Visible', 'off', 'Position', [100, 100, 900, 650]);
        set(gcf, 'Color', 'w');
        
        % Surface plot
        surf(X, Y, Z_plot, 'EdgeColor', 'none', 'FaceAlpha', 0.9);
        colormap('jet');
        colorbar('FontSize', 11, 'FontName', 'Times New Roman');
        
        % Labels and title
        xlabel('x_1', 'FontSize', 13, 'FontName', 'Times New Roman');
        ylabel('x_2', 'FontSize', 13, 'FontName', 'Times New Roman');
        zlabel('f(x_1, x_2)', 'FontSize', 13, 'FontName', 'Times New Roman');
        title(func_display{f}, 'FontSize', 15, 'FontWeight', 'bold', 'FontName', 'SimHei');
        
        % View angle for optimal perspective
        view(45, 30);
        
        grid on;
        box on;
        set(gca, 'FontSize', 11, 'FontName', 'Times New Roman');
        
        % Save as TIF at 300 DPI
        filename = fullfile(out_dir, sprintf('f%d_3d_%s.tif', f, func_short{f}));
        print(h, filename, '-dtiff', '-r300');
        fprintf('    已保存: %s\n', filename);
        
        close(h);
    end
    
    fprintf('所有函数三维图生成完成！\n');
end
