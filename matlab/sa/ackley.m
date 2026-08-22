function f = ackley(x)
    n = size(x, 2);
    f = -20 * exp(-0.2 * sqrt(mean(x.^2, 2))) - exp(mean(cos(2 * pi * x), 2)) + 20 + exp(1);
end
