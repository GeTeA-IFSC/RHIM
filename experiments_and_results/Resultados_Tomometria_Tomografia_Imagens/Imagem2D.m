function [Im]=Imagem2D(Cord,fig,model,Cond)

x = Cord(:,1);
y = Cord(:,2);
X=reshape(x,3,1024);
Y=reshape(y,3,1024);
z = zeros(3,1024);
v = Cond;
% view(3)
figure(fig)
Im=patch(X, Y, z, v);
lighting phong;
colormap(jet(64));
hold on;
mphgeom(model,'geom1')
title('EIT Sensor')
axis off
%%% números do eletrodos
r=(70);
Ang=[(pi/2):0.3927:(2*pi+pi/2)];
[xt,yt] = pol2cart(Ang,r);
str = ["1" "2" "3" "4" "5" "6" "7" "8" "9" "10" "11" "12" "13" "14" "15" "16"];
text(xt,yt,str)
 end