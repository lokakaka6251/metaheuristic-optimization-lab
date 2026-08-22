clc;
clear;
close all;

figure('Name','实验1：分段函数绘制', 'Position', [100 100 1000 800]);

subplot(2,2,1);
x1 = 0:0.01:2*pi;
y1 = sin(x1);
plot(x1, y1, 'LineWidth', 2);
title('y = sin(x) 在 [0, 2\pi] 区间');
xlabel('x');
ylabel('y');
grid on;

subplot(2,2,2);
x2 = 1:0.01:10;
y2 = sin(x2)./x2;
plot(x2, y2, 'LineWidth', 2, 'Color', 'r');
title('y = sin(x)/x 在 [1, 10] 区间');
xlabel('x');
ylabel('y');
grid on;

subplot(2,2,3);
t1=0:0.1:10;
v1=t1;
t2=10:0.1:20;
v2=10*ones(size(t2));
t3=20:0.1:30;
v3=30-t3;
t=[t1 t2 t3];
v=[v1 v2 v3];
plot(t,v, 'LineWidth', 2, 'Color', 'g');
title('分段函数 - 方法一：分段拼接');
xlabel('t');
ylabel('v');
axis([0 32 0 12]);
grid on;

subplot(2,2,4);
t=0:0.1:30;
v=t.*(t<10)+10.*(t>=10 & t<20)+(30-t).*(t<30 & t>=20);
plot(t,v, 'LineWidth', 2, 'Color', 'm');
title('分段函数 - 方法三：逻辑索引');
xlabel('t');
ylabel('v');
axis([0 32 0 12]);
grid on;

figure('Name','实验1：分段函数绘制 - 方法二');
t=0:0.1:30;
v=zeros(size(t));
for i=1:length(t)
    if t(i)<10
        v(i)=t(i);
    elseif t(i)>=10 && t(i)<20
        v(i)=10;
    else
        v(i)=30-t(i);
    end
end
plot(t,v, 'LineWidth', 2, 'Color', 'b');
title('分段函数 - 方法二：循环判断');
xlabel('t');
ylabel('v');
axis([0 32 0 12]);
grid on;
