clc; clear; close;

N = 20;
n = 0:N-1;
x = sin(2 * %pi * 2 * n / N);

scf(1);
plot2d3(n, x);          // Vẽ dạng xung rời rạc (stem)
plot(n, x, 'bo');       // Đánh dấu tròn tại các đỉnh mẫu
xgrid();
xlabel("n", "fontsize", 3);
ylabel("x(n)", "fontsize", 3);
title("Do thi tin hieu x(n) = sin(4*pi*n / 20) voi 0 <= n <= 19", "fontsize", 3);
