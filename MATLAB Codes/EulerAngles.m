function [ Psi,Theta,Phi ] = EulerAngles( R )
if abs(R(3,3))==1
    disp('Error')
    Psi=NaN;
    Theta=NaN;
    Phi=NaN;
else
Theta=acos(R(3,3));

Psi=atan2(R(1,3),-R(2,3));

Phi=atan2(R(3,1),R(3,2));

end

