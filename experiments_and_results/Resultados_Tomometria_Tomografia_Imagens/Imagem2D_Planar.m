function [Im]=Imagem2D_Planar(Cord,fig,Cond)

x = Cord(:,1);
y = Cord(:,2);
X=reshape(x,3,[]);
Y=reshape(y,3,[]);
z = zeros(3,6400);
v = Cond;
% view(3)
figure(fig)
Im=patch(X, Y, z, v);
lighting phong;
lighting gouraud;
material shiny;
Im.LineStyle = 'none';      % remove the lines
colormap(jet(64));
% title('EIT Sensor')
axis off
axis square
%%% números do eletrodos
r=(62);
Ang=[(pi/2):0.3927:(2*pi+pi/2)];
% Ang = linspace(0, 2*pi, 16);
[xt,yt] = pol2cart(Ang,r);
% str = ["1" "2" "3" "4" "5" "6" "7" "8" "9" "10" "11" "12" "13" "14" "15" "16"];
% str = ["1" "16" "15" "14 " "13 " "12 " "11 " "10" "9" "8" "7" "6" "5" "4" "3" "2"];
% text(xt,yt,str)
% str = strcat(num2str((1:16)','%d'));   %# 'labels
% text(xt, yt, str, 'FontWeight','Bold');

%%
%# draw labels
N=16;
radius=60;
center = [-4 0];
theta = linspace(5*pi/2, pi/2, N+1)';    %# 'angles
theta(end) = [];
r = max(radius(:));
r = r + r*0.1;                           %# shift to outside a bit
x = r*cos(theta)+center(1);
y = r*sin(theta)+center(2);
str = strcat(num2str((1:N)',' %d'));   %# 'labels
text(x, y, str, 'FontWeight','Bold');
 end