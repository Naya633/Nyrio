function [ T ] = DH_Matrix( a,alpha,d,theta )


T=[cos(theta) -cos(alpha)*sin(theta) sin(alpha)*sin(theta) a*cos(theta);
   sin(theta) cos(alpha)*cos(theta) -cos(theta)*sin(alpha) a*sin(theta);
   0  sin(alpha) cos(alpha) d;
   0 0 0 1 ];


end

