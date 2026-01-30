function [th_1,th_2] = acosbsinc(a,b,c)
 th_1=atan2(c,sqrt(a^2+b^2-c^2))-atan2(a,b);
 th_2=atan2(c,-sqrt(a^2+b^2-c^2))-atan2(a,b);
end

