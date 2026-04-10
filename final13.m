%%
x=0:pi/50:6*pi;
y=x.*cos(x);
z=exp(x/5).*cos(x)+1;
stem3(x,y,z,'-r','linewidth',2.0,'markersize',10,'markeredgecolor','g','markerfacecolor','m') 
xlabel ('X-Axis');
ylabel ('Y-Axis');
zlabel ('Z-Axis');
title ('Use of stem3 Command');
grid on
axis tight