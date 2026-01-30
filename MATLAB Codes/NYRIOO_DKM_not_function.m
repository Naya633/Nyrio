clc
clear
syms  DH1 th1 th2 th3 th4 th5 th6 l1 l2 l3 l4 l6  wx wy wz 
 l1=183;
 l2=210;
 l3=30;
 l4=221.5;
 l5=23.7;
 l6=5.5;
 % it can be L7=0 or L7=50
%  l7=118.42;
%  l8=23;
 l7=0;
 l8=0;
DH0w0  =[ 0     pi/2    l1    th1;
         l2     0       0     th2+pi/2;
         l3     pi/2    0     th3;
         0      0       l4    0;];
      
DHw0w3=[0     -pi/2   0      th4;
        0      pi/2   0      th5;
        0      0      0      th6;];
      
DHw3ee=[0      pi/2   l5     pi/2;
        0      0      -l6    pi/2;
        l7     0      0      0
      ];  
  
  T0w0=eye(4);
  Tw0w3=eye(4);
  Tw3ee=eye(4);
for i=1:size(DH0w0,1)
  
     Ti=DH_Matrix(DH0w0(i,1),DH0w0(i,2),DH0w0(i,3),DH0w0(i,4));
     
    
    T0w0=simplify(T0w0*Ti);
end
for i=1:size(DHw0w3,1)
  
     Ti=DH_Matrix(DHw0w3(i,1),DHw0w3(i,2),DHw0w3(i,3),DHw0w3(i,4));
     
    
    Tw0w3=simplify(Tw0w3*Ti);
end
for i=1:size(DHw3ee,1)
  
     Ti=DH_Matrix(DHw3ee(i,1),DHw3ee(i,2),DHw3ee(i,3),DHw3ee(i,4));
     
    
    Tw3ee=(Tw3ee*Ti);
end
% R=EulerMatrix( psi,theta,phi )
% T0E=[0 -1  0  dx;
%      1  0  0  dy;
%      0  0  1  dz;
%      0  0  0  1
%     
% ]
T0E=T0w0*Tw0w3*Tw3ee;
% th1=1.5708;
% th2=0.5236;
% th3=0.7854;
% th4=1.5708;
% th5=1.0472;
% th6=0.2618;
%T0E=subs(T0E,[th1,th2,th3,th4,th5,th6],[1.5708,0.5236,0.7854,1.5708,1.0472,0.2618])
T0E=subs(T0E,[th1,th2,th3,th4,th5,th6],[0,0,0,pi/12,pi/12,pi/12])
% T0E=subs(T0E,[th1,th2,th3,th4,th5,th6],[pi/2,-pi/4,pi/12,0,pi/3,pi/6])
% T0E=subs(T0E,[th1,th2,th3,th4,th5,th6],[pi/4,pi/6,0,pi/6,pi/12,pi/3])
T0E=double(T0E)
 R=[T0E(1,1) T0E(1,2) T0E(1,3);
     T0E(2,1) T0E(2,2) T0E(2,3);
     T0E(3,1) T0E(3,2) T0E(3,3);];
 Ex=T0E(1,4);
 Ey=T0E(2,4);
 Ez=T0E(3,4);
[psi,theta,phi]=EulerAngles(double( R) )
[ Alpha, Beta,Gamma ] = RPYAngles(double( R) )
   
T=table([Ex;Ey;Ez],categorical({'Psi';'Theta';'Phi'}),[psi;theta;phi],categorical({'Alpha';'Beta';'Gamma'}),[Alpha; Beta;Gamma],...
    'VariableNames',{'Position','Euler Angles','Euler Orientation','RPY Angles','RPY Orientation'},...
    'RowNames',{'Ex','Ey','Ez'})
      
