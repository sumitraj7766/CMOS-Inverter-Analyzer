clc;
clear;
close all;

%% ============================================
% CMOS INVERTER ANALYZER
% =============================================

disp('========================================');
disp('      CMOS INVERTER ANALYZER');
disp('========================================');

%% User Input

VDD = input('Enter Supply Voltage (VDD) : ');
Vth = input('Enter Threshold Voltage (Vth) : ');

%% Input Voltage

Vin = linspace(0, VDD, 300);

%% Switching Threshold

VM = VDD / 2;

%% Sigmoid Constant

k = 12;

%% ============================================
% Voltage Transfer Characteristic (VTC)
% =============================================

Vout = VDD ./ (1 + exp(k * (Vin - VM)));

figure;
plot(Vin, Vout, 'b', 'LineWidth', 3);

grid on;
hold on;

plot([VM VM], [0 VDD], 'r--', 'LineWidth', 2);
plot([0 VDD], [VM VM], 'g--', 'LineWidth', 2);

xlabel('Input Voltage (V)');
ylabel('Output Voltage (V)');
title('CMOS Inverter Voltage Transfer Characteristic');

legend('VTC', 'Switching Threshold', 'VM');

%% ============================================
% Current Analysis
% =============================================

beta_n = 2e-4;
beta_p = 1.5e-4;

In = 0.5 * beta_n * (Vin - Vth).^2;
In(Vin < Vth) = 0;

VSG = VDD - Vin;

Ip = 0.5 * beta_p * (VSG - Vth).^2;
Ip(VSG < Vth) = 0;

figure;

plot(Vin, In, 'b', 'LineWidth', 2);
hold on;

plot(Vin, Ip, 'r', 'LineWidth', 2);

grid on;

xlabel('Input Voltage (V)');
ylabel('Current (A)');
title('NMOS and PMOS Current Characteristics');

legend('NMOS Current', 'PMOS Current');

%% ============================================
% Performance Analysis
% =============================================

alpha = 0.5;
CL = 10e-15;
f = 1e9;

Power = alpha * CL * VDD^2 * f;

R = 1000;

Delay = 0.69 * R * CL;

%% Noise Margin

VOH = VDD;
VOL = 0;

VIH = 0.8 * VDD;
VIL = 0.2 * VDD;

NMH = VOH - VIH;
NML = VIL - VOL;

%% ============================================
% Analysis Report
% =============================================

disp(' ');
disp('===================================');
disp('      CMOS ANALYSIS REPORT');
disp('===================================');

fprintf('Supply Voltage          : %.2f V\n', VDD);
fprintf('Threshold Voltage       : %.2f V\n', Vth);
fprintf('Switching Threshold     : %.2f V\n', VM);

fprintf('\n');

fprintf('Dynamic Power           : %.3e W\n', Power);
fprintf('Propagation Delay       : %.3e s\n', Delay);

fprintf('\n');

fprintf('Noise Margin High       : %.2f V\n', NMH);
fprintf('Noise Margin Low        : %.2f V\n', NML);

disp('===================================');

%% ============================================
% Parameter Sweep Analysis
% =============================================

VDD_values = 0.8:0.1:1.4;

Power_values = zeros(size(VDD_values));
Delay_values = zeros(size(VDD_values));

for i = 1:length(VDD_values)

    V = VDD_values(i);

    Power_values(i) = alpha * CL * V^2 * f;

    Delay_values(i) = 0.69 * R * CL;

end

%% ============================================
% Dynamic Power vs VDD
% =============================================

figure;

plot(VDD_values, Power_values, 'b-o', 'LineWidth', 2);

grid on;

xlabel('Supply Voltage (V)');
ylabel('Dynamic Power (W)');
title('Dynamic Power vs Supply Voltage');

%% ============================================
% Delay vs VDD
% =============================================

figure;

plot(VDD_values, Delay_values, 'r-s', 'LineWidth', 2);

grid on;

xlabel('Supply Voltage (V)');
ylabel('Propagation Delay (s)');
title('Propagation Delay vs Supply Voltage');