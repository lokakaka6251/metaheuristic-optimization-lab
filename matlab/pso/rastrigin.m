function y = rastrigin(x)
    D = length(x);
    y = sum(x.^2 - 10*cos(2*pi*x) + 10);
end