clc; clear all;
%% Carrega os resultados
load Experimentos.txt

%% Organiza
Mod=Experimentos(:,1);
Mod_Mat=reshape(Mod,208,110);
Mod_Mat=Mod_Mat';
%% Separa os experimentos

Vref=Mod_Mat(1:5,:);
Vref=mean(Vref);
%%
Exp1=Mod_Mat(6:10,:);
Exp1=mean(Exp1);
%%
Exp2=Mod_Mat(11:15,:);
Exp2=mean(Exp2);
%%
Exp3=Mod_Mat(16:20,:);
Exp3=mean(Exp3);
%%
Exp4=Mod_Mat(21:25,:);
Exp4=mean(Exp4);
%%
Exp5=Mod_Mat(26:30,:);
Exp5=mean(Exp5);
%%
Exp6=Mod_Mat(31:35,:);
Exp6=mean(Exp6);
%%
Exp7=Mod_Mat(36:40,:);
Exp7=mean(Exp7);
%%
Exp8=Mod_Mat(41:45,:);
Exp8=mean(Exp8);
%%
Exp9=Mod_Mat(46:50,:);
Exp9=mean(Exp9);
%%
Exp10=Mod_Mat(51:55,:);
Exp10=mean(Exp10);
%%
Exp11=Mod_Mat(56:60,:);
Exp11=mean(Exp11);
%%
Exp12=Mod_Mat(61:64,:);
Exp12=mean(Exp12);
%%
Exp13=Mod_Mat(66:70,:);
Exp13=mean(Exp13);
%%
Exp14=Mod_Mat(71:75,:);
Exp14=mean(Exp14);
%%
Exp15=Mod_Mat(76:80,:);
Exp15=mean(Exp15);
%%
Exp16=Mod_Mat(81:85,:);
Exp16=mean(Exp16);
%%
Exp17=Mod_Mat(86:90,:);
Exp17=mean(Exp17);
%%
Exp18=Mod_Mat(91:95,:);
Exp18=mean(Exp18);
%%
Exp19=Mod_Mat(96:100,:);
Exp19=mean(Exp19);
%%
Exp20=Mod_Mat(101:105,:);
Exp20=mean(Exp20);
%%
Exp21=Mod_Mat(106:110,:);
Exp21=mean(Exp21);

