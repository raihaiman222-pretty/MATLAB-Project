%%
clc
clear all
close all
a11=3; a12=-0.1; a13=-0.2;
a21=0.1; a22=7; a23=-0.3;
a31=0.3; a32=-0.2; a33=10;
b1 = 7.85; b2=-19.3; b3=71.4;
x(1)=0; % Initial Guess
y(1)=0; % Initial Guess
z(1)=0; % Initial Guess
fprintf('i x(i+1) y(i+1) z(i+1) REx REy REz \n');
for i=1:10
 x(i+1) = (b1 - a12*y(i) - a13*z(i))/a11;
 y(i+1) = (b2 - a21*x(i) - a23*z(i))/a22;
 z(i+1) = (b3 - a31*x(i) - a32*y(i))/a33;
 
 REx = (abs((x(i+1)-x(i))/x(i+1)))*100;
 REy = (abs((y(i+1)-y(i))/y(i+1)))*100;
 REz = (abs((z(i+1)-z(i))/z(i+1)))*100;
 
 fprintf ('%6d %15.5f %15.5f %15.5f %15.5f %15.5f %15.5f \n', i,x(i+1) , y(i+1) , z(i+1) , REx , REy, REz);
end
fprintf('\n x = % f' , x(i+1));
fprintf('\n y = % f' , y(i+1));
fprintf('\n z = % f\n' , z(i+1));
% to plot system of equations
X = [-20:20];
Y = [-20:20];
[x,y] = meshgrid (X,Y);
z1 = (b1 - a11*x - a12*y)/a13;
z2 = (b2 - a21*x - a22*y)/a23;
z3 = (b3 - a31*x - a32*y)/a33;
mesh(x,y,z1)
hold on
mesh (x,y,z2)
hold on
mesh (x,y,z3)
hold off
xlabel('x-axis');
ylabel('y-axis');
zlabel('z-axis');
title ('Plotting system of linear equations');
grid on
text(-20 ,-40,'Raiha Iman-081','Color','r','BackgroundColor','c',...
    'Rotation',15,'FontAngle','italic','FontName','Constantia','FontSize',14,'FontWeight','light',...
    'EdgeColor','r','LineWidth',2)
% Shortcut method: x=inv(A)*B;