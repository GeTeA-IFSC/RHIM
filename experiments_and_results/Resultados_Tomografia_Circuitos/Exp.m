clc; clear all;
%% Carrega os resultados
load Res_150Re4R7.txt
load Res_1K.txt
load Res_500R.txt
load Res_200Re100Re50R.txt
load Circuitos_RC.txt
%% Separa os experimentos

%% %%%% Experimentos com Resistor de 150R

Exp_150R=Res_150Re4R7(1:21840,:);

%%%%%%%%%%%%%%%%%%%%%%% Módulo
Exp_150R_Mod=Exp_150R(:,1);
Exp_150R_Modulo=reshape(Exp_150R_Mod(:,1),208,105);
% Par 34
R_34=Exp_150R_Modulo(1,:);
R_34m=mean(R_34)*ones(1,length(R_34));
R_34d=std(R_34)*ones(1,length(R_34));

figure(1)
plot(R_34)
hold on
plot(R_34m,'-.r')
plot(R_34d+R_34m,'--k')
plot(-R_34d+R_34m,'--k')
xlabel('Medições')
ylabel('Módulo [\Omega]')
legend('Valor medido','Média','Desvio padrão')

% Par 89
R_89=Exp_150R_Modulo(6,:);
R_89m=mean(R_89)*ones(1,length(R_89));
R_89d=std(R_89)*ones(1,length(R_89));

figure(2)
plot(R_89)
hold on
plot(R_89m,'-.r')
plot(R_89d+R_89m,'--k')
plot(-R_89d+R_89m,'--k')
xlabel('Medições')
ylabel('Módulo [\Omega]')
legend('Valor medido','Média','Desvio padrão')

%%%%%%%%%%%%%%%%%% Fase
Exp_150R_F=Exp_150R(:,2);
Exp_150R_Fase=reshape(Exp_150R_F(:,1),208,105);
% Real
Exp_150R_R=abs(Exp_150R(:,3));
Exp_150R_Real=reshape(Exp_150R_R(:,1),208,105);

% Imaginária
Exp_150R_Im=Exp_150R(:,4);
Exp_150R_Imaginaria=reshape(Exp_150R_Im(:,1),208,105);

%% %%%% Experimentos com Resistor de 4R7

Exp_4R7=Res_150Re4R7(21841:end,:);

%% %%%%%%%%%%%%%%%%%%%%% Módulo
Exp_4R7_Mod=Exp_4R7(:,1);
Exp_4R7_Modulo=reshape(Exp_4R7_Mod(:,1),208,110);
% Par 34
R_34=Exp_4R7_Modulo(1,:);
R_34m=mean(R_34)*ones(1,length(R_34));
R_34d=std(R_34)*ones(1,length(R_34));

figure(3)
plot(R_34)
hold on
plot(R_34m,'-.r')
plot(R_34d+R_34m,'--k')
plot(-R_34d+R_34m,'--k')
xlabel('Medições')
ylabel('Módulo [\Omega]')
legend('Valor medido','Média','Desvio padrão')

% Par 89
R_89=Exp_4R7_Modulo(6,:);
R_89m=mean(R_89)*ones(1,length(R_89));
R_89d=std(R_89)*ones(1,length(R_89));

figure(4)
plot(R_89)
hold on
plot(R_89m,'-.r')
plot(R_89d+R_89m,'--k')
plot(-R_89d+R_89m,'--k')
xlabel('Medições')
ylabel('Módulo [\Omega]')
legend('Valor medido','Média','Desvio padrão')

%%%%%%%%%%%%%%%%%% Fase
Exp_4R7_F=Exp_4R7(:,2);
Exp_4R7_Fase=reshape(Exp_4R7_F(:,1),208,110);
% Real
Exp_4R7_R=abs(Exp_4R7(:,3));
Exp_4R7_Real=reshape(Exp_4R7_R(:,1),208,110);

% Imaginária
Exp_4R7_Im=Exp_4R7(:,4);
Exp_4R7_Imaginaria=reshape(Exp_4R7_Im(:,1),208,110);


%% %%%% Experimentos com Resistor de 1K

Exp_1K=Res_1K(:,:);

%%%%%%%%%%%%%%%%%%%%%%% Módulo
Exp_1K_Mod=Exp_1K(:,1);
Exp_1K_Modulo=reshape(Exp_1K_Mod(:,1),208,112);
% Par 34
R_34=Exp_1K_Modulo(1,:);
R_34m=mean(R_34)*ones(1,length(R_34));
R_34d=std(R_34)*ones(1,length(R_34));

figure(5)
plot(R_34)
hold on
plot(R_34m,'-.r')
plot(R_34d+R_34m,'--k')
plot(-R_34d+R_34m,'--k')
xlabel('Medições')
ylabel('Módulo [\Omega]')
legend('Valor medido','Média','Desvio padrão')

% Par 89
R_89=Exp_1K_Modulo(6,:);
R_89m=mean(R_89)*ones(1,length(R_89));
R_89d=std(R_89)*ones(1,length(R_89));

figure(6)
plot(R_89)
hold on
plot(R_89m,'-.r')
plot(R_89d+R_89m,'--k')
plot(-R_89d+R_89m,'--k')
xlabel('Medições')
ylabel('Módulo [\Omega]')
legend('Valor medido','Média','Desvio padrão')

%% %%%%%%%%%%%%%%%% Fase
Exp_1K_F=Exp_1K(:,2);
Exp_1K_Fase=reshape(Exp_1K_F(:,1),208,112);
% Real
Exp_1K_R=abs(Exp_1K(:,3));
Exp_1K_Real=reshape(Exp_1K_R(:,1),208,112);

% Imaginária
Exp_1K_Im=Exp_1K(:,4);
Exp_1K_Imaginaria=reshape(Exp_1K_Im(:,1),208,112);

%% %%%% Experimentos com Resistor de 500R

Exp_500R=Res_500R(209:22256,:);

%%%%%%%%%%%%%%%%%%%%%%% Módulo
Exp_500R_Mod=Exp_500R(:,1);
Exp_500R_Modulo=reshape(Exp_500R_Mod(:,1),208,106);
% Par 34
R_34=Exp_500R_Modulo(1,:);
R_34m=mean(R_34)*ones(1,length(R_34));
R_34d=std(R_34)*ones(1,length(R_34));

figure(7)
plot(R_34)
hold on
plot(R_34m,'-.r')
plot(R_34d+R_34m,'--k')
plot(-R_34d+R_34m,'--k')
xlabel('Medições')
ylabel('Módulo [\Omega]')
legend('Valor medido','Média','Desvio padrão')

% Par 89
R_89=Exp_500R_Modulo(6,:);
R_89m=mean(R_89)*ones(1,length(R_89));
R_89d=std(R_89)*ones(1,length(R_89));

figure(8)
plot(R_89)
hold on
plot(R_89m,'-.r')
plot(R_89d+R_89m,'--k')
plot(-R_89d+R_89m,'--k')
xlabel('Medições')
ylabel('Módulo [\Omega]')
legend('Valor medido','Média','Desvio padrão')

%% %%%%%%%%%%%%%%%% Fase
Exp_500R_F=Exp_500R(:,2);
Exp_500R_Fase=reshape(Exp_500R_F(:,1),208,106);
% Real
Exp_500R_R=abs(Exp_500R(:,3));
Exp_500R_Real=reshape(Exp_500R_R(:,1),208,106);

% Imaginária
Exp_500R_Im=Exp_500R(:,4);
Exp_500R_Imaginaria=reshape(Exp_500R_Im(:,1),208,106);

%% %%%% Experimentos com Resistor de 500R

Exp_200R=Res_200Re100Re50R(1:21632,:);

%%%%%%%%%%%%%%%%%%%%%%% Módulo
Exp_200R_Mod=Exp_200R(:,1);
Exp_200R_Modulo=reshape(Exp_200R_Mod(:,1),208,104);
% Par 34
R_34=Exp_200R_Modulo(1,:);
R_34m=mean(R_34)*ones(1,length(R_34));
R_34d=std(R_34)*ones(1,length(R_34));

figure(9)
plot(R_34)
hold on
plot(R_34m,'-.r')
plot(R_34d+R_34m,'--k')
plot(-R_34d+R_34m,'--k')
xlabel('Medições')
ylabel('Módulo [\Omega]')
legend('Valor medido','Média','Desvio padrão')

% Par 89
R_89=Exp_200R_Modulo(6,:);
R_89m=mean(R_89)*ones(1,length(R_89));
R_89d=std(R_89)*ones(1,length(R_89));

figure(10)
plot(R_89)
hold on
plot(R_89m,'-.r')
plot(R_89d+R_89m,'--k')
plot(-R_89d+R_89m,'--k')
xlabel('Medições')
ylabel('Módulo [\Omega]')
legend('Valor medido','Média','Desvio padrão')

%% %%%%%%%%%%%%%%%% Fase
Exp_200R_F=Exp_200R(:,2);
Exp_200R_Fase=reshape(Exp_200R_F(:,1),208,104);
% Real
Exp_200R_R=abs(Exp_200R(:,3));
Exp_200R_Real=reshape(Exp_200R_R(:,1),208,104);

% Imaginária
Exp_200R_Im=Exp_200R(:,4);
Exp_200R_Imaginaria=reshape(Exp_200R_Im(:,1),208,104);

%% %%%% Experimentos com Resistor de 100R

Exp_100R=Res_200Re100Re50R(21633:42848,:);

%%%%%%%%%%%%%%%%%%%%%%% Módulo
Exp_100R_Mod=Exp_100R(:,1);
Exp_100R_Modulo=reshape(Exp_100R_Mod(:,1),208,102);
% Par 34
R_34=Exp_100R_Modulo(1,:);
R_34m=mean(R_34)*ones(1,length(R_34));
R_34d=std(R_34)*ones(1,length(R_34));

figure(11)
plot(R_34)
hold on
plot(R_34m,'-.r')
plot(R_34d+R_34m,'--k')
plot(-R_34d+R_34m,'--k')
xlabel('Medições')
ylabel('Módulo [\Omega]')
legend('Valor medido','Média','Desvio padrão')

% Par 89
R_89=Exp_100R_Modulo(6,:);
R_89m=mean(R_89)*ones(1,length(R_89));
R_89d=std(R_89)*ones(1,length(R_89));

figure(12)
plot(R_89)
hold on
plot(R_89m,'-.r')
plot(R_89d+R_89m,'--k')
plot(-R_89d+R_89m,'--k')
xlabel('Medições')
ylabel('Módulo [\Omega]')
legend('Valor medido','Média','Desvio padrão')

%% %%%%%%%%%%%%%%%% Fase
Exp_100R_F=Exp_100R(:,2);
Exp_100R_Fase=reshape(Exp_100R_F(:,1),208,102);
% Real
Exp_100R_R=abs(Exp_100R(:,3));
Exp_100R_Real=reshape(Exp_100R_R(:,1),208,102);

% Imaginária
Exp_100R_Im=Exp_100R(:,4);
Exp_100R_Imaginaria=reshape(Exp_100R_Im(:,1),208,102);

%% %%%% Experimentos com Resistor de 50R

Exp_50R=Res_200Re100Re50R(42849:end,:);

%%%%%%%%%%%%%%%%%%%%%%% Módulo
Exp_50R_Mod=Exp_50R(:,1);
Exp_50R_Modulo=reshape(Exp_50R_Mod(:,1),208,110);
% Par 34
R_34=Exp_50R_Modulo(1,:);
R_34m=mean(R_34)*ones(1,length(R_34));
R_34d=std(R_34)*ones(1,length(R_34));

figure(13)
plot(R_34)
hold on
plot(R_34m,'-.r')
plot(R_34d+R_34m,'--k')
plot(-R_34d+R_34m,'--k')
xlabel('Medições')
ylabel('Módulo [\Omega]')
legend('Valor medido','Média','Desvio padrão')

% Par 89
R_89=Exp_50R_Modulo(6,:);
R_89m=mean(R_89)*ones(1,length(R_89));
R_89d=std(R_89)*ones(1,length(R_89));

figure(14)
plot(R_89)
hold on
plot(R_89m,'-.r')
plot(R_89d+R_89m,'--k')
plot(-R_89d+R_89m,'--k')
xlabel('Medições')
ylabel('Módulo [\Omega]')
legend('Valor medido','Média','Desvio padrão')

%% %%%%%%%%%%%%%%%% Fase
Exp_50R_F=Exp_50R(:,2);
Exp_50R_Fase=reshape(Exp_50R_F(:,1),208,110);
% Real
Exp_50R_R=abs(Exp_50R(:,3));
Exp_150R_Real=reshape(Exp_50R_R(:,1),208,110);

% Imaginária
Exp_50R_Im=Exp_50R(:,4);
Exp_50R_Imaginaria=reshape(Exp_50R_Im(:,1),208,110);



%% plota resultados juntos
figure(15)
plot(50*ones(1,length(Exp_50R_Mod)),Exp_50R_Mod,'*r')
hold on
plot(4.7*ones(1,length(Exp_4R7_Mod)),Exp_4R7_Mod,'*b')
plot(100*ones(1,length(Exp_100R_Mod)),Exp_100R_Mod,'*k')
plot(150*ones(1,length(Exp_150R_Mod)),Exp_150R_Mod,'*c')
plot(200*ones(1,length(Exp_200R_Mod)),Exp_200R_Mod,'*r')
plot(500*ones(1,length(Exp_500R_Mod)),Exp_500R_Mod,'*b')
plot(1000*ones(1,length(Exp_1K_Mod)),Exp_1K_Mod,'*k')
plot((1:1100),(1:1100),'--');
plot((1:1100),[0.05*(1:1100)+(1:1100)],'-.');
plot((1:1100),[(1:1100)-0.05*(1:1100)],'-.');
grid on

xlabel('Valor Real [\Omega]')
ylabel('Valor Medido [\Omega]')
% legend('Valor medido','Média','Desvio padrão')

%%  Cálculo do RMSE

%%%% Valores medidos e reais

M4R7=4.7*ones(1,length(Exp_4R7_Mod));
RMSE_4R7=sqrt(sum((M4R7-Exp_4R7_Mod').^2)/length(M4R7));
% RMSE_4R7=RMSE_4R7/mean(M4R7)

M50R=50*ones(1,length(Exp_50R_Mod));
RMSE_50R=sqrt(sum((M50R-Exp_50R_Mod').^2)/length(M50R));
% NRMSE_50R=RMSE_50R/mean(M50R)

M100R=100*ones(1,length(Exp_100R_Mod));
RMSE_100R=sqrt(sum((M100R-Exp_100R_Mod').^2)/length(M100R));
% NRMSE_100R=RMSE_100R/mean(M100R)

M150R=150*ones(1,length(Exp_150R_Mod));
RMSE_150R=sqrt(sum((M150R-Exp_150R_Mod').^2)/length(M150R));
% NRMSE_150R=RMSE_150R/mean(M150R)

M200R=200*ones(1,length(Exp_200R_Mod));
RMSE_200R=sqrt(sum((M200R-Exp_200R_Mod').^2)/length(M200R));
% NRMSE_200R=RMSE_200R/mean(M200R)

M500R=500*ones(1,length(Exp_500R_Mod));
RMSE_500R=sqrt(sum((M500R-Exp_500R_Mod').^2)/length(M500R));
% NRMSE_500R=RMSE_500R/mean(M500R)

M1K=1000*ones(1,length(Exp_1K_Mod));
RMSE_1K=sqrt(sum((M1K-Exp_1K_Mod').^2)/length(M1K));
% NRMSE_1K=RMSE_500R/mean(M1K)

RMSE=[RMSE_50R RMSE_100R RMSE_150R RMSE_200R RMSE_500R RMSE_1K];
VR=[50 100 150 200 500 1000];

figure(16)
bar(VR,RMSE);
xlabel('Valor Real [\Omega]')
ylabel('RMSE [\Omega]')


%%  Cálculo do Erro Médio

%%%% Valores medidos e reais

EM_4R7=4.7-mean(Exp_4R7_Mod');
% EMN_4R7=EM_4R7/4.7

EM_50R=50-mean(Exp_50R_Mod');
% EMN_50R=EM_50R/50

EM_100R=100-mean(Exp_100R_Mod');
% EMN_100R=EM_100R/100

EM_150R=150-mean(Exp_150R_Mod');
% EMN_150R=EM_150R/150

EM_200R=200-mean(Exp_200R_Mod');
% EMN_200R=EM_200R/200

EM_500R=500-mean(Exp_500R_Mod');
% EMN_500R=EM_500R/500

EM_1K=1000-mean(Exp_1K_Mod');
% EMN_1K=EM_1K/1000



EM=[EM_4R7 EM_50R EM_100R EM_150R EM_200R EM_500R EM_1K];
VR=[4.7 50 100 150 200 500 1000];

figure(17)
bar(VR,EM);
xlabel('Valor Real [\Omega]')
ylabel('Erro Médio [\Omega]')

%% Circuitos RC
%%%% Circuito 1
C3=Circuitos_RC(3745:24960,:);
C3mod=C3(:,1);
C3modMedia=mean(C3mod);
C3Fase=C3(:,2);
Phase=C3Fase; % Retira os dados referente a fase
Phase=-1.*rad2deg(Phase); % converte para gaus
for i=1:length(Phase)
    if Phase(i)<0 && Phase(i)>=-90
        Phase(i)=Phase(i);
    elseif  Phase(i)<-90
        Phase(i)=(Phase(i)+360)./(-360);
    elseif Phase(i)>0 && Phase(i)<=90
        Phase(i)=(Phase(i))./(-360);
    elseif Phase(i)>90
        Phase(i)=Phase(i)-360;
    end
end
PhaseC3=Phase;
PhaseC3(PhaseC3<=-180)=[];
C3FaseMedia=mean(PhaseC3);

%%%% Circuito 2
C2=Circuitos_RC(24961:46176,:);
C2mod=C2(:,1);
C2modMedia=mean(C2mod);
C2Fase=C2(:,2);

Phase=C2Fase; % Retira os dados referente a fase
Phase=-1.*rad2deg(Phase); % converte para gaus
for i=1:length(Phase)
    if Phase(i)<0 && Phase(i)>=-90
        Phase(i)=Phase(i);
    elseif  Phase(i)<-90
        Phase(i)=(Phase(i)+360)./(-360);
    elseif Phase(i)>0 && Phase(i)<=90
        Phase(i)=(Phase(i))./(-360);
    elseif Phase(i)>90
        Phase(i)=Phase(i)-360;
    end
end
PhaseC2=Phase;
PhaseC2(PhaseC2<=-180)=[];
C2FaseMedia=mean(PhaseC2);



%%%% Circuito 3
C1=Circuitos_RC(46177:end,:);
C1mod=C1(:,1);
C1modMedia=mean(C1mod);
C1Fase=C1(:,2);
Phase=C1Fase; % Retira os dados referente a fase
Phase=-1.*rad2deg(Phase); % converte para gaus
for i=1:length(Phase)
    if Phase(i)<0 && Phase(i)>=-90
        Phase(i)=Phase(i);
    elseif  Phase(i)<-90
        Phase(i)=(Phase(i)+360)./(-360);
    elseif Phase(i)>0 && Phase(i)<=90
        Phase(i)=(Phase(i))./(-360);
    elseif Phase(i)>90
        Phase(i)=Phase(i)-360;
    end
end
PhaseC1=Phase;
PhaseC1(PhaseC1<=-180)=[];
C1FaseMedia=mean(PhaseC1);

Cir_Mod_LCX=[430.554 679.974 319.731];
Cir_Mod_Teo=[429.929 678.883 319.904];
Cir_Mod_AD=[432.49 679.18 321.37];
Cir_Mod_Tomo=[C1modMedia C2modMedia C3modMedia];
Cir_Mod=[Cir_Mod_LCX;Cir_Mod_Teo;Cir_Mod_AD;Cir_Mod_Tomo];
figure(18)
bar(Cir_Mod')
xlabel('Circuito');
ylabel('Módulo [\Omega]');
legend('LCX','Teórico','AD5933','Tomo')

Cir_Pha_LCX=[-0.777 -12.198 -0.907];
Cir_Pha_Teo=[-0.82042 -12.6098 -0.94466];
Cir_Pha_AD=[-1.04679 -13.022 -1.11727];
Cir_Pha_Tomo=[C1FaseMedia C2FaseMedia C3FaseMedia];
Cir_Pha=[Cir_Pha_LCX;Cir_Pha_Teo;Cir_Pha_AD;Cir_Pha_Tomo];
figure(19)
bar(Cir_Pha')
xlabel('Circuito');
ylabel('Fase [°]');
legend('LCX','Teórico','AD5933','Tomo','Location','southeast');
