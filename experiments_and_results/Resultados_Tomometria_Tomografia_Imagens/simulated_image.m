clear all; close all; clc;
run 'C:\Users\Raphastián\Documents\MATLAB\EIT\eidors-v3.10-ng\eidors\startup.m'
path_save = 'C:\Users\Raphastián\Documents\MATLAB\EIT';
% 2D Model
imdl= mk_common_model('j2c');
imdl.fwd_model.electrode([7:16,1:6])= imdl.fwd_model.electrode; % For electrode 1 on bottom-left
imdl.fwd_model.electrode([1,16:-1:2]) = imdl.fwd_model.electrode; % For counter-clockwise
% Create a homogeneous image
img_1 = mk_image(imdl);
options(1) = 0;
options(2) = 1; % Show electrode numbers
show_fem(img_1,options);
img_1.elem_data(:) = 129; % Homogeneous conductivity
% Add a circular object
% Calculate element membership in object
d_obj = 5; % Object diameter in cm
d_tank = 11.3; % Tank diameter in cm
d_obj_n = d_obj/(d_tank/2); % Normalized object diameter - radius of tank in image is 1
r_obj = 1-d_obj_n/2-1.5/(d_tank/2); % Distance of object center from center of tank
% Location of object centroid
electrode_i = 1;
theta = 5*pi/4+2*pi*(electrode_i-1)/16; % Angle at which the object is located
x_obj = r_obj*cos(theta);
y_obj = r_obj*sin(theta);
% Inhomogeneous object
img_2 = img_1;
select_fcn = inline(['(x-',num2str(x_obj),').^2+(y-',num2str(y_obj),').^2<',num2str(d_obj_n/2),'^2'],'x','y','z');
% Find exact diameter and position
img_2.elem_data = 1 - elem_select(img_2.fwd_model, select_fcn); % Object has lower conductivity
img_2.calc_colours.npoints = 701; % pixel width/height to map to
figure;
show_fem(img_2,options);
set(gca,'xtick',[])
set(gca,'xticklabel',[])
set(gca,'ytick',[])
set(gca,'yticklabel',[])
axis off
saveas(gcf,[path_save,'\Simulated_image_FEM.png'])
% Make image to print, without FEM mesh
figure;
t = show_slices(img_2);
cmap = colormap;
imwrite(t,cmap,[path_save,'\Simulated_image.png']);