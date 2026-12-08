clear all; close all; clc;
% run 'D:\IFSC\Pesquisa\Orientações\Em andamento\UFSC\Adriano\Eidors_Comsol\eidors\startup.m'
run 'D:\MATLAB\EIT\eidors-v3.11-ng\eidors\startup.m'
%% Load data

path_ref = 'D:\IFSC\Pesquisa\Orientações\Em andamento\UFSC\Adriano\Experimentos_Resultados\Experimentos_Tomometria';
addpath(path_ref)
path_obj = 'D:\IFSC\Pesquisa\Orientações\Em andamento\UFSC\Adriano\Experimentos_Resultados\Experimentos_Tomometria';
addpath(path_obj)
load Vref
load Exp18
load Coord.mat;
load Jn.mat;
%%

Vobj=reshape(Exp18,13,16);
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
% title('EIT measurements')
legend('Sem objeto','Com objeto');
xlabel('Medições');
ylabel('Tensão RMS');
xlim([0,256])
%% Get a 2D image reconstruction model

%% %%%%% MOdelo do sensor

% Nel= 16; %Number of elecs
% Zc = .0001; % Contact impedance
% curr = 20; % applied current mA
% 
% 
% th= linspace(0,360,Nel+1)';th(1)=[];
% els = [90-th]*[1,0]; % [radius (clockwise), z=0]
% elec_sz = 1/6;
% fmdl= ng_mk_cyl_models([0,1,0.1],els,[elec_sz,0,0.03]);

% for i=1:Nel
%    fmdl.electrode(i).z_contact= Zc;
% end
% 
% % Trig stim patterns
% th= linspace(0,2*pi,Nel+1)';th(1)=[];
% for i=1:Nel-1;
%    if i<=Nel/2;
%       stim(i).stim_pattern = curr*cos(th*i);
%    else;
%       stim(i).stim_pattern = curr*sin(th*( i - Nel/2 ));
%    end
%    stim(i).meas_pattern= eye(Nel)-ones(Nel)/Nel;
%    stim(i).stimulation = 'Amp';
% end
% 
% fmdl.stimulation = stim;

% clf; show_fem(fmdl,[0,1])
% 
% print_convert('rpi_data01a.png','-density 60');


%% 


% Generate the forward model fwd model, which is designed to represent the finite element model (FEM),
% electrode positions and properties, and stimulation patterns
imdl = mk_common_model('j2C'); % 2D circ model (2304 elems) - lowercase 'c' for point electrodes
% imdl=fmdl;
[stim,msel]=mk_stim_patterns(16,1,'{ad}','{ad}',{'no_meas_current'},0.001); % Select stimulation patterns
imdl.fwd_model.stimulation = stim;
imdl.fwd_model.meas_select = msel;
imdl.reconst_type = 'difference'; % Differential imaging
% imdl.reconst_type = 'absolute'; % Differential imaging
% Change location of electrode numbering to match our experimental setup
% imdl.fwd_model.electrode([7:16,1:6])= imdl.fwd_model.electrode; % For electrode 1 on bottom-left
% imdl.fwd_model.electrode([1,16:-1:2]) = imdl.fwd_model.electrode; % For counter-clockwise
% Show forward model
fem_model = mk_image(imdl);
% figure;
options(1) = 0;
options(2) = 1;
% show_fem(fem_model,options);
% set(gca,'xtick',[])
% set(gca,'xticklabel',[])
% set(gca,'ytick',[])
% set(gca,'yticklabel',[])
% title({'FE model for the circular tank',' '})
% axis off
% Removing faulty electrodes (optional):
% imdl.meas_icov = meas_icov_rm_elecs(imdl, [7,8]);
J = calc_jacobian(calc_jacobian_bkgnd(imdl));
% J=J*1000;
%% Reconstruct images
% figure
% for idx= 1:3
% if idx==1
% imdl.hyperparameter.value= 0.002; % Hyperparameter required for regularization
% elseif idx==2
% imdl.hyperparameter.value= .01;
% elseif idx==3
% imdl.hyperparameter.value= 0.1;
% end
% % Solve inverse problem
% img = inv_solve(imdl, v_ref, v_obj); % Default: 'inv_solve_diff_GN_one_step'
% 
% 
% % Show reconstructed image
% subplot(1,3,idx);
% % show_slices(img);
% show_fem(img,options);
% title({['Reconstructed image for k = ',num2str(imdl.hyperparameter.value)],' '});
% set(gca,'xtick',[])
% set(gca,'xticklabel',[])
% set(gca,'ytick',[])
% set(gca,'yticklabel',[])
% axis off
% set(gca,'FontSize',14)
% end
% Save image for k=0.01
imdl.hyperparameter.value= 1e-5;
% Save image for k= custom
% imdl.hyperparameter.value= 0.002;
img = inv_solve(imdl, v_ref, v_obj);
img.calc_colours.npoints = 701; % pixel width/height to map to - odd number for center point
figure(2);
Reconstructed_image_FEM = show_fem(img,options);
set(gca,'xtick',[])
set(gca,'xticklabel',[])
set(gca,'ytick',[])
set(gca,'yticklabel',[])
axis off
%saveas(gcf,[path_obj,'\Reconstructed_image_FEM.png'])
figure(3);
Reconstructed_image = show_slices(img);
cmap = colormap;
% imwrite(Reconstructed_image_FEM,cmap,[path_obj,'\Reconstructed_image_FEM.png']);
%imwrite(Reconstructed_image,cmap,[path_obj,'\Reconstructed_image.png']);

%% %%%%% OUTROS ALGORITMOS 
% %% GN
% figure(4)
% tic
% imdlgn=imdl;
% imdlgn.RtR_prior=   @prior_noser;
% img_gn0 = GN(imdlgn, v_ref, v_obj);
% gn = toc;fprintf('Guass-Newton: time: %4.3fs\n',gn);
% time(:,1) = gn;
% figure(5)
% show_fem(img_gn0,options);
% set(gca,'xtick',[])
% set(gca,'xticklabel',[])
% set(gca,'ytick',[])
% set(gca,'yticklabel',[])
% axis off
% figure(6);%set(gcf,'outerposition',get(0,'screensize'));
% img_gn0_pixel = show_slices(img_gn0);
% axis off
% % eidors_colourbar(img_gn0);
% % set(findobj('FontSize',2),'FontSize',10);
% title('GN');%print_convert(strcat('/results/Table5_GN_ellipse.png'), '-density 60');
% 
% %% %% Tikhonov%%%%%%%%%%%%%%%%%%%%
% figure(7)
% tic 
% imdlti=imdl;
% img_ti0 = Tikhonov(imdlti, v_ref, v_obj);
% tik = toc;fprintf('Tikhonov: time: %4.3fs\n',tik);
% time(:,2) = tik;
% figure(8)
% show_fem(img_ti0,options);
% set(gca,'xtick',[])
% set(gca,'xticklabel',[])
% set(gca,'ytick',[])
% set(gca,'yticklabel',[])
% axis off
% 
% figure(9);%set(gcf,'outerposition',get(0,'screensize'));
% img_ti0_pixel = show_slices(img_ti0);
% % eidors_colourbar(img_ti0);set(findobj('FontSize',2),'FontSize',10);
% title('Tikhonov');%print_convert(strcat('/results/Table5_TIK_ellipse.png'), '-density 60');
% 
% %% TV%%%%%%%%%%%%%%%%%%%%%%%%%%
% figure(10)
% imdltv=imdl;
% imdltv.hyperparameter.value = 0.1;
% imdltv.parameters.max_iterations= 10;
% imdltv.solve=       @inv_solve_TV_pdipm;
% imdltv.R_prior=     @prior_TV;
% imdltv.parameters.term_tolerance= 1e-3;
% imdltv.parameters.keep_iterations=0;
% imdltv.fwd_model = mdl_normalize(imdltv.fwd_model, 1);
% tic
% img_tv0 = inv_solve(imdltv, v_ref, v_obj);
% TV = toc;  fprintf('TV: time: %4.3fs\n',TV);
% time(:,3) = TV;
% figure(11)
% show_fem(img_tv0,options);
% set(gca,'xtick',[])
% set(gca,'xticklabel',[])
% set(gca,'ytick',[])
% set(gca,'yticklabel',[])
% axis off
% 
% figure(12);%set(gcf,'outerposition',get(0,'screensize'));
% img_tv0_pixel = show_slices(img_tv0);
% % eidors_colourbar(img_tv0);set(findobj('FontSize',2),'FontSize',10);
% title('TV');%print_convert(strcat('/results/Table5_TV_ellipse.png'), '-density 60');
% 
% 
% %% SA-SBL%%%%%%%%%%%%%
% % % ind=[1 2 16 17 18 19 34 35 36 51 52 53 68 69 70 85 86 87 102 103 104 119 120 121 136 137 138 153 154 155 170 171 172 187 188 189 204 205 206 221 222 223 238 239 240 241 255 256];
% % % v_obj(ind)=[];
% % % v_ref(ind)=[];
% % 
% % b_mat = BlkGenerate(J, 'type', 1, 'len',4);
% % J = J * b_mat;
% % blkStartLoc = 1:4:size(b_mat,2);
% % learnlambda = 1;
% % 
% % tic
% % figure(11)
% % img_sa0 =  BSBL_EM_liu(J, v_obj-v_ref, blkStartLoc, learnlambda,...
% %     'LEARNTYPE', 1, 'lambda', 1e-3, 'prune_gamma',1e-3,...
% %     'MAX_ITERS', 20,'EPSILON', 1e-8, 'PRINT',0);
% % time_sa = toc;  fprintf('SA-SBL: time: %4.3fs\n',time_sa);
% % time(:,4) = time_sa;
% % img_sa0.elem_data = b_mat*img_sa0.x;
% % img_sa0.name='solved by SASBL';img_sa0.type='image';img_sa0.fwd_model=imdl.fwd_model;
% % img_sa0_pixel = show_slices(img_sa0);
% % % r(:,4) = corr2(img_sa0_pixel,img_s_pixel);e(:,4) = RE(img_sa0_pixel,img_s_pixel); res(:,4) = resolution(img_sa0);
% % 
% % figure;%set(gcf,'outerposition',get(0,'screensize'));
% % show_fem(img_sa0);
% % eidors_colourbar(img_sa0);set(findobj('FontSize',2),'FontSize',10);
% % title('SASBL');%print_convert(strcat('/results/Table5_SASBL_ellipse.png'), '-density 60');
% % %% CCP-SBL%%%%%%%%%%%%%
% % tic
% % figure(13)
% % img_ccp0 =  BSBL_CCP(J, v_obj-v_ref, blkStartLoc, learnlambda,...
% %     'LEARNTYPE', 1, 'lambda', 1e-3, 'prune_gamma',1e-3,...
% %     'MAX_ITERS', 5,'EPSILON', 1e-8, 'PRINT',0);
% % time_ccp = toc;  fprintf('CCP-SBL: time: %4.3fs\n',time_ccp);
% % time(:,5) = time_ccp;
% % img_ccp0.elem_data = b_mat*img_ccp0.x;
% % img_ccp0.name='solved by CCP-SBL';img_ccp0.type='image';img_ccp0.fwd_model=imdl.fwd_model; 
% % img_ccp0_pixel = show_slices(img_ccp0);
% % % r(:,5) = corr2(img_ccp0_pixel,img_s_pixel);e(:,5) = RE(img_ccp0_pixel,img_s_pixel); res(:,5) = resolution(img_ccp0);
% % 
% % figure;%set(gcf,'outerposition',get(0,'screensize'));
% % show_fem(img_ccp0);
% % eidors_colourbar(img_ccp0);set(findobj('FontSize',2),'FontSize',10);
% % title('CCP-SBL');%print_convert(strcat('/results/Table5_CCPSBL_ellipse.png'), '-density 60');
% % % %% Jacobian
% % % % J1= jacobian_adjoint(img);
% % % % J = calc_jacobian(img);
% % % % J2 = calc_jacobian(calc_jacobian_bkgnd(imdl));
% 
% %% Reconstrução sem o EIDORS
% v_ref= Vrefnew*0.5e-10;
% v_obj= Vobjnew*0.5e-10;
% 
% Jn=Jn/1e-3;
% Jn=(v_ref-J)./v_ref;
% % Jn=Jn./v_ref;
% Vobjn=(v_ref-v_obj)./v_ref;    % Vetor de tensão normalizado
% %%
% disp('Calculando a Solução!')
% %% LBP
% [Km,KmN1]=LBP(Jn,Vobjn,1);
% Kmx=(Km-min(Km))./(max(Km)-min(Km));
% 
% fig=30;
% % x1=Jn(2,:);
% disp('Plotando a Imagem - LBP!')
% [Im]=Imagem2D_Planar(62*Coord,fig,Kmx);
% title('LBP')
% %% LBP iterativo
% ITER=100;
% [K]=LBP_Iter(Jn,Vobjn,ITER);
% Kx=(K-min(K))./(max(K)-min(K));
% fig=31;
% disp('Plotando a Imagem - LBP Iterativo!')
% [Im]=Imagem2D_Planar(62*Coord,fig,K);
% title('LBP Iterativo')
% %% LANDWEBER%%%%%%%%%%%%%%%%%
% tol=10^(-10);                            % Critério de parada por tolerância
% int=10;                                % Número de máximo iterações
% Ki=zeros(length(Jn),1);
% [x1,Rs,k,Fx,v,alpha]=landweber(Jn,Vobjn,tol,int,K'); % Landweber 
% x=(x1-min(x1))./(max(x1)-min(x1));
% fig=32;
% disp('Plotando a Imagem - Landweber!')
% [Im]=Imagem2D_Planar(62*Coord,fig,x1);
% title('LANDWEBER')
% 
% %% Tikonov by Sum
% tfac=1e+6;
% L=eye(208,6400);
% [st,ssC] = tikhonov_by_sum(Jn,Vobjn,tfac);
% 
% fig=33;
% disp('Plotando a Imagem - Tikonov!')
% [Im]=Imagem2D_Planar(62*Coord,fig,st);
% title('TIKONOV')
% %
% %% Linear PCG iteration
% M=eye(208);
% max_it=100;
% [xpcg1, error, resvec, iter, flag] = precond_cg(Jn,Vobjn,M,max_it,tol);
% 
% fig=34;
% disp('Plotando a Imagem - PCG!')
% [Im]=Imagem2D_Planar(62*Coord,fig,xpcg1);
% title('PCG')
% 
% %% Plot Resultado de Medição
% figure(35)
% plot(v_ref,'--o')
% hold on;
% plot(v_obj,'--*')
% hold off;
% title('Resultado de Medição')
% legend('Sem Objeto','Com Objeto');
% xlabel('Medições');
% ylabel('Módulo [\Omega]');
% xlim([0,209])

%% Fração Volumétrica
%%%% Comentar os OUTROS ALGORITMOS

%%%% Fração calculada a partir da imagem com o algoritmo padrão do EIDORS
a=(img.elem_data-min(img.elem_data))./(max(img.elem_data)-min(img.elem_data));
a(a<0.6)=0; %0.925 para o exp1; exp2->0.962; 
% a(a>0.6)=1; %0.925 para o exp1; exp2->0.962; 
[Im]=Imagem2D_Planar(62*Coord,4,a);
% FracIm=100*mean(a)
% %%%% Fração calculada a partir do raio das esferas
% resf=2e-3;
% aesf=pi*resf^2;
% 
% rsens=17e-3;
% asens=pi*rsens^2;
% 
% Frac=100*aesf/asens
% 
% %%%% Fração volumétrica
% h=3e-3;  %nível do meio de cultura
% vesf=(4/3)*pi*resf^3;
% vsens=asens*h;
% Fv=100*(vesf/vsens)

% Imagem para metal e plástico
% x=(img.elem_data-min(img.elem_data))./(max(img.elem_data)-min(img.elem_data));
%  for i = 1:6400
%      if x(i)< 0.2
%         x(i) = 0;
%      else
%         x(i) = x(i);
%      end
%      
%       if x(i)>= 0.2 && x(i)<= 0.85
%         x(i) = 0.5;
%      else
%         x(i) = x(i);
%      end
%      
%      if x(i)> 0.85
%         x(i) = 1;
%      else
%         x(i) = x(i);
%      end
%  end
% 
% [Im]=Imagem2D_Planar(62*Coord,5,x);