clc
clear
syms  DH1 th1(t) th2(t) th3(t) th4(t) th5(t) th6(t) l1 l2 l3 l4 l5 l6 l7  wx wy wz  t
 l1=183;
 l2=210;
 l3=30;
 l4=221.5;
 l5=23.7;
 l6=5.5;
 l7=0; 

 T0E=eye(4);
 T0w0=eye(4);
 Tw0w3=eye(4);
 Tw3ee=eye(4);
 


th1_k=pi/4;
th2_k=0;
th3_k=0;
th4_k=0;
th5_k=0;
th6_k=0;



w1=0.5;
w2=0;
w3=0;
w4=0;
w5=0;
w6=0;
W123_k=[w1;w2;w3];
W456_k=[w4;w5;w6];

a1=0.01;
a2=0;
a3=0;
a4=0;
a5=0;
a6=0;

 
 DH  =[ 0    pi/2    l1    th1(t);
       l2   0       0     th2(t)+pi/2;
       l3   pi/2    0     th3(t);
       0    0       l4    0;
       
       0   -pi/2    0     th4(t);
       0    pi/2    0     th5(t);
       0    0       0     th6(t); 
       
       0    pi/2    l5    pi/2;
       0    0      -l6    pi/2;
       l7   0       0      0
      ];   
for i=1:size(DH,1)
  
     Ti=DH_Matrix(DH(i,1),DH(i,2),DH(i,3),DH(i,4));
     T0E=simplify(T0E*Ti);
     if i<3
        Z(:,i+1)=T0E(1:3,3);
        O(:,i+1)=T0E(1:3,4);
     end
     if i==3 ||  i==4
         Z(:,4)=T0E(1:3,3);
         O(:,4)=T0E(1:3,4);
     end
      if i>=5 && i<=7 
         
        Z(:,i)=T0E(1:3,3);
        O(:,i)=T0E(1:3,4);
      end
      if i>7 
        Z(:,7)=T0E(1:3,3);
        O(:,7)=T0E(1:3,4);
      end
      
end

Z(:,1)=[0;0;1];

for i=1:(size(Z,2)-1)
    J(1:3,i)=cross(Z(:,i),(O(:,end)-O(:,i)));
    J(4:6,i)=Z(:,i);
end

J_k=subs(J,[th1(t),th2(t),th3(t),th4(t),th5(t),th6(t)],[th1_k,th2_k,th3_k,th4_k,th5_k,th6_k]);

d_q=[w1;w2;w3;w4;w5;w6];
d_2_q=[a1;a2;a3;a4;a5;a6];
 
d_J=simplify(diff(J));
d_J_k=subs(d_J,[th1(t),th2(t),th3(t),th4(t),th5(t),th6(t)],[th1_k,th2_k,th3_k,th4_k,th5_k,th6_k]);



A=d_J_k*(d_q)+J_k*(d_2_q)
double(A)


 