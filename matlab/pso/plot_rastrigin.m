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
saveas(gcf, 'rastrigin_3d.png');
disp('Rastrigin三维图已保存为 rastrigin_3d.png');