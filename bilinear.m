clc
clf
clear

m = 1;
K = 10^6;
K3 = 10^3;
F= 1000;
c=600;
w = 1:0.01:10000;
Y = 0;

while Y < 0.001

Y = F./sqrt((K-m*w.^2+3/4*K3*Y^2).^2 + (c*w).^2);

end
[maxY, idx] = max(Y); % idx determines the index value at where the Y is maximum. 
w_at_maxY = w(idx); % this will determine the value of w at that particular index.

plot (w, Y/F, '-b')

xlabel ('frequency in Hz')
ylabel ('FRF (m/N)')
title('bilinear system response')

fprintf('The resonannce frequency is %.3f Hz', w_at_maxY);
