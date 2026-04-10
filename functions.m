clear all
close all
clc
%introducing function
syms x; 
num = 3*x^2 + 6*x - 1; %numenator of function
denom = x^2 + x - 3; %denomenator of function
f = num/denom;
fplot(f,[-9,9],'b')
% Extremas
f1 = diff(f);
c_p = solve(f1); % critical points
e_p = subs(f, c_p); %extrema points
[max_p,d] = max(e_p);
[min_p,p] = min(e_p);
hold on
plot(c_p, e_p, 'r s')
text(c_p(d),max_p+1,'Maximum')
text(c_p(p),min_p+1,'Minimum')
% Asymptotes
v_p = solve(denom==0); %vertical asymptotes
h_p = limit(f, inf); %horizontal asymptotes;
h_p1 = limit(f,-inf);
% yline for horizontal straight line as y=3
yline (3,'m--','Horizontal Asymptotes')
% Inflection point
f2 = diff(f,x,2); 
f3 = simplify(f2); 
inf_p = double(solve(f2, 'MaxDegree',3));
inp_f = double(subs(f, inf_p));
idx = imag(double(inf_p)) == 0;
inf_p = inf_p(idx);
title('Extrema, Asymptotes and Inflection points')
plot(double(inf_p), double(subs(f,inf_p)),'g p',...
    'markerfacecolor','y', 'markersize',8,'linewidth',1)
title('Inflection Point of f')
text(-7,1,'Inflection point')
hold off