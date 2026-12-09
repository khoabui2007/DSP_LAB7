clear; clc; close(winsid());

x = rand(1, 126);
g = rand(1, 126);

y1 = conv(x, g);

X2 = fft([x zeros(1, 120)]);
G2 = fft([g zeros(1, 120)]);
y2 = real(ifft(X2 .* G2));

X3 = fft([x zeros(1, 125)]);
G3 = fft([g zeros(1, 125)]);
y3 = real(ifft(X3 .* G3));

X4 = fft([x zeros(1, 130)]);
G4 = fft([g zeros(1, 130)]);
y4 = real(ifft(X4 .* G4));

disp("Chieu dai y1 (Method 1):", length(y1));
disp("Chieu dai y2 (Method 2):", length(y2));
disp("Chieu dai y3 (Method 3):", length(y3));
disp("Chieu dai y4 (Method 4):", length(y4));

err_m2 = max(abs(y1(1:246) - y2));
err_m3 = max(abs(y1 - y3));
err_m4 = max(abs(y1 - y4(1:251)));

disp("Sai so Method 2 so voi y1:", err_m2);
disp("Sai so Method 3 so voi y1:", err_m3);
disp("Sai so Method 4 so voi y1:", err_m4);

scf(0); clf;
subplot(2, 1, 1);
plot(1:246, abs(y1(1:246) - y2), 'r', 'LineWidth', 2);
title('Sai so tuyet doi cua Method 2 (N = 246 < 251)', 'fontsize', 3);
xlabel('Chi so mau n', 'fontsize', 2);
ylabel('|y1(n) - y2(n)|', 'fontsize', 2);
xgrid();

subplot(2, 1, 2);
plot(1:251, abs(y1 - y4(1:251)), 'b', 'LineWidth', 2);
title('Sai so tuyet doi cua Method 4 (N = 256 = 2^8)', 'fontsize', 3);
xlabel('Chi so mau n', 'fontsize', 2);
ylabel('|y1(n) - y4(n)|', 'fontsize', 2);
xgrid();
