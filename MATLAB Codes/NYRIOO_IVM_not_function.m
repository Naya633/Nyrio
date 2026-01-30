clc
clear
 clc
clear
syms  DH th1 th2 th3 th4 th5 th6 l1 l2 l3 l4 l5 l6 l7  wx wy wz 
 l1=183;l2=210;l3=30;l4=221.5;l5=23.7;l6=5.5;l7=0; 
 T0E=eye(4);T0w0=eye(4);Tw0w3=eye(4);Tw3ee=eye(4);
 
 th1_k=pi/2;
 th2_k=pi/4;
 th3_k=pi/3;
 th4_k=pi;
 th5_k=pi/2;
 th6_k=pi;
 
 
 w1=0.25;
 w2=0;
 w3=0.3;
 w4=0.5;
 w5=0.4;
 w6=0.25;
 V1_E=41.3044819048;
 V2_E=-53.9700412899;
 V3_E=-36.3658072011;
 W1_E=-0.5;
 W2_E=-0.1294095226;
 W3_E=0.7329629131;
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
J=simplify(J);
 J_k=subs(J,[th1,th2,th3,th4,th5,th6],[th1_k,th2_k,th3_k,th4_k,th5_k,th6_k]);
 W_k=[V1_E;V2_E;V3_E;W1_E;W2_E;W3_E];
 W_k=[ -25.2293323758;
-505.8229932682;
-301.1531695204;
           0.75;
  11.4617003929;
   3.8387914544];
 J_inv=inv(J_k);
 J_inv_k=subs(J_inv,[th1,th2,th3,th4,th5,th6],[th1_k,th2_k,th3_k,th4_k,th5_k,th6_k]);
 W=round(J_inv_k*W_k,5)
 
%  det_J=simplify(det(J));
%  eq=[det_J==0];
%  s=solve(eq,[th1,th2,th3,th4,th5,th6])
%  s.th1
%  s.th2
%  s.th3
%  s.th4
%  s.th5
%  s.th6
 
%  l2*s5*((l3^2*cos(th2 + 2*th3))/2 - (l4^2*cos(th2 + 2*th3))/2 - (c2*l3^2)/2 - (c2*l4^2)/2 - (l2*l3*cos(th2 - th3))/2 + (l2*l4*sin(th2 - th3))/2 + l3*l4*sin(th2 + 2*th3) + (c23*l2*l3)/2 + (l2*l4*s23)/2)
 
% subs(det_J,{sin(th1),sin(th2),sin(th3),sin(th4),sin(th5),sin(th6),cos(th1),cos(th2),cos(th3),cos(th4),cos(th5),cos(th6),sin(th2+th3),cos(th2+th3)},{'s1','s2','s3','s4','s5','s6', 'c1','c2','c3','c4','c5','c6','s23','c23'})
 
 

 
 
 
 
 
%  for i=1:3
%     A(:,i)=[ cross(Z(:,i),(O(:,4)-O(:,i))) ];
%     B(:,i)=[0;0;0];
%     C(:,i)=Z(:,i);
%     D(:,i)=Z(:,i+4);
%  end
% J_w=[A B; C D];
% 
% J_w_k=subs(J_w,[th1,th2,th3,th4,th5,th6],[th1_k,th2_k,th3_k,th4_k,th5_k,th6_k]);
% W123_k=[w1;w2;w3];
% W456_k=[w4;w5;w6];
% Vw=subs(A,[th1,th2,th3],[th1_k,th2_k,th3_k])*W123_k
% Ww=subs(C,[th1,th2,th3],[th1_k,th2_k,th3_k])*W123_k+subs(D,[th4,th5,th6],[th4_k,th5_k,th6_k])*W456_k
% O_k=subs(O,[th1,th2,th3,th4,th5,th6],[th1_k,th2_k,th3_k,th4_k,th5_k,th6_k])
% V2(1:3,1)=[Vw+cross(Ww,(O_k(:,end)-O_k(:,4)))];
% V2(4:6,1)=Ww;
% V
% V2
% % J_w_k-J_k


 