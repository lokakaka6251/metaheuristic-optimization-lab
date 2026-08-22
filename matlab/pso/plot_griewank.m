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
saveas(gcf, 'griewank_3d.png');
disp('Griewank三维图已保存为 griewank_3d.png');