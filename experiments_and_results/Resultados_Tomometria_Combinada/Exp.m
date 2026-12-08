clc; clear all;
%% Carrega os resultados
load RECORDS.txt

%% Organiza
Mod=RECORDS(:,1);
Mod(Mod>100)=[];
Mod_Mat=reshape(Mod,16,224);
% Mod_Mat=Mod_Mat;
%%%%%%%% Separa os experimentos
%% % Experimento -  sensor sem inclusões
Exp_1=Mod(1:1120);   
Exp_1_Mat=reshape(Exp_1,[],5);
Vref=mean(Exp_1_Mat');
Vref_mat=reshape(Vref,16,14); % matriz com os cinco experimentos
Vref_Prot_1=Vref_mat(:,1); % A---B---C---D---
Vref_Prot_2=Vref_mat(:,2); % AA--BB--CC--DD-
Vref_Prot_3=Vref_mat(:,3); % AAA-BBB-CCC-DDD-
Vref_Prot_4=Vref_mat(:,4); % AAAABBBBCCCCDDDD
Vref_Prot_5=Vref_mat(:,5); % AAABBBCCCCCDDDDD
Vref_Prot_6=Vref_mat(:,6); % AABBCCCCCCDDDDDD
Vref_Prot_7=Vref_mat(:,7); % ABCCCCCCCDDDDDDD
Vref_Prot_8=Vref_mat(:,8); % A---C---B---D---
Vref_Prot_9=Vref_mat(:,9);   % AA--CC--BB--DD--
Vref_Prot_10=Vref_mat(:,10); % AAA-CCC-BBB-DDD-
Vref_Prot_11=Vref_mat(:,11); % AAAACCCCBBBBDDDD
Vref_Prot_12=Vref_mat(:,12); % AAACCCCCBBBDDDDD
Vref_Prot_13=Vref_mat(:,13); % AACCCCCCBBDDDDDD
Vref_Prot_14=Vref_mat(:,14); % ACCCCCCCBDDDDDDD
figure(1)
plot(Vref_mat)
xlabel('medição')
ylabel('Módulo [\Omega]')
legend('A---B---C---D---','AA--BB--CC--DD-','AAA-BBB-CCC-DDD-','AAAABBBBCCCCDDDD','AAABBBCCCCCDDDDD',...
    'AABBCCCCCCDDDDDD','ABCCCCCCCDDDDDDD','A---C---B---D---','AA--CC--BB--DD--','AAA-CCC-BBB-DDD-','AAAACCCCBBBBDDDD',...
    'AAACCCCCBBBDDDDD','AACCCCCCBBDDDDDD','ACCCCCCCBDDDDDDD')
figure(2)
plot(Vref_Prot_1,'--b')
hold on
plot(Vref_Prot_2,'--r')
plot(Vref_Prot_3,'--g')
plot(Vref_Prot_4,'--k')
plot(Vref_Prot_5,'-.b')
plot(Vref_Prot_6,'-.r')
plot(Vref_Prot_7,'-.g')
xlabel('medição')
ylabel('Módulo [\Omega]')
legend('A---B---C---D---','AA--BB--CC--DD-','AAA-BBB-CCC-DDD-','AAAABBBBCCCCDDDD','AAABBBCCCCCDDDDD',...
    'AABBCCCCCCDDDDDD','ABCCCCCCCDDDDDDD')
title('Protocolo adjacente')

figure(3)
plot(Vref_Prot_8,'--b')
hold on
plot(Vref_Prot_9,'--r')
plot(Vref_Prot_10,'--g')
plot(Vref_Prot_11,'--k')
plot(Vref_Prot_12,'-.b')
plot(Vref_Prot_13,'-.r')
plot(Vref_Prot_14,'-.g')
xlabel('medição')
ylabel('Módulo [\Omega]')
legend('A---C---B---D---','AA--CC--BB--DD--','AAA-CCC-BBB-DDD-','AAAACCCCBBBBDDDD',...
    'AAACCCCCBBBDDDDD','AACCCCCCBBDDDDDD','ACCCCCCCBDDDDDDD')
title('Protocolo oposto')
Vref_teste=mean(Vref_Prot_7)
%% % Experimento -  sensor com inclusão próximo ao eletrodo 1
Exp_2=Mod(1121:2464);  
Exp_2_Mat=reshape(Exp_2,[],6);
Vref=mean(Exp_2_Mat');
Vref_mat=reshape(Vref,16,14); % matriz com os cinco experimentos
Vref_Prot_1=Vref_mat(:,1); % A---B---C---D---
Vref_Prot_2=Vref_mat(:,2); % AA--BB--CC--DD-
Vref_Prot_3=Vref_mat(:,3); % AAA-BBB-CCC-DDD-
Vref_Prot_4=Vref_mat(:,4); % AAAABBBBCCCCDDDD
Vref_Prot_5=Vref_mat(:,5); % AAABBBCCCCCDDDDD
Vref_Prot_6=Vref_mat(:,6); % AABBCCCCCCDDDDDD
Vref_Prot_7=Vref_mat(:,7); % ABCCCCCCCDDDDDDD
Vref_Prot_8=Vref_mat(:,8); % A---C---B---D---
Vref_Prot_9=Vref_mat(:,9);   % AA--CC--BB--DD--
Vref_Prot_10=Vref_mat(:,10); % AAA-CCC-BBB-DDD-
Vref_Prot_11=Vref_mat(:,11); % AAAACCCCBBBBDDDD
Vref_Prot_12=Vref_mat(:,12); % AAACCCCCBBBDDDDD
Vref_Prot_13=Vref_mat(:,13); % AACCCCCCBBDDDDDD
Vref_Prot_14=Vref_mat(:,14); % ACCCCCCCBDDDDDDD
figure(4)
plot(Vref_mat)
xlabel('medição')
ylabel('Módulo [\Omega]')
legend('A---B---C---D---','AA--BB--CC--DD-','AAA-BBB-CCC-DDD-','AAAABBBBCCCCDDDD','AAABBBCCCCCDDDDD',...
    'AABBCCCCCCDDDDDD','ABCCCCCCCDDDDDDD','A---C---B---D---','AA--CC--BB--DD--','AAA-CCC-BBB-DDD-','AAAACCCCBBBBDDDD',...
    'AAACCCCCBBBDDDDD','AACCCCCCBBDDDDDD','ACCCCCCCBDDDDDDD')
figure(5)
plot(Vref_Prot_1,'--b')
hold on
plot(Vref_Prot_2,'--r')
plot(Vref_Prot_3,'--g')
plot(Vref_Prot_4,'--k')
plot(Vref_Prot_5,'-.b')
plot(Vref_Prot_6,'-.r')
plot(Vref_Prot_7,'-.g')
xlabel('medição')
ylabel('Módulo [\Omega]')
legend('A---B---C---D---','AA--BB--CC--DD-','AAA-BBB-CCC-DDD-','AAAABBBBCCCCDDDD','AAABBBCCCCCDDDDD',...
    'AABBCCCCCCDDDDDD','ABCCCCCCCDDDDDDD')
title('Protocolo adjacente')

figure(6)
plot(Vref_Prot_8,'--b')
hold on
plot(Vref_Prot_9,'--r')
plot(Vref_Prot_10,'--g')
plot(Vref_Prot_11,'--k')
plot(Vref_Prot_12,'-.b')
plot(Vref_Prot_13,'-.r')
plot(Vref_Prot_14,'-.g')
xlabel('medição')
ylabel('Módulo [\Omega]')
legend('A---C---B---D---','AA--CC--BB--DD--','AAA-CCC-BBB-DDD-','AAAACCCCBBBBDDDD',...
    'AAACCCCCBBBDDDDD','AACCCCCCBBDDDDDD','ACCCCCCCBDDDDDDD')
title('Protocolo oposto')
Exp1_teste=mean(Vref_Prot_7)
%% % Experimento -  sensor com inclusão no centro
Exp_3=Mod(2465:end);  
Exp_3_Mat=reshape(Exp_3,[],5);
Vref=mean(Exp_3_Mat');
Vref_mat=reshape(Vref,16,14); % matriz com os cinco experimentos
Vref_Prot_1=Vref_mat(:,1); % A---B---C---D---
Vref_Prot_2=Vref_mat(:,2); % AA--BB--CC--DD-
Vref_Prot_3=Vref_mat(:,3); % AAA-BBB-CCC-DDD-
Vref_Prot_4=Vref_mat(:,4); % AAAABBBBCCCCDDDD
Vref_Prot_5=Vref_mat(:,5); % AAABBBCCCCCDDDDD
Vref_Prot_6=Vref_mat(:,6); % AABBCCCCCCDDDDDD
Vref_Prot_7=Vref_mat(:,7); % ABCCCCCCCDDDDDDD
Vref_Prot_8=Vref_mat(:,8); % A---C---B---D---
Vref_Prot_9=Vref_mat(:,9);   % AA--CC--BB--DD--
Vref_Prot_10=Vref_mat(:,10); % AAA-CCC-BBB-DDD-
Vref_Prot_11=Vref_mat(:,11); % AAAACCCCBBBBDDDD
Vref_Prot_12=Vref_mat(:,12); % AAACCCCCBBBDDDDD
Vref_Prot_13=Vref_mat(:,13); % AACCCCCCBBDDDDDD
Vref_Prot_14=Vref_mat(:,14); % ACCCCCCCBDDDDDDD
figure(7)
plot(Vref_mat)
xlabel('medição')
ylabel('Módulo [\Omega]')
legend('A---B---C---D---','AA--BB--CC--DD-','AAA-BBB-CCC-DDD-','AAAABBBBCCCCDDDD','AAABBBCCCCCDDDDD',...
    'AABBCCCCCCDDDDDD','ABCCCCCCCDDDDDDD','A---C---B---D---','AA--CC--BB--DD--','AAA-CCC-BBB-DDD-','AAAACCCCBBBBDDDD',...
    'AAACCCCCBBBDDDDD','AACCCCCCBBDDDDDD','ACCCCCCCBDDDDDDD')
figure(8)
plot(Vref_Prot_1,'--b')
hold on
plot(Vref_Prot_2,'--r')
plot(Vref_Prot_3,'--g')
plot(Vref_Prot_4,'--k')
plot(Vref_Prot_5,'-.b')
plot(Vref_Prot_6,'-.r')
plot(Vref_Prot_7,'-.g')
xlabel('medição')
ylabel('Módulo [\Omega]')
legend('A---B---C---D---','AA--BB--CC--DD-','AAA-BBB-CCC-DDD-','AAAABBBBCCCCDDDD','AAABBBCCCCCDDDDD',...
    'AABBCCCCCCDDDDDD','ABCCCCCCCDDDDDDD')
title('Protocolo adjacente')

figure(9)
plot(Vref_Prot_8,'--b')
hold on
plot(Vref_Prot_9,'--r')
plot(Vref_Prot_10,'--g')
plot(Vref_Prot_11,'--k')
plot(Vref_Prot_12,'-.b')
plot(Vref_Prot_13,'-.r')
plot(Vref_Prot_14,'-.g')
xlabel('medição')
ylabel('Módulo [\Omega]')
legend('A---C---B---D---','AA--CC--BB--DD--','AAA-CCC-BBB-DDD-','AAAACCCCBBBBDDDD',...
    'AAACCCCCBBBDDDDD','AACCCCCCBBDDDDDD','ACCCCCCCBDDDDDDD')
title('Protocolo oposto')
Exp2_teste=mean(Vref_Prot_7)
%% estimativa da fração
Vnorm=(Exp2_teste-Vref_teste)/Vref_teste
Area_sensor=pi*50^2;
Area_obj=pi*15^2;
Frac=Area_obj/Area_sensor