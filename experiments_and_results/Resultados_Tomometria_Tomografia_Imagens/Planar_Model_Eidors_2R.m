clear all; close all; clc;
run 'D:\MATLAB\EIT\eidors-v3.11-ng\eidors\startup.m'

%% Load data
%% Load data

path_ref = 'D:\IFSC\Pesquisa\Orientações\Em andamento\UFSC\Adriano\TomografiaAD59mm_Hardware_Top_V1\Resultados\Experimentos';
addpath(path_ref)
path_obj = 'D:\IFSC\Pesquisa\Orientações\Em andamento\UFSC\Adriano\TomografiaAD59mm_Hardware_Top_V1\Resultados\Experimentos';
addpath(path_obj)
load Vref
load Exp7
load Coord.mat;
load Jn.mat;
%%

Vobj=reshape(Exp7,13,16);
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

v_ref= Vrefnew*1e-3;
v_obj= Vobjnew*1e-3;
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

%% Geometry, Mesh and foward model
shape_str = ['solid cyl    = cylinder (0,0,0; 0,0,1; 1); \n', ...
             'solid bottom = plane(0,0,0;0,0,-1);\n' ...
             'solid top    = plane(0,0,0.2;0,0,1);\n' ...
             'solid mainobj= top and bottom and cyl -maxh=0.3;\n'];
%%% electrodes
N=16;
radius=0.75;
center = [0 0];
theta = linspace(9*pi/2, pi/2, N+1)';    %# 'angles
theta(end) = [];
r = max(radius(:));
r = r + r*0.2;                           %# shift to outside a bit
x = r*cos(theta)+center(1);
y = r*sin(theta)+center(2);

radius1=0.75/2;
center = [0 0];
theta1 = linspace(9*pi/2, pi/2, N+1)';    %# 'angles
theta1(end) = [];
r1 = max(radius1(:));
r1 = r1 + r1*0.2;                           %# shift to outside a bit
x1 = r1*cos(theta1)+center(1);
y1 = r1*sin(theta1)+center(2);

elec_pos = [  x(1),  y(1),  0, 0,  0, -1;
              x(2),  y(2),  0, 0,  0, -1;
              x(3),  y(3),  0, 0,  0, -1;
              x(4),  y(4),  0, 0,  0, -1;
              x(5),  y(5),  0, 0,  0, -1;
              x(6),  y(6),  0, 0,  0, -1;
              x(7),  y(7),  0, 0,  0, -1;
              x(8),  y(8),  0, 0,  0, -1;
              x1(9),  y1(9),  0, 0,  0, -1;
              x1(10),  y1(10),  0, 0,  0, -1;
              x1(11),  y1(11),  0, 0,  0, -1;
              x1(12),  y1(12),  0, 0,  0, -1;
              x1(13),  y1(13),  0, 0,  0, -1;
              x1(14),  y1(14),  0, 0,  0, -1;
              x1(15),  y1(15),  0, 0,  0, -1;
              x1(16),  y1(16),  0, 0,  0, -1]; 
elec_shape=[0.05]; %circular elecs
% elec_shape = [0.1,0.1,0.1];  % Rectangular elecs - elec_shape = [width,height, maxsz]
elec_obj = {'bottom','bottom','bottom','bottom','bottom','bottom','bottom','bottom','bottom','bottom','bottom','bottom','bottom','bottom','bottom','bottom'};
fmdl = ng_mk_gen_models(shape_str, elec_pos, elec_shape, elec_obj);   
% show_fem(fmdl);
imdl = mk_common_model('j2C',16); % Will replace most fields
imdl.fwd_model = fmdl;
imdl.fwd_model.stimulation = mk_stim_patterns(16,1,[1 0],[1 0],{'no_meas_current'},0.7e-3);
img1 = mk_image(imdl);

figure;
options(1) = 0;
options(2) = 1;
show_fem(img1,options);
set(gca,'xtick',[])
set(gca,'xticklabel',[])
set(gca,'ytick',[])
set(gca,'yticklabel',[])
title({'FE model for the circular tank',' '})
axis off

%% Make a reconstruction matrix
% Reconstruction Model $Id: basic_3d_05.m 3126 2012-06-08 16:17:56Z bgrychtol $
J = calc_jacobian( calc_jacobian_bkgnd(imdl));
iRtR = inv(prior_noser(imdl));
hp = 1e+2;
iRN = hp^2 * speye(size(J,1));
RM = iRtR*J'/(J*iRtR*J' + iRN);
imdl.solve = @solve_use_matrix; 
imdl.solve_use_matrix.RM  = RM;

%% Reconstruct the images
% Reconstruct Model $Id: basic_3d_06.m 2161 2010-04-04 20:33:46Z aadler $
imgr = inv_solve(imdl, v_ref, v_obj);

imgr.calc_colours.ref_level = 0; % difference imaging
imgr.calc_colours.greylev = -0.05;

show_fem(imgr);
print_convert('basic_3d_06a.png','-density 60');

show_3d_slices(imgr, [0,0.15],[0],[0]);
view(-14,13); axis tight; axis equal;
print_convert('basic_3d_06b.png','-density 60');
