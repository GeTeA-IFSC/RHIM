%%%%%%%%%%%% RECONSTRUÇÃO DA IMAGEM POR LWB %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
disp('Limpando a Memória!')
clc;       % limpa o Command Window
clear all; % limpa o Workspace
%% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Carregar Dados 
load Jn;
load Cord;           % Coordenadas dos vértices da malha
%% Load reference data (homogeneous)
% Load reference data (homogeneous)
disp('Carregando os Dados!')
path_ref = 'D:\IFSC\Pesquisa\Orientações\Em andamento\UFSC\Adriano\TomografiaAD59mm_Hardware_Top_V1\Resultados\Experimentos';
addpath(path_ref)
load Vref
load Exp7
%% Processamento dos Dados
disp('Processando os Dados!')
v_ref= Vref';
v_obj= Exp7';
Jn=Jn/1e-3;
Vobjn=(v_ref-v_obj)./v_ref;    % Vetor de tensão normalizado
%%
disp('Calculando a Solução!')
%% LBP
[Km,KmN1]=LBP(Jn,Vobjn,1);
Kmx=(Km-min(Km))./(max(Km)-min(Km));
%% LBP iterativo
ITER=100;
[K]=LBP_Iter(Jn,Vobjn,ITER);
Kx=(K-min(K))./(max(K)-min(K));
%% LANDWEBER%%%%%%%%%%%%%%%%%
tol=10^(-10);                            % Critério de parada por tolerância
int=10;                                % Número de máximo iterações
Ki=zeros(length(Jn),1);
[x1,Rs,k,Fx,v,alpha]=landweber(Jn,Vobjn,tol,int,Ki'); % Landweber 
x=(x1-min(x1))./(max(x1)-min(x1));
%% Tikonov by Sum
tfac=1e+4;
L=eye(208,1024);
[st,ssC] = tikhonov_by_sum(Jn,Vobjn,tfac);
%% Linear PCG iteration
M=eye(208);
max_it=10;
[xpcg1, error, resvec, iter, flag] = precond_cg(Jn,Vobjn,M,max_it,tol);
%% PLOTAR IMAGEM
fig=1;
% x1=Jn(2,:);
disp('Plotando a Imagem - LBP!')
[Im]=Imagem2D_Planar(62*Cord,fig,Km);
title('LBP')
fig=2;
%
disp('Plotando a Imagem - LBP Iterativo!')
[Im]=Imagem2D_Planar(62*Cord,fig,K);
title('LBP Iterativo')
%
fig=3;
disp('Plotando a Imagem - Landweber!')
[Im]=Imagem2D_Planar(62*Cord,fig,x1);
title('LANDWEBER')
%
fig=4;
disp('Plotando a Imagem - Tikonov!')
[Im]=Imagem2D_Planar(62*Cord,fig,st);
title('TIKONOV')
%
fig=5;
disp('Plotando a Imagem - PCG!')
[Im]=Imagem2D_Planar(62*Cord,fig,xpcg1);
title('PCG')
%% Plot Resultado de Medição
figure(6)
plot(v_ref,'--o')
hold on;
plot(v_obj,'--*')
hold off;
title('Resultado de Medição')
legend('Sem Objeto','Com Objeto');
xlabel('Medições');
ylabel('Módulo [\Omega]');
xlim([0,209])