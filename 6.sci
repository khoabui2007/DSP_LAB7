clear; clc; close(winsid());

function y = circonv_dft(x1, x2)
    X1 = fft(x1);
    X2 = fft(x2);
    y = real(ifft(X1 .* X2));
endfunction

function y = circonv_direct(x1, x2)
    N = length(x1);
    y = zeros(1, N);
    for n = 0:N-1
        s = 0;
        for m = 0:N-1
            idx = modulo(n - m, N);
            if idx < 0 then
                idx = idx + N;
            end
            s = s + x1(m + 1) * x2(idx + 1);
        end
        y(n + 1) = s;
    end
endfunction

x1 = [1, 2, 3, 4, 5];
x2 = [2, 1, 0, -1, 3];

y_dft = circonv_dft(x1, x2);
y_dir = circonv_direct(x1, x2);
err = max(abs(y_dft - y_dir));

disp("Tin hieu x1:");
disp(x1);
disp("Tin hieu x2:");
disp(x2);
disp("Ket qua circonv_dft:");
disp(y_dft);
disp("Ket qua circonv_dft:");
disp(y_dft);
disp("Ket qua circonv_direct:");
disp(y_dir);
disp("Sai so lon nhat:");
disp(err);

n = (0:length(x1)-1)';
scf(0); clf;
subplot(2, 1, 1);
plot2d3(n, y_dft');
plot(n, y_dft', 'bo', 'MarkerFaceColor', 'blue');
title('Tich chap vong bang DFT (FFT)', 'fontsize', 3);
xlabel('n', 'fontsize', 2);
ylabel('y(n)', 'fontsize', 2);
xgrid();

subplot(2, 1, 2);
plot2d3(n, y_dir');
plot(n, y_dir', 'ro', 'MarkerFaceColor', 'red');
title('Tich chap vong truc tiep', 'fontsize', 3);
xlabel('n', 'fontsize', 2);
ylabel('y(n)', 'fontsize', 2);
xgrid();
