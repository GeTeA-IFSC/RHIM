% RPI tank model $Id: rpi_data01.m 3790 2013-04-04 15:41:27Z aadler $

clear all; close all; clc;
run 'D:\MATLAB\EIT\eidors-v3.11-ng\eidors\startup.m'

Nel= 16; %Number of elecs
Zc = .0001; % Contact impedance
curr = 20; % applied current mA


th= linspace(0,360,Nel+1)';th(1)=[];
els = [90-th]*[1,0]; % [radius (clockwise), z=0]
elec_sz = 1/6;
fmdl= ng_mk_cyl_models([0,1,0.1],els,[elec_sz,0,0.03]);

for i=1:Nel
   fmdl.electrode(i).z_contact= Zc;
end

% Trig stim patterns
th= linspace(0,2*pi,Nel+1)';th(1)=[];
for i=1:Nel-1;
   if i<=Nel/2;
      stim(i).stim_pattern = curr*cos(th*i);
   else;
      stim(i).stim_pattern = curr*sin(th*( i - Nel/2 ));
   end
   stim(i).meas_pattern= eye(Nel)-ones(Nel)/Nel;
   stim(i).stimulation = 'Amp';
end

fmdl.stimulation = stim;

clf; show_fem(fmdl,[0,1])

print_convert('rpi_data01a.png','-density 60');

%%
% load RPI tank data $Id: rpi_data02a.m 2236 2010-07-04 14:16:21Z aadler $

% load Rensselaer_EIT_Phantom;
% vh = real(ACT2006_homog);
% vi = real(ACT2000_phant);
% 
% if 1
% % Preprocessing data. We ensure that each voltage sequence sums to zero
%   for i=0:30
%     idx = 32*i + (1:32);
%     vh(idx) = vh(idx) - mean(vh(idx));
%     vi(idx) = vi(idx) - mean(vi(idx));
%   end
% end


%% Load data

path_ref = 'D:\IFSC\Pesquisa\Orientações\Em andamento\UFSC\Adriano\TomografiaAD59mm_Hardware_Top_V1\Resultados\Experimentos';
addpath(path_ref)
path_obj = 'D:\IFSC\Pesquisa\Orientações\Em andamento\UFSC\Adriano\TomografiaAD59mm_Hardware_Top_V1\Resultados\Experimentos';
addpath(path_obj)
load Vref
load Exp2
load Coord.mat;
load Jn.mat;
%%

Vobj=reshape(Exp2,13,16);
V1=Vobj(:,1);
V2=Vobj(:,2);
V3=Vobj(:,3);
V3n=[V3(13); V3(1:12)];
V4=Vobj(:,4);
V4n=[V4(12:13); V4(1:11)];
V5=Vobj(:,5);
V5n=[V5(11:13); V5(1:10)];
V6=Vobj(:,6);
V6n=[V6(10:13); V6(1:9)];
V7=Vobj(:,7);
V7n=[V7(9:13); V7(1:8)];
V8=Vobj(:,8);
V8n=[V8(8:13); V8(1:7)];
V9=Vobj(:,9);
V9n=[V9(7:13); V9(1:6)];
V10=Vobj(:,10);
V10n=[V10(6:13); V10(1:5)];
V11=Vobj(:,11);
V11n=[V11(5:13); V11(1:4)];
V12=Vobj(:,12);
V12n=[V12(4:13); V12(1:3)];
V13=Vobj(:,13);
V13n=[V13(3:13); V13(1:2)];
V14=Vobj(:,14);
V14n=[V14(2:13); V13(1)];
V15=Vobj(:,15);
% V15n=[V13(3:13); V13(1:2)];
V16=Vobj(:,16);
% V13n=[V13(3:13); V13(1:2)];

Vobjnew=[V1;V2;V3n;V4n;V5n;V6n;V7n;V8n;V9n;V10n;V11n;V12n;V13n;V14n;V15;V16];

%%%%%%%

Vobj=reshape(Vref,13,16);
V1=Vobj(:,1);
V2=Vobj(:,2);
V3=Vobj(:,3);
V3n=[V3(13); V3(1:12)];
V4=Vobj(:,4);
V4n=[V4(12:13); V4(1:11)];
V5=Vobj(:,5);
V5n=[V5(11:13); V5(1:10)];
V6=Vobj(:,6);
V6n=[V6(10:13); V6(1:9)];
V7=Vobj(:,7);
V7n=[V7(9:13); V7(1:8)];
V8=Vobj(:,8);
V8n=[V8(8:13); V8(1:7)];
V9=Vobj(:,9);
V9n=[V9(7:13); V9(1:6)];
V10=Vobj(:,10);
V10n=[V10(6:13); V10(1:5)];
V11=Vobj(:,11);
V11n=[V11(5:13); V11(1:4)];
V12=Vobj(:,12);
V12n=[V12(4:13); V12(1:3)];
V13=Vobj(:,13);
V13n=[V13(3:13); V13(1:2)];
V14=Vobj(:,14);
V14n=[V14(2:13); V13(1)];
V15=Vobj(:,15);
% V15n=[V13(3:13); V13(1:2)];
V16=Vobj(:,16);
% V13n=[V13(3:13); V13(1:2)];

Vrefnew=[V1;V2;V3n;V4n;V5n;V6n;V7n;V8n;V9n;V10n;V11n;V12n;V13n;V14n;V15;V16];

vh= Vrefnew*1e-3;
vi= Vobjnew*1e-3;
%%
% RPI tank model $Id: rpi_data02b.m 3790 2013-04-04 15:41:27Z aadler $

% simple inverse model -> replace fields to match this model
imdl = mk_common_model('j2C2',16);
imdl.fwd_model = mdl_normalize(imdl.fwd_model, 0);

% imdl.fwd_model.electrode = imdl.fwd_model.electrode([8:-1:1, 16:-1:9]);
% 
% imdl.fwd_model = rmfield(imdl.fwd_model,'meas_select');
% imdl.fwd_model.stimulation = stim;
% imdl.hyperparameter.value = 1.00;


[stim,msel]=mk_stim_patterns(16,1,'{ad}','{ad}',{'no_meas_current'},0.001); % Select stimulation patterns
imdl.fwd_model.stimulation = stim;
imdl.fwd_model.meas_select = msel;
imdl.reconst_type = 'difference'; % Differential imaging


% Reconstruct image
img = inv_solve(imdl, vh, vi);
img.calc_colours.cb_shrink_move = [0.5,0.8,0.02];
img.calc_colours.ref_level = 0;
clf; show_fem(img,[1,1]); axis off; axis image

print_convert('rpi_data02a.png','-density 60');


%% RPI tank model $Id: rpi_data03.m 3790 2013-04-04 15:41:27Z aadler $

% simple inverse model -> replace fields to match this model
imdl.fwd_model = fmdl; 

img = inv_solve(imdl , vh, vi);
img.calc_colours.cb_shrink_move = [0.5,0.8,0.02];
img.calc_colours.ref_level = 0;
clf; show_fem(img,[1,1]); axis off; axis image

print_convert('rpi_data03a.png','-density 60');