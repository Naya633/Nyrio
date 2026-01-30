clc
clear
syms  DH1 th1 th2 th3 th4 th5 th6 l1 l2 l3 l4  wx wy wz
l1=183;
l2=210;
l3=30;
l4=221.5;
Ex=0;
Ey=245.2;
Ez=417.5;

wx=0.0023;
wy=-76.6412;
wz=586.5804;


DH1=[ 0 pi/2 l1 th1;
      l2 0 0 th2+pi/2;
      l3  pi/2 0 th3;
      0 0 l4 0;];
  DH1  =[ 0 pi/2 183 th1;
      210 0 0 th2+pi/2;
      30  pi/2 0 th3;
      0 0 221.5 0;
      
      0 -pi/2 0 th4;
      0 pi/2 0 th5;
    
      0 0 0 th6
      
      0 pi/2 23.7 pi/2;
      0 0 -5.5 pi/2;
      ];  
 
  
  T0w0=eye(4);
for i=1:size(DH1,1)
  
     Ti=DH_Matrix(DH1(i,1),DH1(i,2),DH1(i,3),DH1(i,4));
     
    
    T0w0=simplify(T0w0*Ti);
end

T0w0;
th11=atan2(wy,wx);
th12=atan2(-wy,-wx);
a1 = wx*cos(th11)+wy*sin(th11);
a2  = wx*cos(th12)+wy*sin(th12);
b1 = wz-l1;
b2=b1;
c1 = (a1^2)+(b1^2)-(l4^2)-(l3^2)-(l2^2);
c2 = (a2^2)+(b2^2)-(l4^2)-(l3^2)-(l2^2);
 th31 = (atan2(c1,(sqrt((2*l3*l2)^2+(2*l4*l2)^2-(c1^2))))-atan2((2*l3*l2),(2*l4*l2)));
 
 th32 = (atan2(c1,-(sqrt((2*l3*l2)^2+(2*l4*l2)^2-c1^2)))-atan2((2*l3*l2),(2*l4*l2)));
 th33 = (atan2(c2,(sqrt((2*l3*l2)^2+(2*l4*l2)^2-c2^2)))-atan2((2*l3*l2),(2*l4*l2)));
 th34 = (atan2(c2,-(sqrt((2*l3*l2)^2+(2*l4*l2)^2-c2^2)))-atan2((2*l3*l2),(2*l4*l2)));
 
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
  

th211=inv(T1)*[a1;b1];
th21=atan2(th211(2),th211(1));

th212=inv(T2)*[a1;b1];
th22=atan2(th212(2),th212(1));

th213=inv(T3)*[a2;b2];
th23=atan2(th213(2),th213(1));

th214=inv(T4)*[a2;b2];
th24=atan2(th214(2),th214(1));

options=[1;2;3;4];
theta1=rad2deg([th11;th11;th12;th12]);
theta2=rad2deg([th21;th22;th23;th24]);
theta3=rad2deg([th31;th32;th33;th34]);
T=table(options,theta1,theta2,theta3)
