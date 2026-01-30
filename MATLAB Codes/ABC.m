function [th_1] = ABC(A,b)
T=inv(round(A,5))*b;
th_1=atan2(T(2),T(1));
end

