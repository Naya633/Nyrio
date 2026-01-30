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

 w1=1.5;
 w2=2.5;
 w3=1;
 w4=0;
 w5=0;
 w6=0;
 
 th1_k=0;
 th2_k=0;
 th3_k=0;
 th4_k=0;
 th5_k=0;
 th6_k=0;

DH  =[ 0    pi/2    l1    th1;
       l2   0       0     th2+pi/2;
       l3   pi/2    0    th3;
        0    0       l4    0;
       ]
   
   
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
      
end
T0E
 subs(T0E,{sin(th1),sin(th2),sin(th3),cos(th1),cos(th2),cos(th3),sin(th1+th2),sin(th2+th3),sin(th1+th3),sin(th1+th2+th3),cos(th1+th2),cos(th2+th3),cos(th1+th3),cos(th1+th2+th3)},{'s1','s2','s3','c1','c2','c3','s12','s23','s13','s123','c12','c23','c13','c123'})

Z(:,1)=[0;0;1];
Z;
O;
   
   
for i=1:(size(Z,2)-1)
    J(1:3,i)=cross(Z(:,i),(O(:,end)-O(:,i)));
    J(4:6,i)=Z(:,i);
end
J
Jv(1:3,:)=J(1:3,:);
Jw(1:3,:)=J(4:6,:);

 Jv_k=subs(Jv,[th1,th2,th3],[th1_k,th2_k,th3_k])
 W_k=[w1;w2;w3];
 V=double(Jv_k*W_k)
 
 
 T=table(V,...
     'RowNames',{'Vx','Vy','Vz',})
 