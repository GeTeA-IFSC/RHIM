clc;clear all;
%%
load Circuit1Z.mat;
load Circuit1P;
load Circuit2Z;
load Circuit2P;
load Circuit3Z;
load Circuit3P;
load Circuit1AD;
load Circuit2AD;
load Circuit3AD;
load Circuit1ADn;
load Circuit2ADn;
load Circuit3ADn;
load Circuito2;
%% tratamento dos dados do AD5933
% Circuit2ADn(1,:)=[]; %retira a primeira linha
Circuit2ADn(1,:)=[]; %retira a primeira linha
% Dados=Circuit2ADn;
Dados=Circuit2ADn;
Phase=Dados(:,3); % Retira os dados referente a fase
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


Circuit1ADn(1,:)=[]; %retira a primeira linha
Dados=Circuit1ADn;
Phase=Dados(:,3); % Retira os dados referente a fase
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

Circuit3ADn(1,:)=[]; %retira a primeira linha
Dados=Circuit3ADn;
Phase=Dados(:,3); % Retira os dados referente a fase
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
%%
fig = openfig('Circuit_1_RI.fig');
fig = gcf;
axObjs = fig.Children;
dataObjs = axObjs.Children;
Real = dataObjs(1).XData;
Imaginario = dataObjs(1).YData;
Mod_C1=sqrt(Real.^2+Imaginario.^2);
Pha_C1=rad2deg(atan(-Imaginario./Real));

fig = openfig('Circuit_2_RI.fig');
fig = gcf;
axObjs = fig.Children;
dataObjs = axObjs.Children;
Real = dataObjs(1).XData;
Imaginario = dataObjs(1).YData;
Mod_C2=sqrt(Real.^2+Imaginario.^2);
Pha_C2=rad2deg(atan(-Imaginario./Real));

fig = openfig('Circuit_3_RI.fig');
fig = gcf;
axObjs = fig.Children;
dataObjs = axObjs.Children;
Real = dataObjs(1).XData;
Imaginario = dataObjs(1).YData;
Mod_C3=sqrt(Real.^2+Imaginario.^2);
Pha_C3=rad2deg(atan(-Imaginario./Real));

%% Circuito 1
figure(4)
subplot(2,1,1)
loglog(Mod_C1)
title('Circuito 1')
hold on
loglog(Circuit1Z(:,2),'--')
loglog(Circuit1ADn(2:end,2),'-.')
xlabel('Frequência [kHz]')
ylabel ('Módulo [\Omega]')
legend('Simulado','LCX','AD5933')
subplot(2,1,2)
semilogx(Pha_C1)
hold on
semilogx(Circuit1P(:,2),'--')
semilogx(PhaseC1,'-.')
xlabel('Frequência [kHz]')
ylabel ('Fase [°]')
legend('Simulado','LCX','AD5933')
%% Circuito 2
figure(5)
subplot(2,1,1)
loglog(Mod_C2)
title('Circuito 2')
hold on
loglog(Circuit2Z(:,2),'--')
loglog(Circuit2ADn(:,2),'-.')
xlabel('Frequência [kHz]')
ylabel ('Módulo [\Omega]')
legend('Simulado','LCX','AD5933')
subplot(2,1,2)
semilogx(Pha_C2)
hold on
semilogx(Circuit2P(:,2),'--')
semilogx(PhaseC2,'-.')
xlabel('Frequência [kHz]')
ylabel ('Fase [°]')
legend('Simulado','LCX','AD5933')
%% Circuito 3
figure(6)
subplot(2,1,1)
loglog(Mod_C3)
title('Circuito 3')
hold on
loglog(Circuit3Z(:,2),'--')
loglog(Circuit3ADn(2:end,2),'-.')
xlabel('Frequência [kHz]')
ylabel ('Módulo [\Omega]')
legend('Simulado','LCX','AD5933')
subplot(2,1,2)
semilogx(Pha_C3)
hold on
semilogx(Circuit3P(:,2),'--')
semilogx(PhaseC3,'-.')
xlabel('Frequência [kHz]')
ylabel ('Fase [°]')
legend('Simulado','LCX')
legend('Simulado','LCX','AD5933')

%% Erro Absoluto de medição - Circuito 1
Z_Ab_erro_LCX= Circuit1Z(:,2)-Mod_C1';
P_Ab_erro_LCX= Circuit1P(:,2)-Pha_C1';
Z_Ab_erro_AD= Circuit1ADn(:,2)-Mod_C1(1:90)';
P_Ab_erro_AD= PhaseC1-Pha_C1(1:90)';
figure(7)
subplot(2,1,1)
plot(Z_Ab_erro_LCX)
hold on
plot(Z_Ab_erro_AD)
xlabel('Frequência [kHz]')
ylabel ('Erro do Módulo [\Omega]')
legend('LCX','AD5933')
title('Erro Absoluto - Circuito 1')
subplot(2,1,2)
plot(P_Ab_erro_LCX)
hold on
plot(P_Ab_erro_AD)
xlabel('Frequência [kHz]')
ylabel ('Erro da Fase [°]')
legend('LCX','AD5933')
%% Erro Absoluto de medição - Circuito 2
Z_Ab_erro_LCX= Circuit2Z(:,2)-Mod_C2';
P_Ab_erro_LCX= Circuit2P(:,2)-Pha_C2';
Z_Ab_erro_AD= Circuit2ADn(:,2)-Mod_C2(1:90)';
P_Ab_erro_AD= PhaseC2-Pha_C2(1:90)';
figure(8)
subplot(2,1,1)
plot(Z_Ab_erro_LCX)
title('Erro Absoluto - Circuito 2')
hold on
plot(Z_Ab_erro_AD)
xlabel('Frequência [kHz]')
ylabel ('Erro do Módulo [\Omega]')
legend('LCX','AD5933')
subplot(2,1,2)
plot(P_Ab_erro_LCX)
hold on
plot(P_Ab_erro_AD)
xlabel('Frequência [kHz]')
ylabel ('Erro da Fase [°]')
legend('LCX','AD5933')

%% Erro Absoluto de medição - Circuito 3
Z_Ab_erro_LCX= Circuit3Z(:,2)-Mod_C3';
P_Ab_erro_LCX= Circuit3P(:,2)-Pha_C3';
Z_Ab_erro_AD= Circuit3ADn(:,2)-Mod_C3(1:90)';
P_Ab_erro_AD= PhaseC3-Pha_C3(1:90)';
figure(9)
subplot(2,1,1)
plot(Z_Ab_erro_LCX)
title('Erro Absoluto - Circuito 3')
hold on
plot(Z_Ab_erro_AD)
xlabel('Frequência [kHz]')
ylabel ('Erro do Módulo [\Omega]')
legend('LCX','AD5933')
subplot(2,1,2)
plot(P_Ab_erro_LCX)
hold on
plot(P_Ab_erro_AD)
xlabel('Frequência [kHz]')
ylabel ('Erro da Fase [°]')
legend('LCX','AD5933')

%% Erro Percentual de medição - Circuito 1
Z_Ab_erro_LCX= Circuit1Z(:,2)-Mod_C1';
Z_P_erro_LCX=(Z_Ab_erro_LCX./Mod_C1').*100;
P_Ab_erro_LCX= Circuit1P(:,2)-Pha_C1';
P_P_erro_LCX=(P_Ab_erro_LCX./Pha_C1').*100;
Z_Ab_erro_AD= Circuit1ADn(:,2)-Mod_C1(1:90)';
Z_P_erro_AD=(Z_Ab_erro_AD./Mod_C1(1:90)').*100;
P_Ab_erro_AD= PhaseC1-Pha_C1(1:90)';
P_P_erro_AD=(P_Ab_erro_AD./Pha_C1(1:90)').*100;
figure(10)
subplot(2,1,1)
plot(Z_P_erro_LCX)
title('Erro Percentual - Circuito 1')
hold on
plot(Z_P_erro_AD)
xlabel('Frequência [kHz]')
ylabel ('Erro do Módulo [%]')
legend('LCX','AD5933')
subplot(2,1,2)
plot(P_P_erro_LCX)
hold on
plot(P_P_erro_AD)
xlabel('Frequência [kHz]')
ylabel ('Erro da Fase [%]')
legend('LCX','AD5933')

%% Erro Percentual de medição - Circuito 1
Z_Ab_erro_LCX= Circuit2Z(:,2)-Mod_C2';
Z_P_erro_LCX=(Z_Ab_erro_LCX./Mod_C2').*100;
P_Ab_erro_LCX= Circuit2P(:,2)-Pha_C2';
P_P_erro_LCX=(P_Ab_erro_LCX./Pha_C2').*100;
Z_Ab_erro_AD= Circuit2ADn(:,2)-Mod_C2(1:90)';
Z_P_erro_AD=(Z_Ab_erro_AD./Mod_C2(1:90)').*100;
P_Ab_erro_AD= PhaseC2-Pha_C2(1:90)';
P_P_erro_AD=(P_Ab_erro_AD./Pha_C2(1:90)').*100;
figure(11)
subplot(2,1,1)
plot(Z_P_erro_LCX)
title('Erro Percentual - Circuito 2')
hold on
plot(Z_P_erro_AD)
xlabel('Frequência [kHz]')
ylabel ('Erro do Módulo [%]')
legend('LCX','AD5933')
subplot(2,1,2)
plot(P_P_erro_LCX)
hold on
plot(P_P_erro_AD)
xlabel('Frequência [kHz]')
ylabel ('Erro da Fase [%]')
legend('LCX','AD5933')

%% Erro Percentual de medição - Circuito 3
Z_Ab_erro_LCX= Circuit3Z(:,2)-Mod_C3';
Z_P_erro_LCX=(Z_Ab_erro_LCX./Mod_C3').*100;
P_Ab_erro_LCX= Circuit3P(:,2)-Pha_C3';
P_P_erro_LCX=(P_Ab_erro_LCX./Pha_C3').*100;
Z_Ab_erro_AD= Circuit3ADn(:,2)-Mod_C3(1:90)';
Z_P_erro_AD=(Z_Ab_erro_AD./Mod_C3(1:90)').*100;
P_Ab_erro_AD= PhaseC3-Pha_C3(1:90)';
P_P_erro_AD=(P_Ab_erro_AD./Pha_C3(1:90)').*100;
figure(12)
subplot(2,1,1)
plot(Z_P_erro_LCX)
title('Erro Percentual - Circuito 3')
hold on
plot(Z_P_erro_AD)
xlabel('Frequência [kHz]')
ylabel ('Erro do Módulo [%]')
legend('LCX','AD5933')
subplot(2,1,2)
plot(P_P_erro_LCX)
hold on
plot(P_P_erro_AD)
xlabel('Frequência [kHz]')
ylabel ('Erro da Fase [%]')
legend('LCX','AD5933')
%% RMSE e NRMSE
%%% Circuito 1
Ze_C1= Circuit1Z(:,2);
Za_C1=Mod_C1';
Zrmse_LCX_C1=sqrt(sum((Za_C1-Ze_C1).^2)/length(Za_C1));
Znrmse_LCX_C1=Zrmse_LCX_C1/mean(Za_C1);

Pe_C1= Circuit1P(:,2);
Pa_C1=Pha_C1';
Prmse_LCX_C1=sqrt(sum((Pa_C1-Pe_C1).^2)/length(Pa_C1));
Pnrmse_LCX_C1=Prmse_LCX_C1/mean(Pa_C1);

Ze_C1= Circuit1ADn(:,2);
Zrmse_AD_C1=sqrt(sum((Za_C1(1:90)-Ze_C1).^2)/length(Za_C1));
Znrmse_AD_C1=Zrmse_AD_C1/mean(Za_C1(1:90));

Pe_C1= PhaseC1;
Prmse_AD_C1=sqrt(sum((Pa_C1(1:90)-Pe_C1).^2)/length(Pa_C1));
Pnrmse_AD_C1=Prmse_AD_C1/mean(Pa_C1(1:90));

%%% Circuito 2
Ze_C2= Circuit2Z(:,2);
Za_C2=Mod_C2';
Zrmse_LCX_C2=sqrt(sum((Za_C2-Ze_C2).^2)/length(Za_C2));
Znrmse_LCX_C2=Zrmse_LCX_C2/mean(Za_C2);

Pe_C2= Circuit2P(:,2);
Pa_C2=Pha_C2';
Prmse_LCX_C2=sqrt(sum((Pa_C2-Pe_C2).^2)/length(Pa_C2));
Pnrmse_LCX_C2=Prmse_LCX_C2/mean(Pa_C2);

Ze_C2= Circuit2ADn(:,2);
Zrmse_AD_C2=sqrt(sum((Za_C2(1:90)-Ze_C2).^2)/length(Za_C2));
Znrmse_AD_C2=Zrmse_AD_C2/mean(Za_C2(1:90));

Pe_C2= PhaseC2;
Prmse_AD_C2=sqrt(sum((Pa_C2(1:90)-Pe_C2).^2)/length(Pa_C2));
Pnrmse_AD_C2=Prmse_AD_C2/mean(Pa_C2(1:90));

%%% Circuito 3
Ze_C3= Circuit3Z(:,2);
Za_C3=Mod_C3';
Zrmse_LCX_C3=sqrt(sum((Za_C3-Ze_C3).^2)/length(Za_C3));
Znrmse_LCX_C3=Zrmse_LCX_C3/mean(Za_C3);

Pe_C3= Circuit3P(:,2);
Pa_C3=Pha_C3';
Prmse_LCX_C3=sqrt(sum((Pa_C3-Pe_C3).^2)/length(Pa_C3));
Pnrmse_LCX_C3=Prmse_LCX_C3/mean(Pa_C3);

Ze_C3= Circuit3ADn(:,2);
Zrmse_AD_C3=sqrt(sum((Za_C3(1:90)-Ze_C3).^2)/length(Za_C3));
Znrmse_AD_C3=Zrmse_AD_C3/mean(Za_C3(1:90));

Pe_C3= PhaseC3;
Prmse_AD_C3=sqrt(sum((Pa_C3(1:90)-Pe_C3).^2)/length(Pa_C3));
Pnrmse_AD_C3=Prmse_AD_C3/mean(Pa_C3(1:90));
%%
figure(13)
x = categorical({'Circuito 1','Circuito 2','Circuito 3'});
x = reordercats(x,{'Circuito 1','Circuito 2','Circuito 3'});
vals = [Zrmse_LCX_C1 Zrmse_AD_C1; Zrmse_LCX_C2 Zrmse_AD_C2;Zrmse_LCX_C3 Zrmse_AD_C3];
b = bar(x,vals);
ylabel('RMSE [\Omega]')
legend('LCX','AD5933')
title('NRMSE - Magnitude')

figure(14)
x = categorical({'Circuito 1','Circuito 2','Circuito 3'});
x = reordercats(x,{'Circuito 1','Circuito 2','Circuito 3'});
vals = [Prmse_LCX_C1 Prmse_AD_C1; Prmse_LCX_C2 Prmse_AD_C2;Prmse_LCX_C3 Prmse_AD_C3];
b = bar(x,vals);
ylabel('RMSE [°]')
legend('LCX','AD5933')
title('RMSE - Fase')

%% NRMSE
figure(15)
x = categorical({'Circuito 1','Circuito 2','Circuito 3'});
x = reordercats(x,{'Circuito 1','Circuito 2','Circuito 3'});
vals = [100*abs(Znrmse_LCX_C1) 100*abs(Znrmse_AD_C1); 100*abs(Znrmse_LCX_C2) 100*abs(Znrmse_AD_C2);100*abs(Znrmse_LCX_C3) 100*abs(Znrmse_AD_C3)];
b = bar(x,vals);
ylabel('NRMSE [%]')
legend('LCX','AD5933')
title('NRMSE - Magnitude')

figure(16)
x = categorical({'Circuito 1','Circuito 2','Circuito 3'});
x = reordercats(x,{'Circuito 1','Circuito 2','Circuito 3'});
vals = [100*abs(Pnrmse_LCX_C1) 100*abs(Pnrmse_AD_C1); 100*abs(Pnrmse_LCX_C2) 100*abs(Pnrmse_AD_C2);100*abs(Pnrmse_LCX_C3) 100*abs(Pnrmse_AD_C3)];
b = bar(x,vals);
ylabel('NRMSE [%]')
legend('LCX','AD5933')
title('NRMSE - Fase')
