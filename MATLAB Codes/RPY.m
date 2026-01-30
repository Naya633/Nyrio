function [ R ] = RPY( alpha,beta,gamma )
R(1,1)=cos(alpha)*cos(beta);
R(1,2)=-sin(alpha)*cos(gamma)+cos(alpha)*sin(beta)*sin(gamma);
R(1,3)=sin(alpha)*sin(gamma)+cos(alpha)*sin(beta)*cos(gamma);

R(2,1)=sin(alpha)*cos(beta);
R(2,2)=cos(alpha)*cos(gamma)+sin(alpha)*sin(beta)*sin(gamma);
R(2,3)=-cos(alpha)*sin(gamma)+sin(alpha)*sin(beta)*cos(gamma);

R(3,1)=-sin(beta);
R(3,2)=cos(beta)*sin(gamma);
R(3,3)=cos(beta)*cos(gamma);

end

