clear; clc; close(winsid());

function y = linconv_dft(x, h)
    L = length(x);
    M = length(h);
    N = L + M - 1;
    x_pad = [x, zeros(1, N - L)];
    h_pad = [h, zeros(1, N - M)];
    y = real(ifft(fft(x_pad) .* fft(h_pad)));
endfunction

x = [1, -2, 3, 4, 1];
h = [2, 1, -1];

y_fft = linconv_dft(x, h);
y_conv = conv(x, h);
err = max(abs(y_fft - y_conv));

disp("Tin hieu x:");
disp(x);
disp("Tin hieu h:");
disp(h);
disp("Ket qua linconv_dft:");
disp(y_fft);
disp("Ket qua conv:");
disp(y_conv);
disp("Sai so lon nhat:");
disp(err);

n = (0:length(y_conv)-1)';
scf(0); clf;
subplot(2, 1, 1);
plot2d3(n, y_fft');
plot(n, y_fft', 'bo', 'MarkerFaceColor', 'blue');
title('Tich chap tuyen tinh bang FFT', 'fontsize', 3);
xlabel('n', 'fontsize', 2);
ylabel('y(n)', 'fontsize', 2);
xgrid();

subplot(2, 1, 2);
plot2d3(n, y_conv');
plot(n, y_conv', 'go', 'MarkerFaceColor', 'green');
title('Tich chap tuyen tinh bang lenh conv', 'fontsize', 3);
xlabel('n', 'fontsize', 2);
ylabel('y(n)', 'fontsize', 2);
xgrid();
