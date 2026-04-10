x=-8:0.5:8;
y=-8:0.5:8;
[X,Y]=meshgrid(x,y); 
r=sqrt(X.^2+Y.^2);
Z=sin(r)./r;
subplot (3,1,1);
meshc(X,Y,Z)
title ('meshc Graph');
subplot (3,1,2);
meshz(X,Y,Z)
title ('meshz Graph');
subplot (3,1,3);
waterfall(X,Y,Z)
title ('waterfall Graph');