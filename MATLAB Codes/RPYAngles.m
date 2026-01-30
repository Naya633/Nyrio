function [ Alpha, Beta,Gamma ] = RPYAngles( R )
if abs(R(3,1))==1
    disp('Error')
    Alpha=NaN;

    Beta=NaN;

    Gamma=NaN;
else
    Alpha=atan2(R(2,1),R(1,1));

     Beta=asin(-R(3,1));
   % Beta=atan2(-R(3,1),sqrt((R(1,1)))^2+(R(2,1))^2)

    Gamma=atan2(R(3,2),R(3,3));


end

