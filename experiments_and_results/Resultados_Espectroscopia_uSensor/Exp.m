clc; clear all;
%% Carrega os resultados
load Exp_1.mat
load Exp_2.mat
load Exp_3.mat
load Exp_4.mat
load Exp_5.mat

%% Organiza
Mod_Exp_1=Exp1(2:end,2);
Mod_Exp_2=Exp2(2:end,2);
Mod_Exp_3=Exp3(2:end,2);
Mod_Exp_4=Exp4(2:end,2);
Mod_Exp_5=Exp5(2:end,2);

Pha_Exp_1=Exp1(2:end,3);
Pha_Exp_2=Exp2(2:end,3);
Pha_Exp_3=Exp3(2:end,3);
Pha_Exp_4=Exp4(2:end,3);
Pha_Exp_5=Exp5(2:end,3);
%% Figuras
figure(1)
plot(Mod_Exp_2)
xlabel('Frquência [Hz]')
ylabel('Módulo [\Omega]')
hold on
plot(Mod_Exp_3,'--')
plot(Mod_Exp_4,'-.')
legend('2,02 mS/cm','3,74 mS/cm','6,16 mS/cm')

figure(2)
plot(Pha_Exp_2)
hold on
plot(Pha_Exp_3,'--')
plot(Pha_Exp_4,'-.')
xlabel('Frquência [Hz]')
ylabel('Fase [°]')
legend('2,02 mS/cm','3,74 mS/cm','6,16 mS/cm')