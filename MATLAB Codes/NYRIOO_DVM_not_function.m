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

 T0E=eye(4);
 T0w0=eye(4);
 Tw0w3=eye(4);
 Tw3ee=eye(4);
 
th1_k=pi/2;
 th2_k=pi/4;
 th3_k=pi/3;
 th4_k=pi;
 th5_k=pi/2;
 th6_k=pi;
 
 th1_k=0;
 th2_k=0;
 th3_k=0;
 th4_k=0;
 th5_k=0;
 th6_k=0;
 
 
 w1=0.25;
 w2=1.25;
 w3=0.3;
 w4=0.5;
 w5=0.8;
 w6=12;
 
 
 w1=1.5;
 w2=2.5;
 w3=1;
 w4=0;
 w5=0;
 w6=0;
 
 
 
 DH  =[ 0    pi/2    l1    th1;
       l2   0       0     th2+pi/2;
       l3   pi/2    0     th3;
       0    0       l4    0;
       
       0   -pi/2    0     th4;
       0    pi/2    0     th5;
       0    0       0     th6; 
       
       0    pi/2    l5    pi/2;
       0    0      -l6    pi/2;
       l7     0      0      0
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
Z;
O;
for i=1:(size(Z,2)-1)
    J(1:3,i)=cross(Z(:,i),(O(:,end)-O(:,i)));
    J(4:6,i)=Z(:,i);
end
J;
 J_k=subs(J,[th1,th2,th3,th4,th5,th6],[th1_k,th2_k,th3_k,th4_k,th5_k,th6_k]);
 W_k=[w1;w2;w3;w4;w5;w6];
 V=J_k*W_k;
 
 
 for i=1:3
    A(:,i)=[ cross(Z(:,i),(O(:,4)-O(:,i))) ];
    B(:,i)=[0;0;0];
    C(:,i)=Z(:,i);
    D(:,i)=Z(:,i+4);
 end
J_w=[A B; C D];

J_w_k=subs(J_w,[th1,th2,th3,th4,th5,th6],[th1_k,th2_k,th3_k,th4_k,th5_k,th6_k]);
W123_k=[w1;w2;w3];
W456_k=[w4;w5;w6];
Vw=subs(A,[th1,th2,th3],[th1_k,th2_k,th3_k])*W123_k
Ww=subs(C,[th1,th2,th3],[th1_k,th2_k,th3_k])*W123_k+subs(D,[th4,th5,th6],[th4_k,th5_k,th6_k])*W456_k
O_k=subs(O,[th1,th2,th3,th4,th5,th6],[th1_k,th2_k,th3_k,th4_k,th5_k,th6_k])
V2(1:3,1)=[Vw+cross(Ww,(O_k(:,end)-O_k(:,4)))];
V2(4:6,1)=Ww;
round(V,10)
% V2
% J_w_k-J_k


 