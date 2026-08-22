
function f = funsphere(x)
%FUNSPHERE 计算输入向量的球面函数值
%   f = funsphere(x) 计算向量x中各元素的平方和
%   f = x1^2 + x2^2 + x3^2 + x4^2 + x5^2

f = sum(x.^2);
end
