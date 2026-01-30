    clc
clear
syms  DH1 th1 th2 th3 th4 th5 th6 l1 l2 l3 l4 l5 l6 l7  wx wy wz 
 l1=183;
 l2=210;
 l3=30;
 l4=221.5;
 l5=23.7;
 l6=5.5;

 l7=0;
 l8=0;
%  l7=0;
%  l8=0;
 % for the example in lec 4 L7=50; 
 % for the example in the practical session that you have a photo of L7=0;
 
%  ex=61.17;
%  ey=-67.296;
%  ez=626.99;

 ex=-2.75;
 ey=378.22;
 ez=254.45;
%  ex=-2.75;
%  ey=375.22;
%  ez=254.45;

%  psi=1.64;
%  theta=2.6362 ;
%  phi=1.5016;
 psi=0;
 theta=0 ;
 phi=0;


alpha=1.5708;
beta=-0.5236;
gamma= 0.5236;
 
DH0w0  =[ 0    pi/2    l1    th1;
        l2     0       0     th2+pi/2;
        l3     pi/2    0     th3;
        0      0       l4    0;];
      
DHw0w3=[0     -pi/2   0      th4;
        0      pi/2   0      th5;
        0      0      0      th6;];
      
DHw3ee=[0      pi/2   l5     pi/2;
        0      0      -l6    pi/2;
        l7     0      -l8      0
      ];   
  
  T0w0=eye(4);
  Tw0w3=eye(4);
  Tw3ee=eye(4);
  T0E_k=eye(4);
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

T0E=T0w0*Tw0w3*Tw3ee;
R=(T0E(1:3,1:3));

Rw0w3=Tw0w3(1:3,1:3);
% subs(Rw0w3,{sin(th1),sin(th2),sin(th3),sin(th4),sin(th5),sin(th6),cos(th1),cos(th2),cos(th3),cos(th4),cos(th5),cos(th6),sin(th2+th3),cos(th2+th3)},{'s1','s2','s3','s4','s5','s6', 'c1','c2','c3','c4','c5','c6','s23','c23'})
% 
% R_k=EulerMatrix(psi,theta,phi);
 R_k=RPY(alpha,beta,gamma);



T0E_k((1:3),(1:3))=R_k;


T0E_k((1:3),4)=[ex;ey;ez];

T0E_k=Round(T0E_k,6);

 % finding Wx Wy Wz from Ex Ey Ez
 T0w3_k=T0E_k*inv(Tw3ee);
 wx=T0w3_k(1,4);
 wy=T0w3_k(2,4);
 wz=T0w3_k(3,4);

%    wx=0.0023;
%    wy=-76.6412;
%    wz=586.5804;
   th11=(atan2(wy,wx));
   th12=(atan2(-wy,-wx));
   %[th11,th12]=acosbsin(wy,wx);
   m1=wx*cos(th11)+wy*sin(th11);
   m2=wx*cos(th12)+wy*sin(th12);
   n1=wz-l1;
   n2=n1;
   p1=m1^2 + n1^2 -l4^2 -l3^2 -l2^2;
   p2=m2^2 + n2^2 -l4^2 -l3^2 -l2^2;

%  th31 = (atan2(p1,sqrt((2*l3*l2)^2+(2*l4*l2)^2-(p1^2)))-(atan2((2*l3*l2),(2*l4*l2))));
%  th32 = (atan2(p1,-sqrt((2*l3*l2)^2+(2*l4*l2)^2-(p1^2)))-(atan2((2*l3*l2),(2*l4*l2))));
%  th33 = (atan2(p2,sqrt((2*l3*l2)^2+(2*l4*l2)^2-(p2^2)))-(atan2((2*l3*l2),(2*l4*l2))));
%  th34 = (atan2(p2,-sqrt((2*l3*l2)^2+(2*l4*l2)^2-(p2^2)))-(atan2((2*l3*l2),(2*l4*l2))));
 [th31,th32]  =acosbsinc(2*l3*l2,2*l4*l2,p1);
 [th33,th34]  =acosbsinc(2*l3*l2,2*l4*l2,p2);
 A1=l4*cos(th31)-l3*sin(th31);
 B1=-l3*cos(th31)-l4*sin(th31)-l2;
 C1=l4*sin(th31)+l3*cos(th31)+l2;
 D1=l4*cos(th31)-l3*sin(th31);
 T1=[A1, B1; C1, D1];
 
  A2=l4*cos(th32)-l3*sin(th32);
 B2=-l3*cos(th32)-l4*sin(th32)-l2;
 C2=l4*sin(th32)+l3*cos(th32)+l2;
 D2=l4*cos(th32)-l3*sin(th32);
  T2=[A2, B2; C2, D2];
 
 A3=l4*cos(th33)-l3*sin(th33);
 B3=-l3*cos(th33)-l4*sin(th33)-l2;
 C3=l4*sin(th33)+l3*cos(th33)+l2;
 D3=l4*cos(th33)-l3*sin(th33);
  T3=[A3, B3; C3, D3];
 
 A4=l4*cos(th34)-l3*sin(th34);
 B4=-l3*cos(th34)-l4*sin(th34)-l2;
 C4=l4*sin(th34)+l3*cos(th34)+l2;
 D4=l4*cos(th34)-l3*sin(th34);
  T4=[A4, B4; C4, D4];
 
th211=inv(T1)*[m1;n1];
th21=double(atan2(th211(2),th211(1)));

th212=inv(T2)*[m1;n1];
th22=atan2(th212(2),th212(1));

th213=inv(T3)*[m2;n2];
th23=atan2(th213(2),th213(1));

th214=inv(T4)*[m2;n2];
th24=atan2(th214(2),th214(1));


th21=ABC(T1,[m1;n1]);
th22=ABC(T2,[m1;n1]);
th23=ABC(T3,[m2;n2]);
th24=ABC(T4,[m2;n2]);
%[th11,th12,th21,th22,th23,th24]=zero_if_close(th11,th12,th21,th22,th23,th24,0.000001);
options=[1;2;3;4];
th14=th12;
th13=th12;
th12=th11;
theta1=rad2deg([th11;th11;th12;th12]);
theta2=rad2deg([th21;th22;th23;th24]);
theta3=rad2deg([th31;th32;th33;th34]);
theta1=Round([th11;th12;th13;th14],5);
theta2=Round([th21;th22;th23;th24],5);
theta3=Round([th31;th32;th33;th34],5);
T=table(options,theta1,theta2,theta3);

% subs(R,{sin(th2+th3),cos(th2+th3)},{'s23','c23'})
% subs(R,{sin(th4),sin(th5),sin(th6),cos(th4),cos(th5),cos(th6)},{'s4','s5','s6','c4','c5','c6'})
% subs(R,{sin(th1),sin(th2),sin(th3),sin(th4),sin(th5),sin(th6),cos(th1),cos(th2),cos(th3),cos(th4),cos(th5),cos(th6)},{'s1','s2','s3','s4','s5','s6','c1','c2','c3','c4','c5','c6'})
th1_k=[th11,th12,th13,th14,th11,th12,th13,th14];
% subs(R,{sin(th1),sin(th2),sin(th3),sin(th4),sin(th5),sin(th6),cos(th1),cos(th2),cos(th3),cos(th4),cos(th5),cos(th6),sin(th2+th3),cos(th2+th3)},{'s1','s2','s3','s4','s5','s6', 'c1','c2','c3','c4','c5','c6','s23','c23'})
T0w0_k1=Round(subs(T0w0,[th1,th2,th3],[th11,th21,th31]),5);
Tw0w3_k1=Round(inv(T0w0_k1)*T0w3_k,5);
double(Tw0w3_k1);
Rw0w3_k1=Tw0w3_k1(1:3,1:3);
th51=acos(Rw0w3_k1(3,3));

th55=-acos(Rw0w3_k1(3,3));
if round(th51,5)==0
    th_s=atan2(Rw0w3_k1(2,1),Rw0w3_k1(2,2));

    th41=th_s;
    th61=0;
    disp('singularity')

else
    A=[sin(th51) 0;
    0  sin(th51);];
    b=[Rw0w3_k1(1,3);Rw0w3_k1(2,3)];

    th41=ABC(A,b);

    A=[-sin(th51) 0;
        0  sin(th51);];
    b=[Rw0w3_k1(3,1);Rw0w3_k1(3,2)];

    th61=ABC(A,b);
end
if round(th55,5)==0
    th_s=atan2(Rw0w3_k1(2,1),Rw0w3_k1(2,2));

    th45=th_s;
    th65=0;
    disp('singularity')

else
    A=[sin(th55) 0;
        0  sin(th55);];
    b=[Rw0w3_k1(1,3);Rw0w3_k1(2,3)];

    th45=ABC(A,b);

    A=[-sin(th55) 0;
        0  sin(th55);];
    b=[Rw0w3_k1(3,1);Rw0w3_k1(3,2)];

    th65=ABC(A,b);
end


T0w0_k1=Round(subs(T0w0,[th1,th2,th3],[th12,th22,th32]),5);
Tw0w3_k1=Round(inv(T0w0_k1)*T0w3_k,5);
Rw0w3_k1=Tw0w3_k1(1:3,1:3);
th52=acos(Rw0w3_k1(3,3));
th56=-acos(Rw0w3_k1(3,3));
if round(th52,5)==0
    th_s=atan2(Rw0w3_k1(2,1),Rw0w3_k1(2,2));

    th42=th_s;
    th62=0;
    disp('singularity')

else
    A=[sin(th52) 0;
        0  sin(th52);];
    b=[Rw0w3_k1(1,3);Rw0w3_k1(2,3)];
    
    th42=ABC(A,b);
    A=[-sin(th52) 0;
        0  sin(th52);];
    b=[Rw0w3_k1(3,1);Rw0w3_k1(3,2)];
    
    th62=ABC(A,b);
end

if round(th56,5)==0
    th_s=atan2(Rw0w3_k1(2,1),Rw0w3_k1(2,2));

    th46=th_s;
    th66=0;
    disp('singularity')

else

    A=[sin(th56) 0;
        0  sin(th56);];
    b=[Rw0w3_k1(1,3);Rw0w3_k1(2,3)];
    th46=ABC(A,b);
    A=[-sin(th56) 0;
        0  sin(th56);];
    b=[Rw0w3_k1(3,1);Rw0w3_k1(3,2)];
    th66=ABC(A,b);

end
T0w0_k1=Round(subs(T0w0,[th1,th2,th3],[th13,th23,th33]),5);
Tw0w3_k1=Round(inv(T0w0_k1)*T0w3_k,5);
Rw0w3_k1=Tw0w3_k1(1:3,1:3);
th53=acos(Rw0w3_k1(3,3));
th57=-acos(Rw0w3_k1(3,3));

if round(th53,5)==0
    th_s=atan2(Rw0w3_k1(2,1),Rw0w3_k1(2,2));

    th43=th_s;
    th63=0;
    disp('singularity')

else

    th63=atan2(Rw0w3_k1(3,2),-Rw0w3_k1(3,1));
    th43=atan2(Rw0w3_k1(2,3),Rw0w3_k1(1,3));

end
if round(th57,5)==0
    th_s=atan2(Rw0w3_k1(2,1),Rw0w3_k1(2,2));

    th47=th_s;
    th67=0;
    disp('singularity')

else

    th67=atan2(-Rw0w3_k1(3,2),Rw0w3_k1(3,1));
    th47=atan2(-Rw0w3_k1(2,3),-Rw0w3_k1(1,3));
end

T0w0_k1=Round(subs(T0w0,[th1,th2,th3],[th14,th24,th34]),5);
Tw0w3_k1=Round(inv(T0w0_k1)*T0w3_k,5);
Rw0w3_k1=Tw0w3_k1(1:3,1:3);

th54=acos(Rw0w3_k1(3,3));
th58=-acos(Rw0w3_k1(3,3));
if round(th54,5)==0
    th_s=atan2(Rw0w3_k1(2,1),Rw0w3_k1(2,2));

    th44=th_s;
    th64=0;
    disp('singularity')

else
    th64=atan2(Rw0w3_k1(3,2),-Rw0w3_k1(3,1));
    th44=atan2(Rw0w3_k1(2,3),Rw0w3_k1(1,3));
    
end
if round(th58,5)==0
    th_s=atan2(Rw0w3_k1(2,1),Rw0w3_k1(2,2));

    th48=th_s;
    th68=0;
    disp('singularity')

else

    th48=atan2(-Rw0w3_k1(2,3),-Rw0w3_k1(1,3));
    th68=atan2(-Rw0w3_k1(3,2),Rw0w3_k1(3,1));
end

options=[1;2;3;4;5;6;7;8];
theta1=Round([th11;th12;th13;th14;th11;th12;th13;th14],5);
theta2=Round([th21;th22;th23;th24;th21;th22;th23;th24],5);
theta3=Round([th31;th32;th33;th34;th31;th32;th33;th34],5);
theta4=Round([th41;th42;th43;th44;th45;th46;th47;th48],5);
theta5=Round([th51;th52;th53;th54;th55;th56;th57;th58],5);
theta6=Round([th61;th62;th63;th64;th65;th66;th67;th68],5);

% T=table(options,theta1,theta2,theta3,double(theta4),double(theta5),double(theta6))
% T_d=table(options,rad2deg(theta1),rad2deg(theta2),rad2deg(theta3),rad2deg(double(theta4)),rad2deg(double(theta5)),rad2deg(double(theta6)))



sol1=Round(rad2deg([th11;th21;th31;th41;th51;th61;]),5);
sol2=Round(rad2deg([th12;th22;th32;th42;th52;th62;]),5);
sol3=Round(rad2deg([th13;th23;th33;th43;th53;th63;]),5);
sol4=Round(rad2deg([th14;th24;th34;th44;th54;th64;]),5);
sol5=Round(rad2deg([th11;th21;th31;th45;th55;th65;]),5);
sol6=Round(rad2deg([th12;th22;th32;th46;th56;th66;]),5);
sol7=Round(rad2deg([th13;th23;th33;th47;th57;th67;]),5);
sol8=Round(rad2deg([th14;th24;th34;th48;th58;th68;]),5);


% sol1=Round(([th11;th21;th31;th41;th51;th61;]),5);
% sol2=Round(([th12;th22;th32;th42;th52;th62;]),5);
% sol3=Round(([th13;th23;th33;th43;th53;th63;]),5);
% sol4=Round(([th14;th24;th34;th44;th54;th64;]),5);
% sol5=Round(([th11;th21;th31;th45;th55;th65;]),5);
% sol6=Round(([th12;th22;th32;th46;th56;th66;]),5);
% sol7=Round(([th13;th23;th33;th47;th57;th67;]),5);
% sol8=Round(([th14;th24;th34;th48;th58;th68;]),5);
% 
Is_ok1=Is_OK(sol1);
Is_ok2=Is_OK(sol2);
Is_ok3=Is_OK(sol3);
Is_ok4=Is_OK(sol4);
Is_ok5=Is_OK(sol5);
Is_ok6=Is_OK(sol6);
Is_ok7=Is_OK(sol7);
Is_ok8=Is_OK(sol8);
Is_ok=[Is_ok1;Is_ok2;Is_ok3;Is_ok4;Is_ok5;Is_ok6;Is_ok7;Is_ok8];
T=table([double(sol1);Is_ok1],[double(sol2);Is_ok2],[double(sol3);Is_ok3],[double(sol4);Is_ok4],[double(sol5);Is_ok5],[double(sol6);Is_ok6],[double(sol7);Is_ok7],[double(sol8);Is_ok8],...
    'VariableNames',{'Solution 1','Solution 2','Solution 3','Solution 4','Solution 5','Solution 6','Solution 7','Solution 8'},...
    'RowNames',{'Theta 1','Theta 2','Theta 3','Theta 4','Theta 5','Theta 6','Is OK'})
% Rw0w3_th5=subs(Rw0w3,th5,0);
