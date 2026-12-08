% Image reconstruction
clear all; close all; clc;
%% Load data
% Load reference data (homogeneous)
path_ref = 'D:\MATLAB\EIT\Teste1';
addpath(path_ref)
load rms_signal_filt
load signal_peak
%load rms_signal_filt_TVR_100x_a
v_ref= real(rms_signal_filt)';
v_ref= real(signal_peak)';
%v_ref= real(u)';
clear rms_signal_filt
clear signal_peak
%clear u
%clear rms_signal_filt_TVR_100x_a
% Load object data (inhomogeneous)
path_obj = 'D:\MATLAB\EIT\Teste1';
%path_obj = 'C:\Users\Andrew\Documents\MATLAB\EIT_project\Andrew\2020-01-27-null-tank\test50';
addpath(path_obj)
load rms_signal_filt
load signal_peak
%load rms_signal_filt_TVR_100x_b
v_obj= real(rms_signal_filt)';
v_obj= real(signal_peak)';
%v_obj= real(u)';
clear rms_signal_filt
clear signal_peak
%clear u
%clear rms_signal_filt_TVR_100x
%% Plot EIT measurements
plot(v_ref)
hold on;
plot(v_obj)
hold off;
title('EIT measurements')
legend('Without object','With object');
xlabel('Measurement index');
ylabel('RMS Voltage');
xlim([0,256])
%% 208 values
ind=[1 2 16 17 18 19 34 35 36 51 52 53 68 69 70 85 86 87 102 103 104 119 120 121 136 137 138 153 154 155 170 171 172 187 188 189 204 205 206 221 222 223 238 239 240 241 255 256];
v_obj(ind)=[];
v_ref(ind)=[];
%% Plot EIT measurements
figure(2)
plot(v_ref)
hold on;
plot(v_obj)
hold off;
title('EIT measurements')
legend('Without object','With object');
xlabel('Measurement index');
ylabel('RMS Voltage');
xlim([0,208])