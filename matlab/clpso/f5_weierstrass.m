function fitness = f5_weierstrass(x)
    % f5: Weierstrass Function - Vectorized
    % Range: [-0.5, 0.5]
    % Global minimum: f(0,...,0) = 0
    [dim, pop] = size(x);
    a = 0.5; b_val = 3; kmax = 20;
    k = 0:kmax;
    ak = a.^k;
    bk = b_val.^k;
    
    sum1 = zeros(1, pop);
    for i = 1:dim
        sum1 = sum1 + ak * cos(2*pi * bk' * (x(i, :) + 0.5));
    end
    
    sum2 = sum(ak .* cos(pi * bk));
    fitness = sum1 - dim * sum2;
end
