function [ok] = Is_OK(sol)
 i=0;
if sol(1)<=175 && sol(1)>=-175
    i=i+1;
end
if sol(2)<=36.7 && sol(2)>=-90
    i=i+1;
end
if sol(3)<=90 && sol(3)>=-80
    i=i+1;
end
if sol(4)<=175 && sol(4)>=-175
    i=i+1;
end
if sol(5)<=110 && sol(5)>=-100
    i=i+1;
end
if sol(6)<=147.5 && sol(6)>=-147.5
    i=i+1;
end
if i==6
    ok=1;
else
    ok=0;
end


end

